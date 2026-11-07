#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
"""既存19演奏ケースをOff/Onで維持し、通常操作のeffect automationを追加する。"""
from pathlib import Path
import argparse
import hashlib
import importlib.util
import json
import re
import subprocess

BUILD_SPEC = importlib.util.spec_from_file_location(
    "effect_trial_build", Path(__file__).with_name("build.py")
)
BUILD = importlib.util.module_from_spec(BUILD_SPEC)
BUILD_SPEC.loader.exec_module(BUILD)
SETTINGS = BUILD.SETTINGS

# 名称、公開パラメーター位置、実単位の下端と上端。周期は4秒。
AUTOMATIONS = {
    "delay": [("feedback", 37, 20, 50), ("mix", 38, 10, 40), ("time", 35, 150, 400)],
    "reverb": [("decay", 35, 1.2, 3), ("damping", 36, 3000, 10000), ("mix", 38, 10, 40)],
    "chorus": [("depth", 36, 0.5, 3), ("rate", 37, 0.2, 1.5), ("mix", 38, 20, 70)],
    "flanger": [("feedback", 38, 20, 70), ("rate", 37, 0.1, 1), ("mix", 39, 20, 70)],
    "phaser": [("center", 35, 300, 1800), ("depth", 36, 600, 1800),
               ("feedback", 38, 20, 70), ("mix", 39, 20, 70), ("rate", 37, 0.1, 1)],
    "eq": [("mid-frequency", 37, 600, 2400), ("mid-gain", 38, -6, 6), ("low-gain", 36, -3, 6), ("mid-q", 39, 0.7, 2.5)],
    "compressor": [("threshold", 35, -24, -12), ("makeup", 40, 0, 6), ("mix", 41, 40, 100)],
    "limiter": [("ceiling", 35, -6, -1), ("input-gain", 37, 0, 12)],
}
FLAGS = ["--edition=2024", "-D", "warnings", "-C", "opt-level=3",
         "-C", "panic=abort", "-C", "codegen-units=16"]


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def number(value):
    return repr(float(value))


def added_cases(effect):
    settings = ", ".join(f"({index}, {number(value)})" for index, value in SETTINGS[effect])
    automation = ",\n        ".join(
        f'("fx/auto-{name}", {index}, {number(low)}, {number(high)})'
        for name, index, low, high in AUTOMATIONS[effect]
    )
    return '''
const EFFECT_SETTINGS: &[(usize, f64)] = &[SETTINGS_PLACEHOLDER];
fn cases() -> Vec<Case> {
    let original = original_cases();
    assert_eq!(original.len(), 19, "registered standard case count");
    let mut result = Vec::new();
    for enabled in [false, true] {
        let prefix = if enabled { "on" } else { "off" };
        for case in &original {
            // この確保は起動時だけ。元の演奏・個別設定・automationをそのまま使う。
            let mut extra = case.extra.to_vec();
            extra.extend_from_slice(if enabled { EFFECT_SETTINGS } else { &[(34, 0.0)] });
            result.push(Case {
                name: Box::leak(format!("{prefix}/{}", case.name).into_boxed_str()),
                phrase: case.phrase,
                settings: case.settings,
                extra: Box::leak(extra.into_boxed_slice()),
                automation: case.automation,
            });
        }
    }
    for (name, index, low, high) in [
        AUTOMATION_PLACEHOLDER
    ] {
        result.push(Case {
            name,
            phrase: Phrase::Chord,
            settings: CHORD,
            extra: EFFECT_SETTINGS,
            automation: Some(Automation { index, low, high, period_seconds: 4.0 }),
        });
    }
    result
}
'''.replace("SETTINGS_PLACEHOLDER", settings).replace("AUTOMATION_PLACEHOLDER", automation)


def generate(repo, out, effect):
    original = repo / "benchmarks/standard.rs"
    source = original.read_text()
    signature = "fn cases() -> Vec<Case> {"
    assert source.count(signature) == 1
    source = source.replace(signature, "fn original_cases() -> Vec<Case> {", 1)
    marker = "\nstruct Event {"
    assert source.count(marker) == 1
    source = source.replace(marker, added_cases(effect) + marker, 1)
    source = re.sub(
        r'#\[path = "\.\./src/([^"]+)"\]',
        lambda match: '#[path = ' + json.dumps(
            (repo / "src" / match.group(1)).as_posix(), ensure_ascii=False
        ) + ']', source,
    )
    # warm-upと測定区間のstereo f64を保存する。確保・I/Oは計時終了後のみ。
    marker = "    let (hash, peak, rms) = fingerprint(&output);"
    assert source.count(marker) == 1
    source = source.replace(marker, '''    if let Ok(path) = std::env::var("RAW_OUTPUT") {
        let mut bytes = Vec::with_capacity((warm.len() + output.len()) * 16);
        for frame in warm.iter().chain(&output) {
            for sample in frame { bytes.extend(sample.to_le_bytes()); }
        }
        std::fs::write(path, bytes).unwrap();
    }
''' + marker, 1)
    out.mkdir(parents=True, exist_ok=True)
    rust = out / f"standard-{effect}.rs"
    binary = out / f"standard-{effect}"
    rust.write_text(source)
    subprocess.run(["rustc", *FLAGS, str(rust), "-o", str(binary)], check=True)
    names = subprocess.check_output([str(binary), "--list"], text=True).splitlines()
    assert len(names) == 38 + len(AUTOMATIONS[effect])
    assert len(set(names)) == len(names)
    assert [name[4:] for name in names if name.startswith("off/")] == [
        name[3:] for name in names if name.startswith("on/")
    ]
    record = {
        "effect": effect,
        "commit": subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=repo, text=True).strip(),
        "original_standard_sha256": digest(original),
        "generator_sha256": digest(Path(__file__)),
        "settings_source_sha256": digest(Path(__file__).with_name("build.py")),
        "generated_source_sha256": digest(rust),
        "binary_sha256": digest(binary),
        "flags": FLAGS,
        "fixed_settings": SETTINGS[effect],
        "effect_automation": AUTOMATIONS[effect],
        "automation_period_seconds": 4,
        "cases": names,
        "raw_output": "warm-up + measured audio; interleaved stereo f64 little-endian",
    }
    manifest = out / f"standard-{effect}.json"
    manifest.write_text(json.dumps(record, indent=2) + "\n")
    print(json.dumps({"source": str(rust), "binary": str(binary),
                      "manifest": str(manifest), "cases": len(names)}))


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--repo", type=Path, required=True)
    parser.add_argument("--out", type=Path, required=True)
    parser.add_argument("--effect", choices=SETTINGS, required=True)
    args = parser.parse_args()
    generate(args.repo.resolve(), args.out.resolve(), args.effect)
