// Copyright (C) 2026 Yusuke Oda
// SPDX-License-Identifier: AGPL-3.0-only
mod maximum;
mod limiter;
#[cfg(test)]
#[allow(dead_code)]
mod reference;
use limiter::Limiter;
use maximum::{Counts, Deque, Maximum, Tree};
use std::{hint::black_box, time::Instant, io::Write};
type Frame = [f64;2];

fn input(kind: &str, frames: usize, rate: f64) -> Vec<Frame> {
    let mut rng = 0x445830385f6d7573_u64;
    (0..frames).map(|n| {
        if kind == "stress" {
            let i = n % 512;
            let value = if i == 511 { 2.0 } else { 1.4-0.6*i as f64/510.0 };
            [value,0.8*value]
        } else {
            assert_eq!(kind,"music");
            rng ^= rng << 13; rng ^= rng >> 7; rng ^= rng << 17;
            let noise = (rng>>11) as f64/9007199254740992.0*2.0-1.0;
            let t = n as f64/rate;
            let pulse = (-12.0*(t*2.0).fract()).exp();
            let bass = 0.65*(std::f64::consts::TAU*55.0*t).sin();
            let chord = 0.2*(std::f64::consts::TAU*220.0*t).sin()+0.16*(std::f64::consts::TAU*277.182631*t+0.2).sin();
            let hit = 0.3*pulse*noise;
            [bass+chord+hit,0.91*bass+0.13*(std::f64::consts::TAU*329.627557*t).sin()+0.7*hit]
        }
    }).collect()
}
fn process<M: Maximum>(effect: &mut Limiter<M>, input: &[Frame], output: &mut [Frame], block: usize) {
    for (x,y) in input.chunks(block).zip(output.chunks_mut(block)) {
        effect.process_samples(black_box(x),black_box(y));
    }
}
fn stats(output: &[Frame]) -> (u64,f64,f64) {
    let mut hash = 0xcbf29ce484222325_u64; let mut peak=0_f64; let mut sum=0.0;
    for value in output.iter().flatten() {
        assert!(value.is_finite()); peak=peak.max(value.abs());sum+=value*value;
        hash=(hash^value.to_bits()).wrapping_mul(0x100000001b3);
    }
    (hash,peak,(sum/(output.len()*2) as f64).sqrt())
}
fn duration_json(samples: &[u64]) -> String {
    let mut ordered=samples.to_vec();ordered.sort_unstable();
    let mean=samples.iter().map(|&x|x as f64).sum::<f64>()/samples.len() as f64;
    let rank=(samples.len()*99).div_ceil(100)-1;
    format!("{{\"count\":{},\"mean_ns\":{mean},\"p99_nearest_rank_ns\":{},\"observed_max_ns\":{},\"durations_ns\":{:?}}}",samples.len(),ordered[rank],ordered.last().unwrap(),samples)
}
fn measure<M: Maximum>(case: &str, rate: f64, block: usize, seconds: f64, burn_ms: f64) {
    let parts:Vec<_>=case.split('-').collect();let lookahead:f64=parts[1].parse().unwrap();
    let prepare=(2.0*rate).round() as usize;let frames=(rate*seconds).round() as usize;
    let input=input(parts[3],prepare+frames,rate);
    let mut output=vec![[0.0;2];input.len()];let mut effect=Limiter::<M>::new(rate,lookahead);
    let burn_start=Instant::now();let mut cycles=0;
    loop {
        effect.reset();process(&mut effect,&input,&mut output,block);black_box(&output);cycles+=1;
        if burn_start.elapsed().as_secs_f64()*1000.0>=burn_ms { break; }
    }
    let burn_ns=burn_start.elapsed().as_nanos();
    effect.reset();process(&mut effect,&input[..prepare],&mut output[..prepare],block);
    let start=Instant::now();process(&mut effect,&input[prepare..],&mut output[prepare..],block);black_box(&output);
    let elapsed=start.elapsed().as_nanos();let(hash,peak,rms)=stats(&output[prepare..]);
    // Separate diagnostic passes. Clock calls and duration stores are outside the primary DSP measurement.
    let mut callback_ns=vec![0_u64;frames.div_ceil(block)];let mut bypass_ns=vec![0_u64;callback_ns.len()];
    effect.reset();process(&mut effect,&input[..prepare],&mut output[..prepare],block);
    for ((x,y),duration) in input[prepare..].chunks(block).zip(output[prepare..].chunks_mut(block)).zip(&mut callback_ns) {
        let start=Instant::now();effect.process_samples(black_box(x),black_box(y));*duration=start.elapsed().as_nanos() as u64;
    }
    black_box(&output);let diagnostic_stats=stats(&output[prepare..]);assert_eq!(diagnostic_stats,(hash,peak,rms));
    // Equivalent buffer/clock calls for reference overhead, with no subtraction.
    output[..prepare].copy_from_slice(&input[..prepare]);
    for ((x,y),duration) in input[prepare..].chunks(block).zip(output[prepare..].chunks_mut(block)).zip(&mut bypass_ns) {
        let start=Instant::now();black_box(y).copy_from_slice(black_box(x));*duration=start.elapsed().as_nanos() as u64;
    }
    black_box(&output);
    let callbacks=duration_json(&callback_ns);let bypass=duration_json(&bypass_ns);
    println!("{{\"case_id\":\"{case}\",\"frames\":{frames},\"channels\":2,\"elapsed_ns\":{elapsed},\"ns_per_frame\":{},\"burn_in_ns\":{burn_ns},\"burn_in_cycles\":{cycles},\"checksum\":\"{hash:016x}\",\"peak\":{peak},\"rms\":{rms},\"state_bytes\":{},\"latency_samples\":{},\"callback_timing\":{{\"effect\":{callbacks},\"bypass\":{bypass}}}}}",elapsed as f64/frames as f64,effect.state_bytes(),effect.latency_samples());
}
fn operations() {
    println!("{{\"scope\":\"instrumented operation counts only; not used for CPU timings\",\"cases\":[");
    let mut comma=false;
    for rate in [44100.0_f64,48000.0,96000.0] { for ms in [5.0,10.0] { for signal in ["music","stress"] {
        let delay=(rate*ms*0.001).round() as usize;let data=input(signal,(rate*6.0) as usize,rate);
        let mut a=Deque::new(delay+1);let mut b=Tree::new(delay+1);
        let mut total_a=Counts::default();let mut total_b=Counts::default();
        let(mut max_pops,mut at,mut max_comparisons,mut max_nodes,mut max_back)=(0,0,0,0,0);
        for(n,x)in data.iter().enumerate(){
            let peak=(x[0]*10_f64.powf(6.0/20.0)).abs().max((x[1]*10_f64.powf(6.0/20.0)).abs()).max(10_f64.powf(-1.0/20.0));
            let(mut ca,mut cb)=(Counts::default(),Counts::default());
            assert_eq!(a.counted_sample(peak,&mut ca).to_bits(),b.counted_sample(peak,&mut cb).to_bits());
            if ca.pops>max_pops {max_pops=ca.pops;at=n;}
            max_comparisons=max_comparisons.max(ca.comparisons);max_nodes=max_nodes.max(cb.node_updates);
            max_back=max_back.max(ca.back_pops);
            total_a.comparisons+=ca.comparisons;total_a.pops+=ca.pops;total_a.pushes+=ca.pushes;
            total_a.front_pops+=ca.front_pops;total_a.back_pops+=ca.back_pops;
            total_b.comparisons+=cb.comparisons;total_b.node_updates+=cb.node_updates;
        }
        assert!(a.valid()&&b.valid());
        if comma {println!(",");}comma=true;
        println!("{{\"rate\":{rate},\"lookahead_ms\":{ms},\"window\":{},\"signal\":\"{signal}\",\"frames\":{},\"deque\":{{\"total_comparisons\":{},\"total_pops\":{},\"total_front_pops\":{},\"total_back_pops\":{},\"total_pushes\":{},\"maximum_pops_per_sample\":{max_pops},\"maximum_back_pops_per_sample\":{max_back},\"first_maximum_sample\":{at},\"maximum_comparisons_per_sample\":{max_comparisons}}},\"tree\":{{\"total_comparisons\":{},\"total_node_updates\":{},\"maximum_node_updates_per_sample\":{max_nodes}}}}}",delay+1,data.len(),total_a.comparisons,total_a.pops,total_a.front_pops,total_a.back_pops,total_a.pushes,total_b.comparisons,total_b.node_updates);
    }}}
    println!("]}}");
}
fn render<M: Maximum>(args: &[String]) {
    let rate=args[1].parse().unwrap();let lookahead=args[2].parse().unwrap();let frames=args[4].parse().unwrap();
    let data=input(&args[3],frames,rate);let mut effect=Limiter::<M>::new(rate,lookahead);
    let mut output=Vec::with_capacity(frames);let mut stored=Vec::with_capacity(frames*5);
    for &x in &data { let y=effect.process_sample(x);output.push(y);stored.extend([x[0],x[1],y[0],y[1],effect.state.gain]); }
    assert!(effect.valid());let(hash,peak,rms)=stats(&output);
    let mut file=std::io::BufWriter::new(std::fs::File::create(&args[5]).unwrap());
    for value in stored {file.write_all(&value.to_le_bytes()).unwrap();}file.flush().unwrap();
    println!("{{\"frames\":{frames},\"rate\":{rate},\"lookahead_ms\":{lookahead},\"method\":\"{}\",\"signal\":\"{}\",\"columns\":[\"input_l\",\"input_r\",\"output_l\",\"output_r\",\"gain\"],\"state_valid\":true,\"state_bytes\":{},\"latency_samples\":{},\"checksum\":\"{hash:016x}\",\"peak\":{peak},\"rms\":{rms}}}",args[0],args[3],effect.state_bytes(),effect.latency_samples());
}
fn main(){
    let args:Vec<_>=std::env::args().skip(1).collect();
    match args[0].as_str(){
        "operations"=>operations(),
        "render"=>match args[1].as_str(){"deque"=>render::<Deque>(&args[1..]),"tree"=>render::<Tree>(&args[1..]),_=>panic!()},
        "bench"=>{
            assert_eq!(args.len(),6);let rate=args[2].parse().unwrap();let block=args[3].parse().unwrap();
            let seconds=args[4].parse().unwrap();let burn=args[5].parse().unwrap();
            let parts:Vec<_>=args[1].split('-').collect();assert_eq!(parts.len(),4);assert_eq!(parts[2].parse::<usize>().unwrap(),block);
            match parts[0]{"deque"=>measure::<Deque>(&args[1],rate,block,seconds,burn),"tree"=>measure::<Tree>(&args[1],rate,block,seconds,burn),_=>panic!()}
        },_=>panic!("bench|operations")
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::alloc::{GlobalAlloc, Layout, System};
    use std::sync::atomic::{AtomicBool, AtomicUsize, Ordering};
    struct CountingAllocator;
    static TRACK: AtomicBool = AtomicBool::new(false);
    static ALLOCATIONS: AtomicUsize = AtomicUsize::new(0);
    static DEALLOCATIONS: AtomicUsize = AtomicUsize::new(0);
    // Test-only forwarding allocator; each original Layout and pointer is passed to System unchanged.
    unsafe impl GlobalAlloc for CountingAllocator {
        unsafe fn alloc(&self, layout: Layout) -> *mut u8 {
            if TRACK.load(Ordering::Relaxed) { ALLOCATIONS.fetch_add(1,Ordering::Relaxed); }
            unsafe { System.alloc(layout) }
        }
        unsafe fn dealloc(&self, pointer: *mut u8, layout: Layout) {
            if TRACK.load(Ordering::Relaxed) { DEALLOCATIONS.fetch_add(1,Ordering::Relaxed); }
            unsafe { System.dealloc(pointer,layout) }
        }
        unsafe fn realloc(&self, pointer: *mut u8, layout: Layout, size: usize) -> *mut u8 {
            if TRACK.load(Ordering::Relaxed) { ALLOCATIONS.fetch_add(1,Ordering::Relaxed); }
            unsafe { System.realloc(pointer,layout,size) }
        }
    }
    #[global_allocator]
    static ALLOCATOR: CountingAllocator = CountingAllocator;
    #[test]
    fn processing_parameter_changes_and_reset_allocate_nothing() {
        let data=input("stress",48007,48000.0);let mut output=vec![[0.0;2];data.len()];
        let(mut d,mut t)=(Limiter::<Deque>::new(48000.0,10.0),Limiter::<Tree>::new(48000.0,10.0));
        ALLOCATIONS.store(0,Ordering::Relaxed);DEALLOCATIONS.store(0,Ordering::Relaxed);
        TRACK.store(true,Ordering::Relaxed);
        process(&mut d,&data,&mut output,16);process(&mut t,&data,&mut output,16);
        d.set_parameters(-12.0,12.0,0.0);t.set_parameters(-12.0,12.0,0.0);
        d.reset();t.reset();process(&mut d,&data,&mut output,256);process(&mut t,&data,&mut output,256);
        TRACK.store(false,Ordering::Relaxed);
        assert_eq!(ALLOCATIONS.load(Ordering::Relaxed),0);assert_eq!(DEALLOCATIONS.load(Ordering::Relaxed),0);
    }
    #[test]
    fn maxima_match_naive_and_counted_paths() {
        for length in [1,2,3,17,241,481,961] {
            let mut deque=Deque::new(length);let mut tree=Tree::new(length);
            let(mut counted_d,mut counted_t)=(deque.clone(),tree.clone());
            let data:Vec<_>=(0..10000).map(|i|if i%79==0{0.0}else{(i as f64*0.731).sin().abs()}).collect();
            for(n,&v)in data.iter().enumerate(){
                let expected=data[n.saturating_sub(length-1)..=n].iter().copied().fold(0.0,f64::max);
                for actual in [deque.process_sample(v),tree.process_sample(v),counted_d.counted_sample(v,&mut Counts::default()),counted_t.counted_sample(v,&mut Counts::default())] {assert_eq!(actual.to_bits(),expected.to_bits());}
            }
            assert_eq!(deque,counted_d);assert_eq!(tree,counted_t);assert!(deque.valid()&&tree.valid());
        }
    }
    #[test]
    fn audio_reference_state_and_variable_chunks_match() {
        for rate in [44100.0_f64,48000.0,96000.0] {for ms in [5.0,10.0] {for kind in ["music","stress"] {
            let data=input(kind,48007,rate);
            let mut d=Limiter::<Deque>::new(rate,ms);let mut t=Limiter::<Tree>::new(rate,ms);
            let mut old=reference::Limiter::new(reference::LimiterMethod::MaxBox,reference::StereoLink::Maximum,rate,ms);
            let mut expected=Vec::new();
            for (n,&x) in data.iter().enumerate(){
                if n%631==0 {
                    let p=reference::LimiterParameters {ceiling_db:if n%2==0{-1.0}else{-12.0},input_gain_db:if n%3==0{0.0}else{12.0},release_ms:if n%5==0{0.0}else{300.0}};
                    old.set_parameters(p);d.set_parameters(p.ceiling_db,p.input_gain_db,p.release_ms);t.set_parameters(p.ceiling_db,p.input_gain_db,p.release_ms);
                }
                let a=d.process_sample(x);let b=t.process_sample(x);let r=old.process_sample(x);
                assert_eq!(a.map(f64::to_bits),b.map(f64::to_bits));assert_eq!(a.map(f64::to_bits),r.map(f64::to_bits),"{rate} {ms} {kind} {n}");
                assert_eq!(d.state.gain.to_bits(),old.gains()[0].to_bits());expected.push(a);
            }
            assert_eq!(d.state,t.state);assert!(d.valid()&&t.valid());
            // Constant parameters: scalar and a sequence including empty/changing chunks.
            d.reset();t.reset();d.set_parameters(-1.0,6.0,100.0);t.set_parameters(-1.0,6.0,100.0);d.reset();t.reset();
            let mut scalar=vec![[0.0;2];data.len()];d.process_samples(&data,&mut scalar);
            let mut actual=vec![[0.0;2];data.len()];let mut offset=0;
            for size in [0,1,7,16,64,127,256,511].into_iter().cycle(){
                let end=(offset+size).min(data.len());t.process_samples(&data[offset..end],&mut actual[offset..end]);offset=end;if offset==data.len(){break;}
            }
            assert_eq!(scalar.iter().flatten().map(|v|v.to_bits()).collect::<Vec<_>>(),actual.iter().flatten().map(|v|v.to_bits()).collect::<Vec<_>>());
            assert_eq!(d.state,t.state);assert!(d.valid()&&t.valid());
        }}}
    }
}
