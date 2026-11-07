#![allow(dead_code)]
#[path="../../before/chorus/src/chorus.rs"] mod chorus;
#[path="../../before/flanger/src/flanger.rs"] mod flanger;
#[path="../../before/phaser/src/phaser.rs"] mod phaser;
#[unsafe(no_mangle)] #[inline(never)] pub fn chorus_sample(f:&mut chorus::Chorus, x:[f64;2])->[f64;2] {f.process_sample(x)}
#[unsafe(no_mangle)] #[inline(never)] pub fn flanger_sample(f:&mut flanger::Flanger, x:[f64;2])->[f64;2] {f.process_sample(x)}
#[unsafe(no_mangle)] #[inline(never)] pub fn phaser_sample(f:&mut phaser::Phaser, x:[f64;2])->[f64;2] {f.process_sample(x)}
