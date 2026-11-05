// Copyright (C) 2026 Yusuke Oda
// SPDX-License-Identifier: AGPL-3.0-only
mod dynamics;
use dynamics::*;
use std::alloc::{GlobalAlloc, Layout, System};
use std::sync::atomic::{AtomicBool, AtomicUsize, Ordering};
struct Tracked;
static ACTIVE: AtomicBool = AtomicBool::new(false);
static CALLS: AtomicUsize = AtomicUsize::new(0);
unsafe impl GlobalAlloc for Tracked {
    unsafe fn alloc(&self, layout: Layout) -> *mut u8 {
        if ACTIVE.load(Ordering::Relaxed) {
            CALLS.fetch_add(1, Ordering::Relaxed);
        }
        unsafe { System.alloc(layout) }
    }
    unsafe fn dealloc(&self, ptr: *mut u8, layout: Layout) {
        if ACTIVE.load(Ordering::Relaxed) {
            CALLS.fetch_add(1, Ordering::Relaxed);
        }
        unsafe { System.dealloc(ptr, layout) }
    }
    unsafe fn realloc(&self, ptr: *mut u8, layout: Layout, new_size: usize) -> *mut u8 {
        if ACTIVE.load(Ordering::Relaxed) {
            CALLS.fetch_add(1, Ordering::Relaxed);
        }
        unsafe { System.realloc(ptr, layout, new_size) }
    }
}
#[global_allocator]
static ALLOCATOR: Tracked = Tracked;
fn main() {
    let input: Vec<_> = (0..65536)
        .map(|n| {
            [
                (n as f64 * 0.013).sin() * 4.0,
                (n as f64 * 0.017).sin() * 2.0,
            ]
        })
        .collect();
    let mut output = vec![[0.0; 2]; input.len()];
    for method in [
        CompressorMethod::PeakLog,
        CompressorMethod::PeakLinear,
        CompressorMethod::RmsIir,
        CompressorMethod::RmsWindow,
        CompressorMethod::PeakLinearGain,
    ] {
        for link in [
            StereoLink::Maximum,
            StereoLink::EnergyAverage,
            StereoLink::Independent,
        ] {
            let mut c = Compressor::new(method, link, 48000.0, 10.0);
            ACTIVE.store(true, Ordering::Relaxed);
            c.process_samples(&input, &mut output);
            c.set_parameters(CompressorParameters {
                threshold_db: -24.0,
                ..Default::default()
            });
            c.process_samples(&input, &mut output);
            c.reset();
            ACTIVE.store(false, Ordering::Relaxed);
        }
    }
    for method in [
        LimiterMethod::Instant,
        LimiterMethod::MaxBox,
        LimiterMethod::MaxTriangle,
        LimiterMethod::MaxCompensated,
        LimiterMethod::InverseBox,
        LimiterMethod::InverseTriangle,
    ] {
        for link in [StereoLink::Maximum, StereoLink::Independent] {
            for delay in [0.0, 1.0, 5.0] {
                let mut l = Limiter::new(method, link, 48000.0, delay);
                ACTIVE.store(true, Ordering::Relaxed);
                l.process_samples(&input, &mut output);
                l.set_parameters(LimiterParameters {
                    ceiling_db: -12.0,
                    input_gain_db: 12.0,
                    release_ms: 0.0,
                });
                l.process_samples(&input, &mut output);
                l.reset();
                ACTIVE.store(false, Ordering::Relaxed);
            }
        }
    }
    let count = CALLS.load(Ordering::Relaxed);
    assert_eq!(count, 0);
    println!(
        "{{\"processing_allocation_or_deallocation_calls\":{count},\"configurations\":51,\"frames_each\":131072}}"
    );
}
