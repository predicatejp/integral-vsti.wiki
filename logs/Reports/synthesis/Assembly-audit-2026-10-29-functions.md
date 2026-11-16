# 関数別の静的命令一覧

> 過去の調査・実験ログです。本文の版・条件・結果は記録当時のものです。[分類索引](Logs-Synthesis) · [技術資料](Technical-Guide)

通常の`cargo build --release --lib --target x86_64-unknown-linux-gnu`で作成した基準版を`objdump -d -C --no-show-raw-insn`で調査。`sample_vsti::`を名前に含む115シンボル（クロージャー・ジェネリック特殊化・drop glueを含む）。インライン化された関数は呼び出し元へ統合されている。

数値は全経路を含む静的な命令箇所数。実行回数・CPUサイクル数・分岐ミス数ではない。スタック参照は`%rsp`を含む命令数であり、spillだけを表すものではない。paddingのnop/int3は除外。

| 関数 | アドレス | 命令 | call | 条件分岐 | FP除算 | 整数除算 | スタック参照 |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: |
| `core::array::try_from_fn::<core::ops::try_trait::NeverShortCircuit<sample_vsti::parameters::ParameterPoints>, 20, <core::ops::try_trait::NeverShortCircuit<sample_vsti::parameters::ParameterPoints>>::wrap_mut_1<usize, sample_vsti::plugin::process::{closure#1}>::{closure#0}>` | `00000000001a9e10` | 1237 | 101 | 100 | 0 | 0 | 641 |
| `sample_vsti::plugin::initialize` | `00000000001ab600` | 14 | 0 | 2 | 0 | 0 | 0 |
| `sample_vsti::plugin::set_active` | `00000000001ab630` | 19 | 1 | 2 | 0 | 0 | 1 |
| `sample_vsti::plugin::create_view` | `00000000001ab680` | 34 | 1 | 4 | 0 | 0 | 2 |
| `sample_vsti::plugin::empty_state` | `00000000001ab6f0` | 5 | 0 | 0 | 0 | 0 | 0 |
| `sample_vsti::plugin::set_io_mode` | `00000000001ab700` | 5 | 0 | 0 | 0 | 0 | 0 |
| `sample_vsti::plugin::activate_bus` | `00000000001ab710` | 21 | 0 | 5 | 0 | 0 | 0 |
| `sample_vsti::plugin::routing_info` | `00000000001ab748` | 2 | 0 | 0 | 0 | 0 | 0 |
| `sample_vsti::plugin::controller_id` | `00000000001ab750` | 8 | 0 | 1 | 0 | 0 | 0 |
| `sample_vsti::plugin::set_parameter` | `00000000001ab770` | 72 | 4 | 7 | 1 | 0 | 4 |
| `sample_vsti::plugin::edit_parameter` | `00000000001ab8a0` | 135 | 11 | 12 | 1 | 0 | 6 |
| `sample_vsti::plugin::parameter_info` | `00000000001abad0` | 375 | 3 | 30 | 0 | 0 | 75 |
| `sample_vsti::plugin::set_processing` | `00000000001ac1d0` | 18 | 1 | 2 | 0 | 0 | 1 |
| `sample_vsti::plugin::parameter_count` | `00000000001ac210` | 2 | 0 | 0 | 0 | 0 | 0 |
| `sample_vsti::plugin::parameter_value` | `00000000001ac220` | 141 | 11 | 18 | 0 | 0 | 35 |
| `sample_vsti::plugin::apply_parameters` | `00000000001ac460` | 982 | 30 | 140 | 24 | 0 | 111 |
| `sample_vsti::plugin::generate_samples` | `00000000001ad960` | 397 | 12 | 93 | 0 | 0 | 48 |
| `sample_vsti::plugin::get_tail_samples` | `00000000001ae1a0` | 2 | 0 | 0 | 0 | 0 | 0 |
| `sample_vsti::plugin::parameter_string` | `00000000001ae1b0` | 246 | 14 | 16 | 0 | 0 | 38 |
| `sample_vsti::plugin::setup_processing` | `00000000001ae630` | 57 | 0 | 7 | 0 | 0 | 0 |
| `sample_vsti::plugin::get_bus_arrangement` | `00000000001ae730` | 11 | 0 | 1 | 0 | 0 | 0 |
| `sample_vsti::plugin::get_processor_state` | `00000000001ae760` | 72 | 1 | 0 | 0 | 0 | 37 |
| `sample_vsti::plugin::normalized_to_plain` | `00000000001ae8e0` | 18 | 1 | 3 | 0 | 0 | 3 |
| `sample_vsti::plugin::plain_to_normalized` | `00000000001ae930` | 22 | 2 | 2 | 0 | 0 | 6 |
| `sample_vsti::plugin::set_processor_state` | `00000000001ae980` | 137 | 8 | 15 | 2 | 0 | 12 |
| `sample_vsti::plugin::parameter_normalized` | `00000000001aec00` | 19 | 2 | 2 | 0 | 0 | 0 |
| `sample_vsti::plugin::set_bus_arrangements` | `00000000001aec50` | 12 | 0 | 2 | 0 | 0 | 0 |
| `sample_vsti::plugin::set_component_handler` | `00000000001aec80` | 30 | 3 | 4 | 0 | 0 | 1 |
| `sample_vsti::plugin::can_process_sample_size` | `00000000001aecf0` | 4 | 0 | 0 | 0 | 0 | 0 |
| `sample_vsti::plugin::set_controller_component_state` | `00000000001aed00` | 81 | 5 | 8 | 1 | 0 | 9 |
| `sample_vsti::plugin::zero` | `00000000001aee64` | 2 | 0 | 0 | 0 | 0 | 0 |
| `sample_vsti::plugin::query` | `00000000001aee70` | 31 | 2 | 4 | 0 | 0 | 2 |
| `sample_vsti::plugin::create` | `00000000001aeee0` | 266 | 9 | 21 | 0 | 0 | 20 |
| `sample_vsti::plugin::add_ref` | `00000000001af450` | 9 | 1 | 1 | 0 | 0 | 0 |
| `sample_vsti::plugin::process` | `00000000001af480` | 344 | 16 | 39 | 2 | 0 | 90 |
| `sample_vsti::plugin::release` | `00000000001afa80` | 27 | 3 | 3 | 0 | 0 | 1 |
| `sample_vsti::plugin::bus_info` | `00000000001afae0` | 118 | 1 | 13 | 0 | 0 | 20 |
| `sample_vsti::plugin::bus_count` | `00000000001afcd0` | 15 | 0 | 2 | 0 | 0 | 0 |
| `sample_vsti::plugin::interface` | `00000000001afd00` | 165 | 0 | 10 | 0 | 0 | 0 |
| `sample_vsti::plugin::terminate` | `00000000001affa0` | 33 | 3 | 3 | 0 | 0 | 1 |
| `<egui::context::Context>::run_ui::<<sample_vsti::editor::Editor as baseview::handler::WindowHandler>::draw::{closure#0}>::{closure#0}` | `00000000001b04a0` | 4 | 0 | 0 | 0 | 0 | 0 |
| `<<egui::context::Context>::run_ui<<sample_vsti::editor::Editor as baseview::handler::WindowHandler>::draw::{closure#0}>::{closure#0} as core::ops::function::FnOnce<(&egui::context::Context,)>>::call_once::{shim:vtable#0}` | `00000000001b04b0` | 4 | 0 | 0 | 0 | 0 | 0 |
| `<sample_vsti::editor::Editor>::numeric_input` | `00000000001b04c0` | 258 | 29 | 23 | 0 | 0 | 82 |
| `<sample_vsti::editor::Editor>::new` | `00000000001b0a50` | 746 | 88 | 75 | 0 | 0 | 281 |
| `<sample_vsti::editor::Editor as baseview::handler::WindowHandler>::draw` | `00000000001b1cc0` | 373 | 36 | 27 | 1 | 0 | 111 |
| `<sample_vsti::editor::Editor as baseview::handler::WindowHandler>::on_event` | `00000000001b2470` | 377 | 14 | 43 | 0 | 0 | 46 |
| `<sample_vsti::editor::Editor as baseview::handler::WindowHandler>::on_timer` | `00000000001b2ad0` | 97 | 0 | 1 | 0 | 0 | 4 |
| `<sample_vsti::parameters::SharedParameters>::set` | `00000000001b32b0` | 62 | 4 | 6 | 1 | 0 | 1 |
| `<sample_vsti::parameters::SharedParameters>::snapshot` | `00000000001b33c0` | 68 | 0 | 0 | 0 | 0 | 14 |
| `<sample_vsti::parameters::ParameterPoints>::new` | `00000000001b34e0` | 101 | 8 | 9 | 0 | 0 | 29 |
| `<sample_vsti::parameters::ParameterPoints>::advance` | `00000000001b3660` | 166 | 6 | 23 | 1 | 0 | 28 |
| `<sample_vsti::envelope::Envelope>::update_sample` | `00000000001b3930` | 124 | 1 | 4 | 4 | 0 | 10 |
| `<sample_vsti::envelope::Envelope>::generate_sample` | `00000000001b3b50` | 281 | 1 | 24 | 4 | 0 | 18 |
| `sample_vsti::parameters::read_state` | `00000000001b4030` | 221 | 6 | 22 | 1 | 0 | 59 |
| `sample_vsti::parameters::valid_plain` | `00000000001b44c0` | 108 | 1 | 17 | 0 | 0 | 2 |
| `sample_vsti::parameters::write_state` | `00000000001b4670` | 167 | 20 | 10 | 1 | 0 | 27 |
| `sample_vsti::parameters::to_normalized` | `00000000001b49a0` | 85 | 6 | 4 | 10 | 0 | 0 |
| `sample_vsti::parameters::index` | `00000000001b4b20` | 97 | 0 | 27 | 0 | 0 | 0 |
| `sample_vsti::parameters::to_plain` | `00000000001b4cc0` | 109 | 5 | 6 | 1 | 0 | 0 |
| `<core::iter::adapters::map::Map<core::iter::adapters::map::Map<core::str::iter::Split<char>, <glow::native::Context>::from_loader_function_cstr<<sample_vsti::editor::Editor>::new::{closure#1}>::{closure#1}>, <hashbrown::set::HashSet<alloc::string::String, std::hash::random::RandomState> as core::iter::traits::collect::Extend<alloc::string::String>>::extend<core::iter::adapters::map::Map<core::str::iter::Split<char>, <glow::native::Context>::from_loader_function_cstr<<sample_vsti::editor::Editor>::new::{closure#1}>::{closure#1}>>::{closure#0}> as core::iter::traits::iterator::Iterator>::fold::<(), core::iter::traits::iterator::Iterator::for_each::call<(alloc::string::String, ()), <hashbrown::map::HashMap<alloc::string::String, (), std::hash::random::RandomState> as core::iter::traits::collect::Extend<(alloc::string::String, ())>>::extend<core::iter::adapters::map::Map<core::iter::adapters::map::Map<core::str::iter::Split<char>, <glow::native::Context>::from_loader_function_cstr<<sample_vsti::editor::Editor>::new::{closure#1}>::{closure#1}>, <hashbrown::set::HashSet<alloc::string::String, std::hash::random::RandomState> as core::iter::traits::collect::Extend<alloc::string::String>>::extend<core::iter::adapters::map::Map<core::str::iter::Split<char>, <glow::native::Context>::from_loader_function_cstr<<sample_vsti::editor::Editor>::new::{closure#1}>::{closure#1}>>::{closure#0}>>::{closure#0}>::{closure#0}>` | `00000000001b56c0` | 202 | 12 | 30 | 0 | 0 | 51 |
| `<egui::containers::combo_box::ComboBox>::show_index::<&str, <sample_vsti::editor::Editor as baseview::handler::WindowHandler>::draw::{closure#0}::{closure#0}::{closure#0}::{closure#0}>` | `00000000001b7040` | 98 | 8 | 5 | 0 | 0 | 24 |
| `<egui::containers::combo_box::ComboBox>::show_index::<&str, <sample_vsti::editor::Editor as baseview::handler::WindowHandler>::draw::{closure#0}::{closure#0}::{closure#0}::{closure#1}>` | `00000000001b71f0` | 98 | 8 | 5 | 0 | 0 | 27 |
| `<glow::native::Context>::from_loader_function_cstr::<<sample_vsti::editor::Editor>::new::{closure#1}>::{closure#0}` | `00000000001b9a90` | 15 | 1 | 0 | 0 | 0 | 1 |
| `<<egui::containers::combo_box::ComboBox>::show_index<&str, <sample_vsti::editor::Editor as baseview::handler::WindowHandler>::draw::{closure#0}::{closure#0}::{closure#0}::{closure#0}>::{closure#0} as core::ops::function::FnOnce<(&mut egui::ui::Ui,)>>::call_once::{shim:vtable#0}` | `00000000001b9ac0` | 240 | 26 | 34 | 0 | 0 | 39 |
| `<<egui::containers::combo_box::ComboBox>::show_index<&str, <sample_vsti::editor::Editor as baseview::handler::WindowHandler>::draw::{closure#0}::{closure#0}::{closure#0}::{closure#1}>::{closure#0} as core::ops::function::FnOnce<(&mut egui::ui::Ui,)>>::call_once::{shim:vtable#0}` | `00000000001b9e80` | 100 | 8 | 11 | 0 | 0 | 17 |
| `<<glow::native::Context>::from_loader_function_cstr<<sample_vsti::editor::Editor>::new::{closure#1}>::{closure#0} as core::ops::function::FnOnce<(*const i8,)>>::call_once::{shim:vtable#0}` | `00000000001ba010` | 14 | 1 | 0 | 0 | 0 | 1 |
| `sample_vsti::class_info` | `00000000001ba3b0` | 48 | 1 | 1 | 0 | 0 | 18 |
| `sample_vsti::class_info2` | `00000000001ba490` | 82 | 1 | 1 | 0 | 0 | 18 |
| `sample_vsti::factory_info` | `00000000001ba670` | 23 | 1 | 1 | 0 | 0 | 1 |
| `sample_vsti::count_classes` | `00000000001ba6c8` | 2 | 0 | 0 | 0 | 0 | 0 |
| `sample_vsti::factory_query` | `00000000001ba6d0` | 114 | 1 | 50 | 0 | 0 | 0 |
| `sample_vsti::create_instance` | `00000000001ba8b0` | 18 | 0 | 4 | 0 | 0 | 0 |
| `sample_vsti::factory_add_ref` | `00000000001ba900` | 8 | 1 | 1 | 0 | 0 | 0 |
| `sample_vsti::factory_release` | `00000000001ba920` | 14 | 1 | 1 | 0 | 0 | 0 |
| `<sample_vsti::voice::Voice>::generate_sample` | `00000000001ba950` | 357 | 5 | 41 | 9 | 0 | 33 |
| `<sample_vsti::voice::Voice>::note_on` | `00000000001bb070` | 109 | 1 | 9 | 2 | 0 | 3 |
| `sample_vsti::abi::ascii::<32>` | `00000000001bbbb0` | 359 | 0 | 31 | 0 | 0 | 145 |
| `<sample_vsti::gui::EditorView>::close` | `00000000001bd950` | 90 | 9 | 14 | 0 | 0 | 8 |
| `sample_vsti::gui::cannot_resize` | `00000000001bdac0` | 2 | 0 | 0 | 0 | 0 | 0 |
| `sample_vsti::gui::key` | `00000000001bdac8` | 2 | 0 | 0 | 0 | 0 | 0 |
| `sample_vsti::gui::tick` | `00000000001bdad0` | 86 | 8 | 14 | 0 | 0 | 12 |
| `sample_vsti::gui::focus` | `00000000001bdc58` | 2 | 0 | 0 | 0 | 0 | 0 |
| `sample_vsti::gui::query` | `00000000001bdc60` | 121 | 1 | 51 | 0 | 0 | 0 |
| `sample_vsti::gui::wheel` | `00000000001bde48` | 2 | 0 | 0 | 0 | 0 | 0 |
| `sample_vsti::gui::create` | `00000000001bde50` | 83 | 9 | 4 | 0 | 0 | 11 |
| `sample_vsti::gui::add_ref` | `00000000001bdfb0` | 9 | 1 | 1 | 0 | 0 | 0 |
| `sample_vsti::gui::on_size` | `00000000001bdfd0` | 22 | 0 | 3 | 0 | 0 | 0 |
| `sample_vsti::gui::release` | `00000000001be010` | 22 | 2 | 2 | 0 | 0 | 1 |
| `sample_vsti::gui::removed` | `00000000001be060` | 23 | 2 | 2 | 0 | 0 | 5 |
| `sample_vsti::gui::attached` | `00000000001be0b0` | 266 | 36 | 29 | 0 | 0 | 59 |
| `sample_vsti::gui::get_size` | `00000000001be5b0` | 8 | 0 | 1 | 0 | 0 | 0 |
| `sample_vsti::gui::platform` | `00000000001be5d0` | 22 | 1 | 2 | 0 | 0 | 1 |
| `sample_vsti::gui::set_frame` | `00000000001be620` | 57 | 5 | 9 | 0 | 0 | 4 |
| `<egui::context::Context>::write::<(), <egui::context::Context>::options_mut<(), <egui::context::Context>::style_mut_of<<sample_vsti::editor::Editor>::new::{closure#3}>::{closure#0}>::{closure#0}>` | `00000000001c3240` | 237 | 11 | 35 | 0 | 0 | 2 |
| `<egui::context::Context>::root_ui::<(), <egui::context::Context>::run_ui<<sample_vsti::editor::Editor as baseview::handler::WindowHandler>::draw::{closure#0}>::{closure#0}::{closure#0}>` | `00000000001c3730` | 184 | 27 | 22 | 0 | 0 | 20 |
| `<<sample_vsti::editor::Editor as baseview::handler::WindowHandler>::draw::{closure#0}::{closure#0}::{closure#0}::{closure#2} as core::ops::function::FnOnce<(&mut egui::ui::Ui,)>>::call_once::{shim:vtable#0}` | `00000000001c4020` | 71 | 7 | 4 | 0 | 0 | 11 |
| `<<sample_vsti::editor::Editor as baseview::handler::WindowHandler>::draw::{closure#0}::{closure#0}::{closure#0} as core::ops::function::FnOnce<(&mut egui::ui::Ui,)>>::call_once::{shim:vtable#0}` | `00000000001c4130` | 611 | 61 | 39 | 5 | 0 | 193 |
| `<<sample_vsti::editor::Editor as baseview::handler::WindowHandler>::draw::{closure#0}::{closure#0} as core::ops::function::FnOnce<(&mut egui::ui::Ui,)>>::call_once::{shim:vtable#0}` | `00000000001c4ee0` | 66 | 12 | 3 | 0 | 0 | 20 |
| `<baseview::window::Window>::create_with_host::<sample_vsti::editor::Editor, sample_vsti::gui::attached::{closure#0}, core::option::Option<baseview::host::Host>>` | `00000000001c5170` | 91 | 5 | 3 | 0 | 0 | 34 |
| `core::ptr::drop_glue::<<baseview::handler::WindowHandlerBuilder>::new<sample_vsti::editor::Editor, sample_vsti::gui::attached::{closure#0}>::{closure#0}>` | `00000000001c5320` | 11 | 1 | 1 | 0 | 0 | 0 |
| `core::ptr::drop_glue::<sample_vsti::editor::Editor>` | `00000000001c53a0` | 276 | 41 | 43 | 0 | 0 | 7 |
| `<<baseview::handler::WindowHandlerBuilder>::new<sample_vsti::editor::Editor, sample_vsti::gui::attached::{closure#0}>::{closure#0} as core::ops::function::FnOnce<(baseview::context::WindowContext,)>>::call_once::{shim:vtable#0}` | `00000000001c5d90` | 57 | 6 | 2 | 0 | 0 | 9 |
| `<sample_vsti::editor::Editor as baseview::handler::WindowHandler>::resized` | `00000000001c61c8` | 2 | 0 | 0 | 0 | 0 | 0 |
| `<sample_vsti::editor::Editor as baseview::handler::WindowHandler>::poll` | `00000000001c61cb` | 1 | 0 | 0 | 0 | 0 | 0 |
| `<sample_vsti::editor::Editor as baseview::handler::WindowHandler>::damage` | `00000000001c61cc` | 1 | 0 | 0 | 0 | 0 | 0 |
| `<alloc::rc::Rc<sample_vsti::gui::EditorView>>::drop_slow` | `00000000001c6c70` | 55 | 9 | 7 | 0 | 0 | 2 |
| `<baseview::settings::ParentWindowHandle>::from_window::<sample_vsti::gui::Parent>` | `00000000001c75f0` | 45 | 1 | 5 | 0 | 0 | 9 |
| `<sample_vsti::oscillator::Oscillator>::generate_sample` | `00000000001c76e0` | 713 | 5 | 48 | 5 | 0 | 33 |
| `<sample_vsti::synth::Synthesizer>::set_parameters` | `00000000001c9400` | 1636 | 21 | 155 | 10 | 2 | 114 |
| `<sample_vsti::synth::Synthesizer>::new` | `00000000001cbfe0` | 5398 | 65 | 32 | 0 | 0 | 3228 |
| `<sample_vsti::synth::Synthesizer>::stop` | `00000000001d5c10` | 162 | 0 | 0 | 0 | 0 | 0 |
| `<sample_vsti::synth::Synthesizer>::note_on` | `00000000001d60e0` | 34 | 3 | 4 | 0 | 2 | 0 |
| `<sample_vsti::synth::Synthesizer>::note_off` | `00000000001d6160` | 80 | 1 | 21 | 0 | 0 | 0 |
| `<alloc::sync::Arc<sample_vsti::parameters::SharedParameters>>::drop_slow` | `00000000001d7140` | 9 | 0 | 2 | 0 | 0 | 0 |
| `<glow::native::Context>::from_loader_function_cstr::<<sample_vsti::editor::Editor>::new::{closure#1}>` | `00000000001d7330` | 216 | 26 | 18 | 0 | 0 | 72 |
