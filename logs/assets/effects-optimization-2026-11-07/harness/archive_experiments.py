#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
"""Publish research sources/data without executable artifacts or machine paths."""
import argparse
import gzip
import hashlib
import io
import json
import re
import subprocess
import tarfile
from pathlib import Path

SKIP_DIRS = {".git", "target", "__pycache__", ".pytest_cache", ".mypy_cache"}
SKIP_SUFFIXES = {".o", ".obj", ".rlib", ".rmeta", ".pdb", ".pyc", ".exe", ".dll", ".so"}
SKIP_NAMES = {"CHECKPOINT.md", "STATUS.md", "cpu.lock", "perf.lock"}
PREFIX = "effects-optimization-2026-11-07"


def sha(data):
    return hashlib.sha256(data).hexdigest()


def git(repo, *args):
    return subprocess.check_output(["git", "-C", str(repo), *args])


def is_executable(path):
    with path.open("rb") as stream:
        head = stream.read(8)
    return head.startswith((b"\x7fELF", b"MZ", b"!<arch>\n", b"\x00asm"))


def snapshot_sources(root):
    registration = json.loads((root / "manifest.json").read_text())
    base = registration["base"]
    requested = [("source", base)] if (root / "source/.git").exists() else []
    for effect, info in sorted(registration["effects"].items()):
        requested.append((f"before/{effect}", info["headRefOid"]))
        repo = root / "after" / effect
        requested.append((f"after/{effect}", git(repo, "rev-parse", "HEAD").decode().strip()))
    for directory in sorted(root.glob("round*")):
        if not directory.is_dir() or not (directory / "heads.json").exists():
            continue
        for effect, commit in sorted(json.loads((directory / "heads.json").read_text()).items()):
            requested.append((f"{directory.name}/source/{effect}", commit))
    records, patches = [], {}
    for relative, commit in requested:
        repo = root / relative
        actual = git(repo, "rev-parse", "HEAD").decode().strip()
        if actual != commit or git(repo, "status", "--porcelain", "--untracked-files=normal"):
            raise RuntimeError(f"Snapshot must be committed and match its registration: {relative}")
        tree = git(repo, "rev-parse", f"{commit}^{{tree}}").decode().strip()
        patch_name = f"reproduction/patches/{commit}.patch"
        patch = git(repo, "diff", "--binary", "--full-index", "--no-ext-diff", base, commit)
        if patch_name in patches and patches[patch_name] != patch:
            raise RuntimeError(f"Inconsistent patch for {commit}")
        patches[patch_name] = patch
        records.append({"destination": relative, "commit": commit, "tree": tree,
                        "base_commit": base, "fallback_patch": patch_name})
    return records, patches


