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

#[target_feature(enable="avx2")]
unsafe fn changed_avx4(a: &Values,b:&Values)->[u64;3] {
    let mut changed=[0;3];
    for (word,out) in changed[..2].iter_mut().enumerate() {
        for group in 0..16 {
            let offset=word*64+group*4;
            let bits=unsafe { _mm256_movemask_pd(_mm256_cmp_pd::<_CMP_NEQ_UQ>(_mm256_loadu_pd(a.as_ptr().add(offset)),_mm256_loadu_pd(b.as_ptr().add(offset)))) };
            *out|=(bits as u64)<<(group*4);
        }
    }
    for i in 0..6 { changed[2]|=u64::from(a[128+i]!=b[128+i])<<i; }
    changed
}

#[target_feature(enable="avx2")]
unsafe fn changed_avx16(a:&Values,b:&Values)->[u64;3] {
    let mut changed=[0;3];
    for (word,out) in changed[..2].iter_mut().enumerate() {
        for group in 0..4 {
            let offset=word*64+group*16;
            let bits=unsafe {
                let c=std::array::from_fn::<_,4,_>(|i|_mm256_cmp_pd::<_CMP_NEQ_UQ>(_mm256_loadu_pd(a.as_ptr().add(offset+i*4)),_mm256_loadu_pd(b.as_ptr().add(offset+i*4))));
                let q0=_mm256_castps_si256(_mm256_shuffle_ps::<0x88>(_mm256_castpd_ps(c[0]),_mm256_castpd_ps(c[1])));
                let q1=_mm256_castps_si256(_mm256_shuffle_ps::<0x88>(_mm256_castpd_ps(c[2]),_mm256_castpd_ps(c[3])));
                let halves=_mm256_packs_epi32(q0,q1);
                let bytes=_mm_packs_epi16(_mm256_castsi256_si128(halves),_mm256_extracti128_si256::<1>(halves));
                let ordered=_mm_shuffle_epi8(bytes,_mm_setr_epi8(0,1,8,9,2,3,10,11,4,5,12,13,6,7,14,15));
                _mm_movemask_epi8(ordered)
            };
            *out|=(bits as u64)<<(group*16);
        }
    }
    for i in 0..6 { changed[2]|=u64::from(a[128+i]!=b[128+i])<<i; }
    changed
}

#[target_feature(enable="avx2")]
unsafe fn changed_avx32(a:&Values,b:&Values)->[u64;3] {
    let mut changed=[0;3];
    for (word,out) in changed[..2].iter_mut().enumerate() {
        for group in 0..2 {
            let offset=word*64+group*32;
            let bits=unsafe {
                let c=std::array::from_fn::<_,8,_>(|i|_mm256_cmp_pd::<_CMP_NEQ_UQ>(_mm256_loadu_pd(a.as_ptr().add(offset+i*4)),_mm256_loadu_pd(b.as_ptr().add(offset+i*4))));
                let q=std::array::from_fn::<_,4,_>(|i|_mm256_permute4x64_epi64::<0xd8>(_mm256_castps_si256(_mm256_shuffle_ps::<0x88>(_mm256_castpd_ps(c[i*2]),_mm256_castpd_ps(c[i*2+1])))));
                let halves0=_mm256_packs_epi32(q[0],q[1]);
                let halves1=_mm256_packs_epi32(q[2],q[3]);
                let bytes=_mm256_packs_epi16(halves0,halves1);
                let ordered=_mm256_permutevar8x32_epi32(bytes,_mm256_setr_epi32(0,4,1,5,2,6,3,7));
                _mm256_movemask_epi8(ordered) as u32
            };
            *out|=u64::from(bits)<<(group*32);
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
#[inline(never)]
fn mask16(a:&Values,b:&Values)->u64 { classify(changed16(a,b)) }
#[inline(never)]
fn avx4(a:&Values,b:&Values)->u64 { classify(if std::is_x86_feature_detected!("avx2") {unsafe{changed_avx4(a,b)}}else{changed16(a,b)}) }
#[inline(never)]
fn avx16(a:&Values,b:&Values)->u64 { classify(if std::is_x86_feature_detected!("avx2") {unsafe{changed_avx16(a,b)}}else{changed16(a,b)}) }
#[inline(never)]
fn avx32(a:&Values,b:&Values)->u64 { classify(if std::is_x86_feature_detected!("avx2") {unsafe{changed_avx32(a,b)}}else{changed16(a,b)}) }

fn validate() {
    assert!(std::is_x86_feature_detected!("avx2"));
    let mut a=[0.0;COUNT]; let mut b=a;
    for index in 0..COUNT {
        for (x,y) in [(0.0,-0.0),(0.0,0.5),(0.5,0.5),(f64::NAN,f64::NAN),(f64::INFINITY,f64::INFINITY),(-0.5,0.5)] {
            a[index]=x;b[index]=y;
            let mut expected=[0;3];
            expected[index/64]=u64::from(x!=y)<<(index%64);
            assert_eq!(changed16(&a,&b),expected);
            unsafe {
                assert_eq!(changed_avx4(&a,&b),expected);
                assert_eq!(changed_avx16(&a,&b),expected);
                assert_eq!(changed_avx32(&a,&b),expected);
            }
            assert_eq!(mask16(&a,&b),avx4(&a,&b));
            assert_eq!(mask16(&a,&b),avx16(&a,&b));
            assert_eq!(mask16(&a,&b),avx32(&a,&b));
        }
        a[index]=0.0;b[index]=0.0;
    }
}

fn run(function: fn(&Values,&Values)->u64,a:&Values,b:&Values,count:usize) -> (u64,u64) {
    let start=Instant::now();let mut checksum=0u64;
    for _ in 0..count { checksum=checksum.wrapping_add(black_box(function(black_box(a),black_box(b)))); }
    (start.elapsed().as_nanos() as u64,checksum)
}

fn main() {
    // Force the standard-library CPU feature cache to initialize before any timed callback.
    black_box(std::is_x86_feature_detected!("avx2"));
    let args:Vec<_>=std::env::args().collect();
    if args.len()==1 { validate(); println!("mask semantics: valid at every one of134positions, signed zeros, NaNs, infinities and negative values"); return; }
    let function:fn(&Values,&Values)->u64=match args[1].as_str(){"mask16"=>mask16,"avx4"=>avx4,"avx16"=>avx16,"avx32"=>avx32,_=>panic!("method")};
    let name=&args[2];
    let count:usize=args.get(3).map_or(1_000_000,|x|x.parse().unwrap());
    let a=std::array::from_fn(|i| ((i*73)%257) as f64/256.0);
    let mut b=a;
    if name=="multi" { for i in [19,37,66,133] { b[i] += if b[i]<0.5 {0.25} else {-0.25}; } }
    else if name!="unchanged" { let index:usize=name.parse().unwrap(); b[index] += if b[index]<0.5 {0.25} else {-0.25}; }
    let warm=Instant::now(); let mut warm_count=0;
    while warm.elapsed().as_millis()<10 { black_box(run(function,&a,&b,10_000));warm_count+=1; }
    let burn_in_ns=warm.elapsed().as_nanos();
    let (ns,checksum)=run(function,&a,&b,count);
    println!("{{\"ns\":{},\"measurement_ns\":{ns},\"iterations\":{count},\"burn_in_ns\":{burn_in_ns},\"burn_in_cycles\":{warm_count},\"checksum\":{checksum}}}",ns as f64/count as f64);
}
