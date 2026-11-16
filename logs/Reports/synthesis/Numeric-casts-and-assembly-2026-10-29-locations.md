# 数値変換の出現箇所

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Synthesis) · [技術資料](Technical-Guide)

基準main `d692b8835259369da9c017e27f9e68a002d8b86d`。テストと生成テーブルを除き、数値型のas/From、ビット再解釈のto_bits/from_bitsを含む78行を抽出。1行に複数変換があるため、78はキャスト式の個数ではない。定数、ポインターアドレス、ビット再解釈も区別して本文で評価した。

| ファイル・行 | コード |
| --- | --- |
| [src/abi.rs:27](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/abi.rs#L27) | `pub const INVALID_ARGUMENT: TResult = 0x80070057u32 as TResult;` |
| [src/abi.rs:28](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/abi.rs#L28) | `pub const NOT_IMPLEMENTED: TResult = 0x80004001u32 as TResult;` |
| [src/abi.rs:29](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/abi.rs#L29) | `pub const NOT_INITIALIZED: TResult = 0x8000ffffu32 as TResult;` |
| [src/abi.rs:30](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/abi.rs#L30) | `pub const NO_INTERFACE: TResult = 0x80004002u32 as TResult;` |
| [src/editor.rs:204](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/editor.rs#L204) | `egui::vec2(size.width as f32, size.height as f32),` |
| [src/editor.rs:224](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/editor.rs#L224) | `let mut index = parameters::to_plain(0, selected[0]) as usize;` |
| [src/editor.rs:232](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/editor.rs#L232) | `let _ = self.edits.try_send((0, index as f64 / 3.0));` |
| [src/editor.rs:245](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/editor.rs#L245) | `let mut index = parameters::to_plain(i, selected[i]) as usize;` |
| [src/editor.rs:257](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/editor.rs#L257) | `parameters::to_normalized(i, index as f64),` |
| [src/editor.rs:285](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/editor.rs#L285) | `f64::from(max)` |
| [src/editor.rs:287](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/editor.rs#L287) | `let mut tick = (selected[i] * scale).round() as u32;` |
| [src/editor.rs:365](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/editor.rs#L365) | `let pos = egui::pos2(position.x as f32, position.y as f32);` |
| [src/envelope.rs:203](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/envelope.rs#L203) | `(self.state.elapsed_samples - off) as f64` |
| [src/envelope.rs:209](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/envelope.rs#L209) | `self.state.elapsed_samples as f64 / sample_rate * 1000.0,` |
| [src/envelope.rs:212](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/envelope.rs#L212) | `.map(&#124;off&#124; off as f64 / sample_rate * 1000.0),` |
| [src/filter.rs:205](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/filter.rs#L205) | `let kind = filter_type as usize - 1;` |
| [src/filter.rs:209](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/filter.rs#L209) | `let keep_second = 0_u64.wrapping_sub((count - 1) as u64);` |
| [src/filter.rs:211](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/filter.rs#L211) | `*value = f64::from_bits(value.to_bits() & keep_second);` |
| [src/gui.rs:111](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/gui.rs#L111) | `.remove(&(std::ptr::from_ref(self) as usize))` |
| [src/gui.rs:276](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/gui.rs#L276) | `std::num::NonZeroIsize::new(parent as isize).expect("nonnull parent"),` |
| [src/gui.rs:281](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/gui.rs#L281) | `if parent as usize > u32::MAX as usize {` |
| [src/gui.rs:286](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/gui.rs#L286) | `std::num::NonZeroU32::new(parent as usize as u32).expect("nonnull parent"),` |
| [src/gui.rs:299](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/gui.rs#L299) | `let key = Rc::as_ptr(&state) as usize;` |
| [src/gui.rs:306](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/gui.rs#L306) | `WIDTH as u32,` |
| [src/gui.rs:307](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/gui.rs#L307) | `HEIGHT as u32,` |
| [src/lib.rs:96](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/lib.rs#L96) | `if previous >= i32::MAX as u32 {` |
| [src/oscillator.rs:14](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/oscillator.rs#L14) | `let index = (position as usize).min(table.len() - 2);` |
| [src/oscillator.rs:15](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/oscillator.rs#L15) | `table[index] + (table[index + 1] - table[index]) * (position - index as f64)` |
| [src/oscillator.rs:26](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/oscillator.rs#L26) | `let quadrant = position as u32;` |
| [src/oscillator.rs:27](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/oscillator.rs#L27) | `let fraction = position - f64::from(quadrant);` |
| [src/oscillator.rs:29](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/oscillator.rs#L29) | `let folded = (f64::from(quadrant & 1) - fraction).abs();` |
| [src/oscillator.rs:31](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/oscillator.rs#L31) | `value * (1.0 - f64::from(quadrant & 2))` |
| [src/oscillator.rs:111](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/oscillator.rs#L111) | `1 + (self.unison_voices as usize - 1) * usize::from(self.detune_cents != 0.0)` |
| [src/oscillator.rs:118](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/oscillator.rs#L118) | `* (2.0 * k as f64 / f64::from(intervals.max(1)) - f64::from(intervals.min(1)));` |
| [src/oscillator.rs:230](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/oscillator.rs#L230) | `(bits >> 11) as f64 * (1.0 / (1_u64 << 53) as f64)` |
| [src/oscillator.rs:253](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/oscillator.rs#L253) | `self.state.unison_divisor = (count as f64).sqrt();` |
| [src/oscillator.rs:283](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/oscillator.rs#L283) | `*phase = next - f64::from((next >= 1.0) as u8);` |
| [src/parameters.rs:112](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/parameters.rs#L112) | `10.0_f64.powf((f64::from(tick) - 1.0) / 100.0).min(5000.0)` |
| [src/parameters.rs:116](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/parameters.rs#L116) | `6 &#124; 8 => f64::from(tick) + 1.0,` |
| [src/parameters.rs:117](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/parameters.rs#L117) | `7 &#124; 9 => f64::from(tick),` |
| [src/parameters.rs:118](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/parameters.rs#L118) | `10 => f64::from(tick) * 10.0 - 2400.0,` |
| [src/parameters.rs:119](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/parameters.rs#L119) | `11 => 0.5 + f64::from(tick) / 100.0,` |
| [src/parameters.rs:120](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/parameters.rs#L120) | `13 => f64::from(tick) / 10.0 - 48.0,` |
| [src/parameters.rs:121](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/parameters.rs#L121) | `19 => f64::from(tick) * 10.0 - 4800.0,` |
| [src/parameters.rs:122](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/parameters.rs#L122) | `_ => f64::from(tick) / 100.0,` |
| [src/parameters.rs:128](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/parameters.rs#L128) | `return from_normalized(normalized).map_or(0.0, &#124;w&#124; f64::from(waveform_index(w)));` |
| [src/parameters.rs:254](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/parameters.rs#L254) | `values: std::array::from_fn(&#124;i&#124; AtomicU64::new(initial[i].to_bits())),` |
| [src/parameters.rs:258](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/parameters.rs#L258) | `f64::from_bits(self.values[index].load(Ordering::Relaxed))` |
| [src/parameters.rs:261](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/parameters.rs#L261) | `self.values[index].store(canonical(index, value).to_bits(), Ordering::Relaxed);` |
| [src/parameters.rs:283](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/parameters.rs#L283) | `f64::from(waveform_index(waveform)) / 3.0` |
| [src/parameters.rs:290](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/parameters.rs#L290) | `.then(&#124;&#124; WAVEFORMS[((value * 4.0) as usize).min(3)])` |
| [src/parameters.rs:372](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/parameters.rs#L372) | `let fraction = f64::from(offset - self.previous.0) / f64::from(at - self.previous.0);` |
| [src/parameters.rs:430](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/parameters.rs#L430) | `remaining as i32,` |
| [src/parameters.rs:437](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/parameters.rs#L437) | `if status != OK &#124;&#124; read <= 0 &#124;&#124; read as usize > remaining {` |
| [src/parameters.rs:440](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/parameters.rs#L440) | `position += read as usize;` |
| [src/parameters.rs:463](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/parameters.rs#L463) | `values[0] = f64::from(waveform) / 3.0;` |
| [src/parameters.rs:494](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/parameters.rs#L494) | `bytes[8..12].copy_from_slice(&(to_plain(0, values[0]) as u32).to_le_bytes());` |
| [src/parameters.rs:507](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/parameters.rs#L507) | `remaining as i32,` |
| [src/parameters.rs:511](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/parameters.rs#L511) | `if status != OK &#124;&#124; written <= 0 &#124;&#124; written as usize > remaining {` |
| [src/parameters.rs:514](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/parameters.rs#L514) | `position += written as usize;` |
| [src/plugin.rs:293](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/plugin.rs#L293) | `i32::from(has_bus(media, direction))` |
| [src/plugin.rs:414](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/plugin.rs#L414) | `IDS.len() as i32` |
| [src/plugin.rs:417](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/plugin.rs#L417) | `if !(0..IDS.len() as i32).contains(&index) &#124;&#124; out.is_null() {` |
| [src/plugin.rs:420](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/plugin.rs#L420) | `let i = index as usize;` |
| [src/plugin.rs:463](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/plugin.rs#L463) | `WAVEFORM_NAMES[parameters::to_plain(i, value) as usize].to_owned()` |
| [src/plugin.rs:465](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/plugin.rs#L465) | `FILTER_NAMES[parameters::to_plain(i, value) as usize].to_owned()` |
| [src/plugin.rs:467](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/plugin.rs#L467) | `parameters::PHASE_NAMES[parameters::to_plain(i, value) as usize].to_owned()` |
| [src/plugin.rs:515](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/plugin.rs#L515) | `.map(&#124;v&#124; v as f64)` |
| [src/plugin.rs:865](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/plugin.rs#L865) | `let sample = sample as f32;` |
| [src/plugin.rs:903](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/plugin.rs#L903) | `nonzero &#124;= write(offset as usize, synth.generate_sample());` |
| [src/plugin.rs:907](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/plugin.rs#L907) | `nonzero &#124;= write(offset as usize, synth.generate_sample());` |
| [src/synth.rs:67](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/synth.rs#L67) | `let count = parameters::to_plain(8, values[8]) as usize;` |
| [src/synth.rs:77](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/synth.rs#L77) | `let unison_voices = parameters::to_plain(6, values[6]) as u32;` |
| [src/synth.rs:79](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/synth.rs#L79) | `let phase_mode = parameters::PHASE_MODES[parameters::to_plain(12, values[12]) as usize];` |
| [src/synth.rs:92](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/synth.rs#L92) | `let filter_type = parameters::FILTER_TYPES[parameters::to_plain(9, values[9]) as usize];` |
| [src/voice.rs:74](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/voice.rs#L74) | `filter_type: parameters::FILTER_TYPES[parameters::to_plain(9, values[9]) as usize],` |
| [src/voice.rs:94](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/voice.rs#L94) | `440.0 * 2.0_f64.powf((f64::from(note.pitch) - 69.0 + f64::from(tuning) / 100.0) / 12.0);` |
| [src/voice.rs:98](https://github.com/predicatejp/integral-vsti/blob/d692b8835259369da9c017e27f9e68a002d8b86d/src/voice.rs#L98) | `amplitude: BASE_RMS_AMPLITUDE * f64::from(velocity),` |

## 実バイナリの変換命令

通常Cargo releaseバイナリの関連シンボルを逆アセンブル。静的な箇所数であり、毎サンプルの実行回数ではない。インライン化、ループ展開、呼び出し元の複製を含む。u64→f64にはcvt以外のSSE命令列も使われるため、cvt数だけで全変換コストは数えられない。

| 関数 | 変換命令と静的箇所数 |
| --- | --- |
| `sample_vsti::plugin::set_parameter` | `cvttsd2si` × 2, `cvtsi2sd` × 1 |
| `sample_vsti::plugin::edit_parameter` | `cvttsd2si` × 2, `cvtsi2sd` × 1 |
| `sample_vsti::plugin::parameter_value` | `cvtsi2sd` × 1 |
| `sample_vsti::plugin::apply_parameters` | `cvtsi2sd` × 41, `cvttsd2si` × 2 |
| `sample_vsti::plugin::generate_samples` | `cvtsd2ss` × 2 |
| `sample_vsti::plugin::parameter_string` | `cvttsd2si` × 6 |
| `sample_vsti::plugin::set_processor_state` | `cvttsd2si` × 4, `cvtsi2sd` × 2 |
| `sample_vsti::plugin::set_controller_component_state` | `cvttsd2si` × 2, `cvtsi2sd` × 1 |
| `sample_vsti::plugin::process` | `cvtsi2sd` × 3, `cvttsd2si` × 2 |
| `<sample_vsti::editor::Editor as baseview::handler::WindowHandler>::draw` | `cvtsi2sd` × 1, `cvtsi2ss` × 2 |
| `<sample_vsti::editor::Editor as baseview::handler::WindowHandler>::on_event` | `cvtpd2ps` × 1 |
| `<sample_vsti::synth::Synthesizer>::set_parameters` | `cvttsd2si` × 9 |
| `<<sample_vsti::editor::Editor as baseview::handler::WindowHandler>::draw::{closure#0}::{closure#0}::{closure#0} as core::ops::function::FnOnce<(&mut egui::ui::Ui,)>>::call_once::{shim:vtable#0}` | `cvttsd2si` × 5, `cvtsi2sd` × 8 |
| `<sample_vsti::voice::Voice>::generate_sample` | `cvtsi2sd` × 15, `cvttsd2si` × 5 |
| `<sample_vsti::voice::Voice>::note_on` | `cvtsi2sd` × 1, `cvtss2sd` × 2 |
| `<sample_vsti::parameters::SharedParameters>::set` | `cvttsd2si` × 2, `cvtsi2sd` × 1 |
| `<sample_vsti::parameters::ParameterPoints>::advance` | `cvttsd2si` × 2, `cvtsi2sd` × 1 |
| `sample_vsti::parameters::read_state` | `cvtsi2sd` × 1 |
| `sample_vsti::parameters::write_state` | `cvttsd2si` × 2 |
| `sample_vsti::parameters::to_plain` | `cvttsd2si` × 2, `cvtsi2sd` × 1 |
