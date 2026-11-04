use abi::*;
use std::ptr;

#[link(name = "dl")]
unsafe extern "C" {
    fn dlopen(path: *const std::ffi::c_char, flags: i32) -> *mut std::ffi::c_void;
    fn dlsym(handle: *mut std::ffi::c_void, name: *const std::ffi::c_char) -> *mut std::ffi::c_void;
    fn dlerror() -> *const std::ffi::c_char;
}
fn factory() -> This {
    static GET: std::sync::OnceLock<unsafe extern "system" fn() -> This> = std::sync::OnceLock::new();
    let get = GET.get_or_init(|| unsafe {
        let name = std::ffi::CString::new(std::env::var("SAMPLE_VSTI_BENCH_LIB").unwrap()).unwrap();
        let handle = dlopen(name.as_ptr(), 2);
        assert!(!handle.is_null(), "{:?}", std::ffi::CStr::from_ptr(dlerror()));
        let get = dlsym(handle, c"GetPluginFactory".as_ptr());
        assert!(!get.is_null());
        std::mem::transmute::<This, unsafe extern "system" fn() -> This>(get)
    });
    unsafe { get() }
}
unsafe extern "system" fn query(_: This, _: *const Tuid, _: *mut This) -> TResult { NO_INTERFACE }
unsafe extern "system" fn retain(_: This) -> u32 { 1 }
const UNKNOWN: UnknownVTable = UnknownVTable { query_interface: query, add_ref: retain, release: retain };
#[repr(C)]
struct Queue { table: &'static ParamValueQueueVTable, id: u32, at: i32, value: f64 }
unsafe extern "system" fn queue_id(p: This) -> u32 { unsafe { (*p.cast::<Queue>()).id } }
unsafe extern "system" fn point_count(_: This) -> i32 { 1 }
unsafe extern "system" fn point_get(p: This, index: i32, at: *mut i32, value: *mut f64) -> TResult {
    if index != 0 { return INVALID_ARGUMENT; }
    unsafe { let q=&*p.cast::<Queue>(); at.write(q.at);value.write(q.value); } OK
}
unsafe extern "system" fn point_add(_: This, _: i32, _: f64, _: *mut i32) -> TResult { NOT_IMPLEMENTED }
static QUEUE_TABLE: ParamValueQueueVTable = ParamValueQueueVTable { unknown: UNKNOWN, get_parameter_id: queue_id, get_point_count: point_count, get_point: point_get, add_point: point_add };
#[repr(C)]
struct Changes { table: &'static ParameterChangesVTable, count: i32, queues: [This; parameters::COUNT] }
unsafe extern "system" fn changes_count(p: This) -> i32 { unsafe { (*p.cast::<Changes>()).count } }
unsafe extern "system" fn changes_get(p: This, index: i32) -> This { unsafe { let c=&*p.cast::<Changes>(); if (0..c.count).contains(&index) { c.queues[index as usize] } else { ptr::null_mut() } } }
unsafe extern "system" fn changes_add(_: This, _: *const u32, _: *mut i32) -> This { ptr::null_mut() }
static CHANGES_TABLE: ParameterChangesVTable = ParameterChangesVTable { unknown: UNKNOWN, get_parameter_count: changes_count, get_parameter_data: changes_get, add_parameter_data: changes_add };
#[repr(C)]
struct Events { table: &'static EventListVTable, events: Vec<abi::Event> }
unsafe extern "system" fn events_count(p: This) -> i32 { unsafe { (*p.cast::<Events>()).events.len() as i32 } }
unsafe extern "system" fn events_get(p: This, index: i32, event: *mut abi::Event) -> TResult {
    unsafe { let events=&(*p.cast::<Events>()).events; if index<0 || index as usize>=events.len() { return INVALID_ARGUMENT; } ptr::copy_nonoverlapping(&events[index as usize],event,1); } OK
}
unsafe extern "system" fn events_add(_: This, _: *mut abi::Event) -> TResult { NOT_IMPLEMENTED }
static EVENTS_TABLE: EventListVTable = EventListVTable { unknown: UNKNOWN, get_event_count: events_count, get_event: events_get, add_event: events_add };
struct Playback {
    component: This,
    processor: This,
    event: usize,
    position: usize,
    left: Vec<f64>,
    right: Vec<f64>,
    events: Events,
    queues: [Queue; parameters::COUNT],
}
impl Playback {
    fn new(scenario: &Scenario, rate: usize) -> Self {
        unsafe {
            let factory=factory(); let table=&**factory.cast::<*const FactoryVTable>();
            let mut component=ptr::null_mut(); assert_eq!((table.create_instance)(factory,&COMPONENT_CID,&COMPONENT_IID,&mut component),OK);
            (table.unknown.release)(factory);
            let table=&**component.cast::<*const ComponentVTable>();
            assert_eq!((table.initialize)(component,component),OK);
            let mut processor=ptr::null_mut();assert_eq!((table.unknown.query_interface)(component,&PROCESSOR_IID,&mut processor),OK);
            let pt=&**processor.cast::<*const ProcessorVTable>();
            assert_eq!((pt.setup_processing)(processor,&ProcessSetup { process_mode: 0, symbolic_sample_size:SAMPLE64, max_samples_per_block:2048, sample_rate:rate as f64 }),OK);
            let mut playback=Self { component,processor,event:0,position:0,left:vec![0.;2048],right:vec![0.;2048],events:Events { table:&EVENTS_TABLE,events:Vec::with_capacity(32) },queues:std::array::from_fn(|i| Queue { table:&QUEUE_TABLE,id:parameters::IDS[i],at:0,value:scenario.parameters[i] }) };
            let mut changes=Changes { table:&CHANGES_TABLE,count:parameters::COUNT as i32,queues:std::array::from_fn(|i| ptr::from_mut(&mut playback.queues[i]).cast()) };
            let mut data:ProcessData=std::mem::zeroed();data.symbolic_sample_size=SAMPLE64;data.input_parameter_changes=ptr::from_mut(&mut changes).cast();
            assert_eq!((pt.process)(processor,&mut data),OK);
            assert_eq!((table.activate_bus)(component,AUDIO,OUTPUT,0,1),OK);assert_eq!((table.activate_bus)(component,EVENT,INPUT,0,1),OK);
            assert_eq!((table.set_active)(component,1),OK);assert_eq!((pt.set_processing)(processor,1),OK);
            playback
        }
    }
    fn generate_samples(&mut self, scenario: &Scenario, block: usize, output: &mut [[f64;2]]) {
        unsafe {
            let pt=&**self.processor.cast::<*const ProcessorVTable>();
            for chunk in output.chunks_mut(block) {
                let n=chunk.len();let end=self.position+n;self.events.events.clear();
                while let Some(e)=scenario.events.get(self.event) {
                    if e.at>=end { break; }
                    assert!(e.at>=self.position);
                    let mut event:abi::Event=std::mem::zeroed();event.sample_offset=(e.at-self.position) as i32;event.event_type=if e.on {0} else {1};
                    if e.on { event.payload.note_on=NoteOnEvent { channel:e.note.channel,pitch:e.note.pitch,tuning:0.,velocity:e.velocity,length:0,note_id:e.note.id }; }
                    else { event.payload.note_off=NoteOffEvent { channel:e.note.channel,pitch:e.note.pitch,velocity:0.,note_id:e.note.id,tuning:0. }; }
                    self.events.events.push(event);self.event+=1;
                }
                let mut changes=Changes { table:&CHANGES_TABLE,count:0,queues:[ptr::null_mut();parameters::COUNT] };
                if let Some(i)=scenario.parameter {
                    self.queues[i].at=(n-1) as i32;self.queues[i].value=scenario.automation[end-1];changes.count=1;changes.queues[0]=ptr::from_mut(&mut self.queues[i]).cast();
                }
                let mut channels=[self.left.as_mut_ptr().cast(),self.right.as_mut_ptr().cast()];
                let mut bus=AudioBusBuffers { num_channels:2,silence_flags:0,channel_buffers:channels.as_mut_ptr() };
                let mut data:ProcessData=std::mem::zeroed();data.symbolic_sample_size=SAMPLE64;data.num_samples=n as i32;data.num_outputs=1;data.outputs=&mut bus;
                if changes.count>0 {data.input_parameter_changes=ptr::from_mut(&mut changes).cast();}
                if !self.events.events.is_empty() {data.input_events=ptr::from_mut(&mut self.events).cast();}
                assert_eq!((pt.process)(self.processor,&mut data),OK);
                for (i,sample) in chunk.iter_mut().enumerate() {*sample=[self.left[i],self.right[i]];}
                self.position=end;
            }
        }
        black_box(output);
    }
}
impl Drop for Playback {
    fn drop(&mut self) {
        unsafe {
            let p=&**self.processor.cast::<*const ProcessorVTable>();let c=&**self.component.cast::<*const ComponentVTable>();
            assert_eq!((p.set_processing)(self.processor,0),OK);assert_eq!((c.set_active)(self.component,0),OK);assert_eq!((c.terminate)(self.component),OK);
            (p.unknown.release)(self.processor);(c.unknown.release)(self.component);
        }
    }
}
