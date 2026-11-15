#![allow(dead_code)]
#[path="variants/phaser_base.rs"] mod phaser_base;
#[path="variants/phaser_first.rs"] mod phaser_first;
#[path="variants/phaser_first_inline_set.rs"] mod phaser_inline;
#[path="variants/flanger_base.rs"] mod flanger_base;
#[path="variants/flanger_first.rs"] mod flanger_first;
#[unsafe(no_mangle)] pub fn phaser_base_sample(p:&mut phaser_base::Phaser,x:[f64;2])->[f64;2]{p.process_sample(x)}
#[unsafe(no_mangle)] pub fn phaser_first_sample(p:&mut phaser_first::Phaser,x:[f64;2])->[f64;2]{p.process_sample(x)}
#[unsafe(no_mangle)] pub fn phaser_inline_sample(p:&mut phaser_inline::Phaser,x:[f64;2])->[f64;2]{p.process_sample(x)}
#[unsafe(no_mangle)] pub fn phaser_base_set(p:&mut phaser_base::Phaser,x:phaser_base::PhaserParameters){p.set_parameters(x)}
#[unsafe(no_mangle)] pub fn phaser_first_set(p:&mut phaser_first::Phaser,x:phaser_first::PhaserParameters){p.set_parameters(x)}
#[unsafe(no_mangle)] pub fn phaser_inline_set(p:&mut phaser_inline::Phaser,x:phaser_inline::PhaserParameters){p.set_parameters(x)}
#[unsafe(no_mangle)] pub fn flanger_base_set(p:&mut flanger_base::Flanger,x:flanger_base::FlangerParameters){p.set_parameters(x)}
#[unsafe(no_mangle)] pub fn flanger_first_set(p:&mut flanger_first::Flanger,x:flanger_first::FlangerParameters){p.set_parameters(x)}
fn main(){}
