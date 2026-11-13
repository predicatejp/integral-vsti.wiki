use std::arch::x86_64::*;
use std::hint::black_box;
use std::time::Instant;
const COUNT: usize = 134;
type Values = [f64; COUNT];

#[inline]
unsafe fn pair(a: &Values, b: &Values, i: usize) -> __m128d {
    // Every caller limits i to <=132, so both unaligned loads stay in the arrays.
    unsafe { _mm_cmpneq_pd(_mm_loadu_pd(a.as_ptr().add(i)), _mm_loadu_pd(b.as_ptr().add(i))) }
}

#[inline]
unsafe fn quartet(a: &Values, b: &Values, i: usize) -> __m128 {
    // Select the low32 bits of each comparison lane, preserving its all-zero/all-one mask.
    unsafe { _mm_shuffle_ps::<0x88>(_mm_castpd_ps(pair(a,b,i)), _mm_castpd_ps(pair(a,b,i+2))) }
}

#[inline]
fn changed16(a: &Values, b: &Values) -> [u64;3] {
    let mut changed=[0;3];
    for (word,out) in changed[..2].iter_mut().enumerate() {
        for group in 0..4 {
            let offset=word*64+group*16;
            let bits=unsafe {
                let q=std::array::from_fn::<_,4,_>(|i|_mm_castps_si128(quartet(a,b,offset+i*4)));
                _mm_movemask_epi8(_mm_packs_epi16(_mm_packs_epi32(q[0],q[1]),_mm_packs_epi32(q[2],q[3])))
            };
            *out|=(bits as u64)<<(group*16);
        }
    }
    for i in 0..6 { changed[2]|=u64::from(a[128+i]!=b[128+i])<<i; }
    changed
}

const fn range_mask(first: usize, end: usize) -> [u64;3] {
    let mut result=[0;3]; let mut i=first;
    while i<end { result[i/64] |= 1 << (i%64); i+=1; }
    result
}

macro_rules! groups {
    ($visitor:ident, $out:ident, $a:ident, $b:ident) => {
        $visitor!($out,$a,$b,0,0,8);
        $visitor!($out,$a,$b,1,8,9);
        $visitor!($out,$a,$b,2,9,11);
        $visitor!($out,$a,$b,3,11,12);
        $visitor!($out,$a,$b,4,12,13);
        $visitor!($out,$a,$b,5,13,14);
        $visitor!($out,$a,$b,6,14,20);
        $visitor!($out,$a,$b,7,20,22);
        $visitor!($out,$a,$b,8,22,29);
        $visitor!($out,$a,$b,9,29,31);
        $visitor!($out,$a,$b,10,31,34);
        $visitor!($out,$a,$b,11,34,42);
        $visitor!($out,$a,$b,12,42,130);
        $visitor!($out,$a,$b,13,130,132);
        $visitor!($out,$a,$b,14,132,134);
    }
}
macro_rules! mask_group {
    ($out:ident,$a:ident,$unused:ident,$bit:literal,$first:literal,$end:literal) => {
        {
            const MASK: [u64;3] = range_mask($first,$end);
            $out |= u64::from(($a[0]&MASK[0])|($a[1]&MASK[1])|($a[2]&MASK[2]) !=0) << $bit;
        }
    }
}

#[inline]
fn classify(changes: [u64;3]) -> u64 {
    if changes == [0;3] { return 0; }
    let mut flags=0;
    groups!(mask_group,flags,changes,ignored);
    flags
}

