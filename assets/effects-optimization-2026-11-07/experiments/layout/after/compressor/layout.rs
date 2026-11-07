// Copyright (C) 2026 Yusuke Oda
// SPDX-License-Identifier: AGPL-3.0-only
//! 通常の演奏・音色・オートメーションを固定した性能回帰スイート。
#![allow(dead_code)] // ABI・保存処理など、計測対象以外の既存定義も読み込む。
#[path = "@EXPERIMENT_ROOT@/round1/source/compressor/src/abi.rs"]
mod abi;
#[path = "@EXPERIMENT_ROOT@/round1/source/compressor/src/compressor.rs"]
mod compressor;
#[path = "@EXPERIMENT_ROOT@/round1/source/compressor/src/distortion.rs"]
mod distortion;
#[path = "@EXPERIMENT_ROOT@/round1/source/compressor/src/envelope.rs"]
mod envelope;
#[path = "@EXPERIMENT_ROOT@/round1/source/compressor/src/filter.rs"]
mod filter;
#[path = "@EXPERIMENT_ROOT@/round1/source/compressor/src/float_mode.rs"]
mod float_mode;
#[path = "@EXPERIMENT_ROOT@/round1/source/compressor/src/oscillator.rs"]
mod oscillator;
#[path = "@EXPERIMENT_ROOT@/round1/source/compressor/src/parameters.rs"]
mod parameters;
#[path = "@EXPERIMENT_ROOT@/round1/source/compressor/src/random.rs"]
mod random;
#[path = "@EXPERIMENT_ROOT@/experiments/layout/after/compressor/synth.rs"]
mod synth;
#[path = "@EXPERIMENT_ROOT@/round1/source/compressor/src/voice.rs"]
mod voice;
#[path = "@EXPERIMENT_ROOT@/round1/source/compressor/src/volume.rs"]
mod volume;

fn main(){synth::layout_dump();}
