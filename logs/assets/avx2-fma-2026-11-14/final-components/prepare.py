from pathlib import Path
r=Path(__file__).parent
(r/"src").mkdir(exist_ok=True)
(r/"src/lib.rs").write_bytes((r/"lib.rs").read_bytes())
for side,tree in [("before","baseline"),("after","candidate")]:
 for component in ["filter","envelope"]:
  (r/f"{side}-{component}.rs").write_bytes((r/tree/f"src/{component}.rs").read_bytes())