#[inline]
fn dual_masks(values:&Values, previous:&Values)->([u64;3],[u64;3]) {
    let mut numeric=[0;3];let mut copy=[0;3];
    for word in 0..2 {
        for group in 0..4 {
            let offset=word*64+group*16;
            let (n,c)=unsafe {
                // != produces all ones. A signed-zero-only difference contributes only the sign bit.
                let pairs=std::array::from_fn::<_,8,_>(|i| {
                    let a=_mm_loadu_pd(values.as_ptr().add(offset+i*2));
                    let b=_mm_loadu_pd(previous.as_ptr().add(offset+i*2));
                    _mm_or_pd(_mm_cmpneq_pd(a,b),_mm_xor_pd(a,b))
                });
                let q=std::array::from_fn::<_,4,_>(|i|_mm_castps_si128(_mm_shuffle_ps::<0xdd>(_mm_castpd_ps(pairs[i*2]),_mm_castpd_ps(pairs[i*2+1]))));
                let bytes=_mm_packs_epi16(_mm_packs_epi32(q[0],q[1]),_mm_packs_epi32(q[2],q[3]));
                // bytes are 0xff (numeric), 0x80 (+0/-0 only), or 0.
                (_mm_movemask_epi8(_mm_add_epi8(bytes,bytes)),_mm_movemask_epi8(bytes))
            };
            numeric[word]|=(n as u64)<<(group*16);
            copy[word]|=(c as u64)<<(group*16);
        }
    }
    for i in 128..COUNT {
        let n=values[i]!=previous[i];
        numeric[2]|=u64::from(n)<<(i-128);
        copy[2]|=u64::from(n || values[i].to_bits()!=previous[i].to_bits())<<(i-128);
    }
    (numeric,copy)
}

#[inline]
fn sign_mask(values:&Values,previous:&Values)->([u64;3],bool) {
    let mut changed=[0;3];
    // x86_64 includes SSE2; each 16-value group stays in the first128 array positions.
    let mut signs=unsafe{_mm_setzero_pd()};
    for (word,out) in changed[..2].iter_mut().enumerate() {
        for group in 0..4 {
            let offset=word*64+group*16;
            let bits=unsafe {
                let pairs=std::array::from_fn::<_,8,_>(|i| {
                    let a=_mm_loadu_pd(values.as_ptr().add(offset+i*2));
                    let b=_mm_loadu_pd(previous.as_ptr().add(offset+i*2));
                    signs=_mm_or_pd(signs,_mm_xor_pd(a,b));
                    _mm_cmpneq_pd(a,b)
                });
                let q=std::array::from_fn::<_,4,_>(|i|_mm_castps_si128(_mm_shuffle_ps::<0x88>(_mm_castpd_ps(pairs[i*2]),_mm_castpd_ps(pairs[i*2+1]))));
                _mm_movemask_epi8(_mm_packs_epi16(_mm_packs_epi32(q[0],q[1]),_mm_packs_epi32(q[2],q[3])))
            };
            *out|=(bits as u64)<<(group*16);
        }
    }
    let mut sign_changed=unsafe{_mm_movemask_pd(signs)}!=0;
    for i in 128..COUNT {
        changed[2]|=u64::from(values[i]!=previous[i])<<(i-128);
        sign_changed|=(values[i].to_bits()^previous[i].to_bits())>>63 !=0;
    }
    (changed,sign_changed)
}

#[inline]
fn sparse_store(mask:[u64;3],values:&Values,previous:&mut Values) {
    for (word,mut bits) in mask.into_iter().enumerate() {
        while bits!=0 {
            let index=word*64+bits.trailing_zeros() as usize;
            previous[index]=values[index];
            bits&=bits-1;
        }
    }
}

#[inline(never)]
fn full_copy(values:&Values,previous:&mut Values)->u64 {
    let flags=classify(changed16(values,previous));
    if flags!=0 { *previous=*values; }
    flags
}
#[inline(never)]
fn sparse_dual(values:&Values,previous:&mut Values)->u64 {
    let (numeric,copy)=dual_masks(values,previous);
    let flags=classify(numeric);
    if flags!=0 { sparse_store(copy,values,previous); }
    flags
}
#[inline(never)]
fn sparse_sign(values:&Values,previous:&mut Values)->u64 {
    let (numeric,sign_changed)=sign_mask(values,previous);
    let flags=classify(numeric);
    if flags!=0 {
        if sign_changed { *previous=*values; }
        else { sparse_store(numeric,values,previous); }
    }
    flags
}

