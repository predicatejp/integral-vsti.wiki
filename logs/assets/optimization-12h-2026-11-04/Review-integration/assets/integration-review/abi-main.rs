#[repr(C)]
struct ReviewQueue { table: &'static ParamValueQueueVTable, id: u32, points: Vec<(i32,f64)> }
unsafe extern "system" fn review_id(p: This)->u32{unsafe{(*p.cast::<ReviewQueue>()).id}}
unsafe extern "system" fn review_count(p: This)->i32{unsafe{(*p.cast::<ReviewQueue>()).points.len() as i32}}
unsafe extern "system" fn review_get(p:This,i:i32,at:*mut i32,value:*mut f64)->TResult{unsafe{let q=&*p.cast::<ReviewQueue>();if i<0||i as usize>=q.points.len(){return INVALID_ARGUMENT}let(a,v)=q.points[i as usize];at.write(a);value.write(v);}OK}
static REVIEW_QUEUE:ParamValueQueueVTable=ParamValueQueueVTable{unknown:UNKNOWN,get_parameter_id:review_id,get_point_count:review_count,get_point:review_get,add_point:point_add};
#[repr(C)]
struct ReviewChanges { table:&'static ParameterChangesVTable, queues:Vec<This> }
unsafe extern "system" fn review_changes_count(p:This)->i32{unsafe{(*p.cast::<ReviewChanges>()).queues.len() as i32}}
unsafe extern "system" fn review_changes_get(p:This,i:i32)->This{unsafe{let c=&*p.cast::<ReviewChanges>();c.queues.get(i as usize).copied().unwrap_or(ptr::null_mut())}}
static REVIEW_CHANGES:ParameterChangesVTable=ParameterChangesVTable{unknown:UNKNOWN,get_parameter_count:review_changes_count,get_parameter_data:review_changes_get,add_parameter_data:changes_add};
fn random(seed:&mut u64)->u64{*seed=seed.wrapping_mul(6364136223846793005).wrapping_add(1442695040888963407);*seed}
fn normalized(seed:&mut u64,index:usize)->f64{let v=(random(seed)%10001)as f64/10000.;match index{0|23|26=>parameters::to_normalized(index,(random(seed)%4)as f64),12=>parameters::to_normalized(index,(random(seed)%2)as f64),_=>parameters::canonical(index,v)}}
fn main(){unsafe{
 let _mode=float_mode::FloatMode::flush_subnormals();let mut frames=0u64;let mut peak=0f64;let mut zeros=0u64;let mut flags=0u64;let mut no_output=0u64;let mut rejected=0u64;
 for rate in [44100,48000,96000]{for format in [SAMPLE32,SAMPLE64]{
  let mut p=parameters::sine_preset();p[8]=parameters::to_normalized(8,8.);p[29]=parameters::to_normalized(29,80.);p[30]=parameters::to_normalized(30,120.);
  let scenario=Scenario{parameters:p,events:vec![],automation:vec![],parameter:None};let mut plugin=Playback::new(&scenario,rate);let pt=&**plugin.processor.cast::<*const ProcessorVTable>();let ct=&**plugin.component.cast::<*const ComponentVTable>();
  assert_eq!((pt.set_processing)(plugin.processor,0),OK);assert_eq!((ct.set_active)(plugin.component,0),OK);assert_eq!((pt.setup_processing)(plugin.processor,&ProcessSetup{process_mode:0,symbolic_sample_size:format,max_samples_per_block:256,sample_rate:rate as f64}),OK);assert_eq!((ct.set_active)(plugin.component,1),OK);assert_eq!((pt.set_processing)(plugin.processor,1),OK);
  let mut reference=synth::Synthesizer::new();reference.set_sample_rate(rate as f64);reference.set_parameters(p);let mut seed=190931+rate as u64+format as u64;
  for step in 0..1000 {
   let n:usize=[0,1,2,3,31,32,33,63,64,65,127,128,129,256][(random(&mut seed)%14)as usize];
   if step%97==0{assert_eq!((pt.set_processing)(plugin.processor,0),OK);reference.stop();let mut flush:ProcessData=std::mem::zeroed();flush.symbolic_sample_size=format;assert_eq!((pt.process)(plugin.processor,&mut flush),OK);assert_eq!((pt.set_processing)(plugin.processor,1),OK);}
   let active=step%41!=0;assert_eq!((ct.activate_bus)(plugin.component,EVENT,INPUT,0,u8::from(active)),OK);if !active{reference.stop();}
   let mut clean:Vec<(usize,Vec<(i32,f64)>)>=vec![];
   if step%3!=0 {let mut chosen=vec![];for _ in 0..3{let i=(random(&mut seed)%parameters::COUNT as u64)as usize;if chosen.contains(&i){continue}chosen.push(i);let mid=(n/2)as i32;let last=n.saturating_sub(1)as i32;let v0=normalized(&mut seed,i);let v1=normalized(&mut seed,i);let v2=normalized(&mut seed,i);clean.push((i,vec![(0,v0),(mid,v1),(mid,v2),(last,normalized(&mut seed,i))]));}}
   let program=if step%31==0{vec![0,(n/2)as i32]}else{vec![]};
   let mut queues:Vec<ReviewQueue>=clean.iter().map(|(i,ps)|{let mut points=vec![(-1,0.8),(0,f64::NAN),(0,-0.1),(0,1.1)];points.extend(ps);points.extend([(n.max(1)as i32,0.1),(-1,0.5)]);ReviewQueue{table:&REVIEW_QUEUE,id:parameters::IDS[*i],points}}).collect();
   if !program.is_empty(){queues.push(ReviewQueue{table:&REVIEW_QUEUE,id:parameters::PROGRAM_ID,points:program.iter().map(|at|(*at,0.)).collect()});}
   if let Some((i,_))=clean.first(){queues.push(ReviewQueue{table:&REVIEW_QUEUE,id:parameters::IDS[*i],points:vec![(0,0.)]});}
   queues.push(ReviewQueue{table:&REVIEW_QUEUE,id:0x12345678,points:vec![(0,0.5)]});
   let mut changes=ReviewChanges{table:&REVIEW_CHANGES,queues:queues.iter_mut().map(|q|ptr::from_mut(q).cast()).collect()};changes.queues.push(ptr::null_mut());
   plugin.events.events.clear();for event_at in [0,n/2,n.saturating_sub(1)]{for _ in 0..2{let mut e:abi::Event=std::mem::zeroed();e.sample_offset=event_at as i32;e.event_type=if random(&mut seed)%3==0{1}else{0};let note=Note{id:(random(&mut seed)%12)as i32-1,channel:(random(&mut seed)%3)as i16,pitch:(random(&mut seed)%128)as i16};if e.event_type==0{e.payload.note_on=NoteOnEvent{channel:note.channel,pitch:note.pitch,tuning:if random(&mut seed)%31==0{f32::NAN}else{0.},velocity:if random(&mut seed)%17==0{f32::NAN}else{0.7},length:0,note_id:note.id};}else{e.payload.note_off=NoteOffEvent{channel:note.channel,pitch:note.pitch,velocity:0.,note_id:note.id,tuning:0.};}plugin.events.events.push(e);}}
   let mut l64=vec![12345.0_f64;n+2];let mut r64=l64.clone();let mut l32=vec![12345.0_f32;n+2];let mut r32=l32.clone();let mut channels=if format==SAMPLE64{[l64.as_mut_ptr().add(1).cast(),r64.as_mut_ptr().add(1).cast()]}else{[l32.as_mut_ptr().add(1).cast(),r32.as_mut_ptr().add(1).cast()]};let mut bus=AudioBusBuffers{num_channels:2,silence_flags:0xfeed,channel_buffers:channels.as_mut_ptr()};let output=step%37!=0;
   let mut data:ProcessData=std::mem::zeroed();data.symbolic_sample_size=format;data.num_samples=n as i32;data.num_outputs=i32::from(output);data.outputs=if output{&mut bus}else{ptr::null_mut()};data.input_parameter_changes=ptr::from_mut(&mut changes).cast();data.input_events=ptr::from_mut(&mut plugin.events).cast();
   if step%43==0{let saved=data.num_inputs;data.num_inputs=1;assert_eq!((pt.process)(plugin.processor,&mut data),INVALID_ARGUMENT);data.num_inputs=saved;rejected+=1;let saved=data.num_samples;data.num_samples=257;assert_eq!((pt.process)(plugin.processor,&mut data),INVALID_ARGUMENT);data.num_samples=saved;rejected+=1;}
   assert_eq!((pt.process)(plugin.processor,&mut data),OK);
   let mut previous:Vec<(i32,f64)>=clean.iter().map(|(i,_)|(-1,p[*i])).collect();let mut cursors=vec![0;clean.len()];let mut next_event=0usize;let mut nonzero=0;
   for at in 0..n.max(1){let at=at as i32;if program.contains(&at){p=parameters::sine_preset();for ((i,_),prior)in clean.iter().zip(&mut previous){*prior=(at,p[*i]);}}
    for (k,(i,points))in clean.iter().enumerate(){while cursors[k]<points.len()&&points[cursors[k]].0<=at{previous[k]=points[cursors[k]];cursors[k]+=1;}let (from,value)=previous[k];p[*i]=if !parameters::holds_between_points(*i)&&cursors[k]<points.len(){let(to,next)=points[cursors[k]];value+(next-value)*(f64::from(at-from)/f64::from(to-from))}else{value};}reference.set_parameters(p);
    while next_event<plugin.events.events.len()&&plugin.events.events[next_event].sample_offset==at{let e=&plugin.events.events[next_event];if active{if e.event_type==0{let x=e.payload.note_on;reference.note_on(Note{id:x.note_id,channel:x.channel,pitch:x.pitch},x.tuning,x.velocity);}else{let x=e.payload.note_off;reference.note_off(Note{id:x.note_id,channel:x.channel,pitch:x.pitch});}}next_event+=1;}
    if n==0{continue}let expected=reference.generate_sample();if output{for ch in 0..2{let actual=if format==SAMPLE64{[l64[at as usize+1],r64[at as usize+1]][ch]}else{[l32[at as usize+1]as f64,r32[at as usize+1]as f64][ch]};let expected=if format==SAMPLE64{expected[ch]}else{expected[ch]as f32 as f64};assert!(actual.is_finite());let error=(actual-expected).abs();peak=peak.max(error);assert_eq!(error,0.,"rate={rate} format={format} step={step} at={at} channel={ch} expected={expected} actual={actual}");if error==0.&&actual.to_bits()!=expected.to_bits(){zeros+=1;}nonzero|=u64::from(actual!=0.)<<ch;}}else{no_output+=1;}frames+=1;
   }
   if output&&n>0{assert_eq!(bus.silence_flags,STEREO&!nonzero,"flags step={step}");flags+=1;}
   if n==0||!output{assert_eq!(bus.silence_flags,0xfeed);}
   assert_eq!(l64[0],12345.);assert_eq!(l64[n+1],12345.);assert_eq!(r64[0],12345.);assert_eq!(r64[n+1],12345.);assert_eq!(l32[0],12345.);assert_eq!(l32[n+1],12345.);assert_eq!(r32[0],12345.);assert_eq!(r32[n+1],12345.);
  }
  println!("rate={rate} format={format} frames={frames} max_error={peak:e} signed_zero={zeros} flag_blocks={flags} missing_output_frames={no_output} rejected_calls={rejected}");
 }}
}}
