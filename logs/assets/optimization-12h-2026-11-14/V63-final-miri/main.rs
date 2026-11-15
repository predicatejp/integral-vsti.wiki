mod automation_mask { const COUNT:usize=134;
pub(crate) struct ParameterChanges([u64; COUNT.div_ceil(64)]);

impl ParameterChanges {
    #[inline]
    pub fn new(values: &[f64; COUNT], previous: &[f64; COUNT]) -> Self {
        use std::arch::x86_64::*;
        let mut words = [0; COUNT.div_ceil(64)];
        for (word, output) in words.iter_mut().enumerate().take(COUNT / 64) {
            for group in 0..8 {
                let offset = word * 64 + group * 8;
                // 対応するx86_64ではSSE2を常備する。offset..offset+8は両配列内。
                // !=比較はNaNを変更、+0/-0を同値とし、符号付きpackは-1/0を保持する。
                let bits = unsafe {
                    let pairs = std::array::from_fn::<_, 4, _>(|pair| {
                        _mm_cmpneq_pd(
                            _mm_loadu_pd(values.as_ptr().add(offset + pair * 2)),
                            _mm_loadu_pd(previous.as_ptr().add(offset + pair * 2)),
                        )
                    });
                    let first = _mm_castps_si128(_mm_shuffle_ps::<0x88>(
                        _mm_castpd_ps(pairs[0]),
                        _mm_castpd_ps(pairs[1]),
                    ));
                    let second = _mm_castps_si128(_mm_shuffle_ps::<0x88>(
                        _mm_castpd_ps(pairs[2]),
                        _mm_castpd_ps(pairs[3]),
                    ));
                    _mm_movemask_epi8(_mm_packs_epi16(
                        _mm_packs_epi32(first, second),
                        _mm_setzero_si128(),
                    ))
                };
                *output |= (bits as u64) << (group * 8);
            }
        }
        for index in COUNT / 64 * 64..COUNT {
            words[index / 64] |= u64::from(values[index] != previous[index]) << (index % 64);
        }
        Self(words)
    }

    #[inline]
    pub fn contains(&self, index: usize) -> bool {
        self.0[index / 64] & (1 << (index % 64)) != 0
    }

    #[inline]
    pub fn any(&self, first: usize, end: usize) -> bool {
        let first_word = first / 64;
        let last_word = (end - 1) / 64;
        let low = u64::MAX << (first % 64);
        let high = u64::MAX >> (63 - (end - 1) % 64);
        if first_word == last_word {
            self.0[first_word] & low & high != 0
        } else {
            (self.0[first_word] & low | self.0[last_word] & high) != 0
                || self.0[first_word + 1..last_word]
                    .iter()
                    .any(|word| *word != 0)
        }
    }
}


pub fn validate() { let a=[0.0;COUNT]; let mut b=a; for i in 0..COUNT { for v in [0.5,-0.0,f64::NAN,f64::INFINITY] { b[i]=v; let m=ParameterChanges::new(&a,&b); for j in 0..COUNT { assert_eq!(m.contains(j), i==j && v!=0.0); } assert_eq!(m.any(0,COUNT), v!=0.0); } b[i]=0.0; } }
}
mod automation_mask16 { const COUNT:usize=134;
pub(crate) struct ParameterChanges([u64; COUNT.div_ceil(64)]);

impl ParameterChanges {
    #[inline]
    pub fn new(values: &[f64; COUNT], previous: &[f64; COUNT]) -> Self {
        use std::arch::x86_64::*;
        let mut words = [0; COUNT.div_ceil(64)];
        for (word, output) in words.iter_mut().enumerate().take(COUNT / 64) {
            for group in 0..4 {
                let offset = word * 64 + group * 16;
                // 対応するx86_64ではSSE2を常備する。offset..offset+16は両配列内。
                // !=比較はNaNを変更、+0/-0を同値とし、符号付きpackは-1/0を保持する。
                let bits = unsafe {
                    let pairs = std::array::from_fn::<_, 8, _>(|pair| {
                        _mm_cmpneq_pd(
                            _mm_loadu_pd(values.as_ptr().add(offset + pair * 2)),
                            _mm_loadu_pd(previous.as_ptr().add(offset + pair * 2)),
                        )
                    });
                    let quarters = std::array::from_fn::<_, 4, _>(|i| {
                        _mm_castps_si128(_mm_shuffle_ps::<0x88>(
                            _mm_castpd_ps(pairs[2 * i]),
                            _mm_castpd_ps(pairs[2 * i + 1]),
                        ))
                    });
                    _mm_movemask_epi8(_mm_packs_epi16(
                        _mm_packs_epi32(quarters[0], quarters[1]),
                        _mm_packs_epi32(quarters[2], quarters[3]),
                    ))
                };
                *output |= (bits as u64) << (group * 16);
            }
        }
        for index in COUNT / 64 * 64..COUNT {
            words[index / 64] |= u64::from(values[index] != previous[index]) << (index % 64);
        }
        Self(words)
    }

    #[inline]
    pub fn contains(&self, index: usize) -> bool {
        self.0[index / 64] & (1 << (index % 64)) != 0
    }

    #[inline]
    pub fn any(&self, first: usize, end: usize) -> bool {
        let first_word = first / 64;
        let last_word = (end - 1) / 64;
        let low = u64::MAX << (first % 64);
        let high = u64::MAX >> (63 - (end - 1) % 64);
        if first_word == last_word {
            self.0[first_word] & low & high != 0
        } else {
            (self.0[first_word] & low | self.0[last_word] & high) != 0
                || self.0[first_word + 1..last_word]
                    .iter()
                    .any(|word| *word != 0)
        }
    }
}


pub fn validate() { let a=[0.0;COUNT]; let mut b=a; for i in 0..COUNT { for v in [0.5,-0.0,f64::NAN,f64::INFINITY] { b[i]=v; let m=ParameterChanges::new(&a,&b); for j in 0..COUNT { assert_eq!(m.contains(j), i==j && v!=0.0); } assert_eq!(m.any(0,COUNT), v!=0.0); } b[i]=0.0; } }
}
fn main(){automation_mask::validate();automation_mask16::validate();}
