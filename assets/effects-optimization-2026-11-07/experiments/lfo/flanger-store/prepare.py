from pathlib import Path
import json
import subprocess

p=Path(__file__).resolve().parent
root=p.parents[2]
for label, source in [("original",root/"before/flanger/src/flanger.rs"),
                      ("first",root/"round1/source/flanger/src/flanger.rs")]:
    folder=p/label;variants=folder/"variants";variants.mkdir(parents=True,exist_ok=True)
    code=source.read_text()
    assert code.count("        s.buffer[s.write] = input;\n")==1
    (variants/"flanger_base.rs").write_text(code)
    (variants/"flanger_single.rs").write_text(code.replace("        s.buffer[s.write] = input;\n",""))
    (folder/"variants.json").write_text(json.dumps({"flanger":["base","single"]},indent=2)+"\n")
    body=(p.parent/"harness_body.rs").read_text()
    body=body.replace("  5=>p.depth=0.0,",'''  14=>{p.time=1.0;p.depth=0.95;p.feedback=-0.95;p.rate=5.0;p.mix=1.0;},
  15=>{p.time=10.0;p.depth=0.95;p.feedback=0.95;p.rate=5.0;p.mix=1.0;},
  16=>{p.time=1.0;p.depth=0.95;p.feedback=if n%2==0{0.95}else{-0.95};p.rate=if n%2==0{0.05}else{5.0};},
  5=>p.depth=0.0,''')
    body=body.replace("1|2|3|7|12|13","1|2|3|7|12|13|16")
    body=body.replace("if case>=12", "if matches!(case,12|13)")
    (folder/"harness_body.rs").write_text(body)
    (folder/"make_harness.py").write_text((p.parent/"make_harness.py").read_text())
    subprocess.run(["python3",str(folder/"make_harness.py")],check=True)
    subprocess.run(["rustc","--edition=2024","-C","opt-level=3","-C","codegen-units=1",
                    str(folder/"harness.rs"),"-o",str(folder/"harness")],check=True)