def paths_to_publish(root):
    directories = [root / name for name in ("experiments", "harness", "reports")]
    directories += [p for p in root.glob("round*") if p.is_dir()]
    for directory in directories:
        if not directory.exists():
            continue
        for path in sorted(directory.rglob("*")):
            relative = path.relative_to(root)
            if any(part in SKIP_DIRS for part in relative.parts):
                continue
            if relative.parts[0].startswith("round") and len(relative.parts) > 1 and relative.parts[1] == "source":
                continue
            if path.is_symlink():
                raise RuntimeError(f"Publish symlinks only after explicitly resolving their source: {relative}")
            if not path.is_file() or path.name in SKIP_NAMES or path.suffix in SKIP_SUFFIXES:
                continue
            if is_executable(path):
                continue
            yield path
    yield root / "manifest.json"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", type=Path, default=Path(__file__).resolve().parents[1])
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--path-root", action="append", default=[], metavar="ROLE=PATH")
    args = parser.parse_args()
    root = args.root.resolve()
    substitutions = {"EXPERIMENT_ROOT": str(root)}
    # The optional GUI validation dependency is outside the research tree.
    external = Path("/tmp") / "sample-vsti-x11" / "root"
    substitutions["X11_ROOT"] = str(external)
    for item in args.path_root:
        role, path = item.split("=", 1)
        if not re.fullmatch(r"[A-Z][A-Z0-9_]*", role):
            raise ValueError(f"Invalid path role: {role}")
        substitutions[role] = str(Path(path).resolve())
    ordered = sorted(substitutions.items(), key=lambda item: len(item[1]), reverse=True)
    entries, records = {}, []

    def add(name, data, source=None, mode=0o644):
        original = data
        roles = []
        try:
            text = data.decode("utf-8")
        except UnicodeDecodeError:
            if any(value.encode() in data for _, value in ordered):
                raise RuntimeError(f"Machine path in non-text asset: {name}")
        else:
            for role, value in ordered:
                if value in text:
                    text = text.replace(value, f"@{role}@")
                    roles.append(role)
            # Do not silently publish another workstation path.
            if re.search("/" + r"home/[^\s\"'<>]+", text):
                raise RuntimeError(f"Unmapped home path: {name}")
            data = text.encode("utf-8")
        if name.startswith("reproduction/patches/") and data != original:
            raise RuntimeError(f"A Git fallback patch contains machine paths and would change its tree: {name}")
        if name in entries:
            raise RuntimeError(f"Duplicate archive member: {name}")
        entries[name] = (data, mode)
        records.append({"path": name, "kind": "measured-file" if source else "generated-registration",
                        "source_path": source, "measured_sha256": sha(original),
                        "published_sha256": sha(data), "measured_bytes": len(original),
                        "published_bytes": len(data), "path_placeholders": roles})

    output_files = {args.output.resolve(), args.output.with_suffix(args.output.suffix + ".manifest.json").resolve()}
    for path in paths_to_publish(root):
        if path.resolve() in output_files:
            continue
        relative = path.relative_to(root).as_posix()
        add(relative, path.read_bytes(), relative, 0o755 if path.stat().st_mode & 0o111 else 0o644)
    license_root = root / "source"
    for name in ["LICENSE", "COPYRIGHT", "THIRD_PARTY_NOTICES.txt"]:
        path = license_root / name
        if path.exists():
            add(name, path.read_bytes(), path.relative_to(root).as_posix())
    if (license_root / "licenses").exists():
        for path in sorted((license_root / "licenses").rglob("*")):
            if path.is_file():
                add(path.relative_to(license_root).as_posix(), path.read_bytes(), path.relative_to(root).as_posix())
    snapshots, patches = snapshot_sources(root)
    for name, data in sorted(patches.items()):
        add(name, data)
    add("reproduction/source-snapshots.json", (json.dumps({
        "repository": "https://github.com/predicatejp/integral-vsti.git", "snapshots": snapshots,
        "fallback": "Apply the patch to base_commit; verify the resulting Git tree object ID.",
    }, indent=2) + "\n").encode())
    manifest = {
        "format": 1, "archive_prefix": PREFIX,
        "path_roles": {role: f"@{role}@" for role in substitutions},
        "integrity": "published_sha256 verifies archived bytes; measured_sha256 preserves the source-file fingerprint before path replacement.",
        "snapshot_integrity": "Git commit/tree IDs verify product source; unchanged large tables are restored from Git.",
        "exclusions": ["executables and compiled objects", "Git metadata", "build caches", "runtime locks", "agent coordination checkpoints", "product snapshots restored from Git"],
        "files": sorted(records, key=lambda item: item["path"]),
    }
    manifest_bytes = (json.dumps(manifest, indent=2, ensure_ascii=False) + "\n").encode()
    entries["publication-manifest.json"] = (manifest_bytes, 0o644)
    args.output.parent.mkdir(parents=True, exist_ok=True)
    with args.output.open("wb") as raw:
        with gzip.GzipFile(filename="", mode="wb", fileobj=raw, mtime=0) as zipped:
            with tarfile.open(fileobj=zipped, mode="w|", format=tarfile.PAX_FORMAT) as archive:
                for name, (data, mode) in sorted(entries.items()):
                    info = tarfile.TarInfo(f"{PREFIX}/{name}")
                    info.size, info.mode, info.mtime = len(data), mode, 0
                    info.uid = info.gid = 0
                    info.uname = info.gname = ""
                    archive.addfile(info, io.BytesIO(data))
    args.output.with_suffix(args.output.suffix + ".manifest.json").write_bytes(manifest_bytes)
    print(json.dumps({"archive": args.output.name, "sha256": sha(args.output.read_bytes()),
                      "bytes": args.output.stat().st_size, "members": len(entries),
                      "snapshots": len(snapshots)}, indent=2))


if __name__ == "__main__":
    main()