type Function=fn(&Values,&mut Values)->u64;
fn check(values:&Values,previous:&Values) {
    let mut expected=*previous;
    let flags=full_copy(values,&mut expected);
    for method in [sparse_dual as Function,sparse_sign] {
        let mut actual=*previous;
        assert_eq!(method(values,&mut actual),flags);
        for i in 0..COUNT { assert_eq!(actual[i].to_bits(),expected[i].to_bits(),"index {i}"); }
    }
}
fn validate() {
    let base=std::array::from_fn(|i|((i*73)%257)as f64/256.0);
    for index in 0..COUNT {
        for (x,y) in [(0.0,-0.0),(0.0,0.5),(0.5,0.5),(f64::NAN,f64::NAN),(f64::INFINITY,f64::INFINITY),(-0.5,0.5),(f64::from_bits(0x7ff8000000000001),f64::from_bits(0x7ff8000000000002))] {
            let mut values=base;let mut previous=base;
            values[index]=x;previous[index]=y;
            check(&values,&previous);
            // Signed zeros in other positions must be copied when any numeric change occurs.
            values[(index+1)%COUNT]=-0.0;previous[(index+1)%COUNT]=0.0;
            values[(index+31)%COUNT]=0.0;previous[(index+31)%COUNT]=-0.0;
            check(&values,&previous);
            check(&previous,&values);
        }
    }
    let negative=base.map(|v|-v);
    check(&negative,&base);check(&base,&negative);
    println!("validated snapshot bits at all134positions, signed zero only/mixed changes, NaN payloads, infinities and dense changes");
}
fn run(function:Function,a:&Values,b:&Values,count:usize)->(u64,u64) {
    let mut previous=*a;let mut checksum=0u64;
    let start=Instant::now();
    for i in 0..count {
        let values=if i&1==0 {b}else{a};
        checksum=checksum.wrapping_add(black_box(function(black_box(values),black_box(&mut previous))));
    }
    let elapsed=start.elapsed().as_nanos() as u64;
    for value in previous { checksum=checksum.rotate_left(7)^value.to_bits(); }
    (elapsed,checksum)
}
fn main() {
    let args:Vec<_>=std::env::args().collect();
    if args.len()==1 {validate();return;}
    let function:Function=match args[1].as_str(){"full"=>full_copy,"dual"=>sparse_dual,"sign"=>sparse_sign,_=>panic!("method")};
    let name=&args[2];let count:usize=args.get(3).map_or(1_000_000,|x|x.parse().unwrap());
    let mut a=std::array::from_fn(|i|((i*73)%257)as f64/256.0);let mut b=a;
    if name=="multi" { for i in [19,37,66,133] {b[i]+=if b[i]<0.5 {0.25}else{-0.25};} }
    else if name=="mixed-zero" {a[0]=0.0;b[0]=-0.0;b[66]+=0.125;}
    else if name=="zero-only" {a[0]=0.0;b[0]=-0.0;}
    else if name!="unchanged" {let i:usize=name.parse().unwrap();b[i]+=if b[i]<0.5 {0.25}else{-0.25};}
    let warm=Instant::now();let mut warm_count=0;
    while warm.elapsed().as_millis()<10 {black_box(run(function,&a,&b,10_000));warm_count+=1;}
    let burn_in_ns=warm.elapsed().as_nanos();let(ns,checksum)=run(function,&a,&b,count);
    println!("{{\"ns\":{},\"measurement_ns\":{ns},\"iterations\":{count},\"burn_in_ns\":{burn_in_ns},\"burn_in_cycles\":{warm_count},\"checksum\":{checksum}}}",ns as f64/count as f64);
}
