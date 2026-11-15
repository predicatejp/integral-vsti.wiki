#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
"""Exercise archive integrity, both Git restoration routes, and dirty rejection."""
import hashlib
import json
import os
import shutil
import struct
import subprocess
import sys
import tarfile
import tempfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
ENV = os.environ | {"GIT_AUTHOR_NAME": "Fixture", "GIT_AUTHOR_EMAIL": "fixture@invalid",
                    "GIT_COMMITTER_NAME": "Fixture", "GIT_COMMITTER_EMAIL": "fixture@invalid",
                    "GIT_AUTHOR_DATE": "2000-01-01T00:00:00Z", "GIT_COMMITTER_DATE": "2000-01-01T00:00:00Z"}


def run(*args, cwd=None, check=True):
    return subprocess.run(list(map(str,args)),cwd=cwd,env=ENV,check=check,capture_output=True,text=True)


def make_base(path):
    path.mkdir();run("git","init","-q",path)
    (path/"src").mkdir();(path/"src/effect.rs").write_text("pub const VALUE:u8=0;\n")
    run("git","add",".",cwd=path);run("git","commit","-qm","base",cwd=path)
    return run("git","rev-parse","HEAD",cwd=path).stdout.strip()


with tempfile.TemporaryDirectory(prefix="effect-archive-test-") as temporary:
    p=Path(temporary);repo=p/"project";base=make_base(repo)
    (repo/"src/effect.rs").write_text("pub const VALUE:u8=1;\n")
    run("git","commit","-qam","before",cwd=repo)
    before=run("git","rev-parse","HEAD",cwd=repo).stdout.strip()
    (repo/"src/effect.rs").write_text("pub const VALUE:u8=2;\n")
    run("git","commit","-qam","after",cwd=repo)
    after=run("git","rev-parse","HEAD",cwd=repo).stdout.strip()
    root=p/"research";root.mkdir()
    for name,commit in [("before/chorus",before),("after/chorus",after),("round1/source/chorus",after)]:
        target=root/name;target.parent.mkdir(parents=True,exist_ok=True)
        run("git","clone","-q","--shared",repo,target);run("git","checkout","-q",commit,cwd=target)
    (root/"manifest.json").write_text(json.dumps({"base":base,"effects":{"chorus":{"headRefOid":before}}}))
    (root/"round1/heads.json").write_text(json.dumps({"chorus":after}))
    (root/"experiments").mkdir();(root/"harness").mkdir()
    for name in ["archive_experiments.py","bootstrap_experiments.py","REPRODUCE.md"]:
        shutil.copy2(HERE/name,root/"harness"/name)
    (root/"experiments/input.f64").write_bytes(struct.pack("<dd",1.25,-.5))
    (root/"experiments/path.rs").write_text('const ROOT:&str="'+str(root)+'";\n')
    (root/"experiments/executable").write_bytes(b"\x7fELFfixture")
    (root/"experiments/CHECKPOINT.md").write_text("coordination\n")
    first,second=p/"first.tar.gz",p/"second.tar.gz"
    for output in [first,second]:run(sys.executable,HERE/"archive_experiments.py","--root",root,"--output",output)
    assert first.read_bytes()==second.read_bytes(),"archive must be deterministic"
    with tarfile.open(first) as archive:
        names=archive.getnames()
        assert not any(name.endswith("executable") or name.endswith("CHECKPOINT.md") or "/source/" in name for name in names)
        archive.extractall(p/"published")
    public=p/"published/effects-optimization-2026-11-07"
    run(sys.executable,HERE/"bootstrap_experiments.py","--published-root",public,"--verify-only")
    for mode,source in [("direct",repo),("fallback",p/"base-only")]:
        if mode=="fallback":assert make_base(source)==base
        destination=p/mode
        run(sys.executable,HERE/"bootstrap_experiments.py","--published-root",public,
            "--project-repo",source,"--destination",destination)
        record=json.loads((destination/"reproduction/local-restoration.json").read_text())
        assert all(x["restoration"]==("git-archive" if mode=="direct" else "base-plus-patch") for x in record["snapshots"])
        assert str(destination) in (destination/"experiments/path.rs").read_text()
        assert (destination/"experiments/input.f64").read_bytes()==struct.pack("<dd",1.25,-.5)
    # Working-copy translation must never change the separately published original.
    run(sys.executable,HERE/"bootstrap_experiments.py","--published-root",public,"--verify-only")
    (root/"after/chorus/src/effect.rs").write_text("dirty\n")
    assert run(sys.executable,HERE/"archive_experiments.py","--root",root,"--output",p/"dirty.tar.gz",check=False).returncode!=0
    print("PASS: deterministic archive, raw input, executable exclusion, path restoration, Git archive, base+patch tree verification, dirty rejection")
