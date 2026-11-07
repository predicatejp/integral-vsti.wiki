"""Compare frozen formal binaries; addresses/RIP relocations are not instructions."""
import difflib
import json
import re
import subprocess
from pathlib import Path

root = Path(__file__).resolve().parents[2]
out = Path(__file__).resolve().parent / "off-assembly"
out.mkdir(exist_ok=True)


def normalized(text):
    result = []
    for line in text.splitlines():
        if ":\t" not in line:
            continue
        line = line.split(":\t", 1)[1]
        line = re.sub(r"#.*", "", line)
        line = re.sub(r"\b[0-9a-f]+ (<.*>)", r"ADDR \1", line)
        line = re.sub(r"[-]?0x[0-9a-f]+\(%rip\)", "OFFSET(%rip)", line)
        result.append(line.strip())
    return result


summary = {}
for effect in ("chorus", "flanger", "phaser"):
    for version in ("before", "after"):
        binary = root / f"round1/standard-{version}/standard-{effect}"
        symbols = subprocess.check_output(["nm", "-C", str(binary)], text=True)
        for line in symbols.splitlines():
            if not any(name in line for name in (
                "::Synthesizer>::generate_sample",
                f"::{effect.title()}>::process_sample",
            )):
                continue
            address = int(line.split()[0], 16)
            kind = ("samples" if "generate_samples" in line else
                    "sample" if "generate_sample" in line else "effect")
            text = subprocess.check_output([
                "objdump", "-dC", "--no-show-raw-insn",
                f"--start-address={address}", str(binary),
            ], text=True)
            part = text[text.find("\n", text.find("Disassembly")) + 1:]
            start = part.find("\n", part.find(">:"))
            part = part[:part.find("\n\n", start)]
            key = f"{effect}-{version}-{kind}"
            (out / f"{key}.asm").write_text(part + "\n")
            summary[key] = {"symbol": line, "lines": len(part.splitlines())}
    for kind in ("sample", "samples"):
        old = normalized((out / f"{effect}-before-{kind}.asm").read_text())
        new = normalized((out / f"{effect}-after-{kind}.asm").read_text())
        diff = "\n".join(difflib.unified_diff(old, new, fromfile="before", tofile="after", n=1))
        (out / f"{effect}-{kind}.diff").write_text(diff + "\n")
(out / "summary.json").write_text(json.dumps(summary, indent=2) + "\n")
