#!/usr/bin/env python3
# Copyright (C) 2026 Yusuke Oda
# SPDX-License-Identifier: AGPL-3.0-only
"""Verify public bytes, make a working copy, and restore committed product trees."""
import argparse
import hashlib
import io
import json
import os
import shutil
import subprocess
import tarfile
from pathlib import Path


def git(repo, *args, **kwargs):
    return subprocess.check_output(["git", "-C", str(repo), *args], **kwargs)


def available(repo, commit):
    return subprocess.run(["git", "-C", str(repo), "cat-file", "-e", f"{commit}^{{commit}}"],
                          stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL).returncode == 0


def archive_tree(repo, commit, destination):
    data = git(repo, "archive", "--format=tar", commit)
    with tarfile.open(fileobj=io.BytesIO(data)) as archive:
        for member in archive.getmembers():
            if member.name.startswith("/") or ".." in Path(member.name).parts or not (member.isfile() or member.isdir()):
                raise RuntimeError(f"Unsupported Git archive path: {member.name}")
        # The destination is new, and every member above is a relative regular file/directory.
        archive.extractall(destination)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--published-root", type=Path, default=Path(__file__).resolve().parents[1])
    parser.add_argument("--destination", type=Path)
    parser.add_argument("--project-repo", type=Path)
    parser.add_argument("--path-root", action="append", default=[], metavar="ROLE=PATH")
    parser.add_argument("--verify-only", action="store_true")
    parser.add_argument("--fetch-missing", action="store_true")
    args = parser.parse_args()
    source = args.published_root.resolve()
    manifest = json.loads((source / "publication-manifest.json").read_text())
    for record in manifest["files"]:
        data = (source / record["path"]).read_bytes()
        assert len(data) == record["published_bytes"], record["path"]
        assert hashlib.sha256(data).hexdigest() == record["published_sha256"], record["path"]
    if args.verify_only:
        print(f"Verified {len(manifest['files'])} published files")
        return
    if args.destination is None or args.project_repo is None:
        parser.error("--destination and --project-repo are required to restore source")
    destination, repo = args.destination.resolve(), args.project_repo.resolve()
    if destination.exists():
        raise RuntimeError("The working destination must not exist; public source is kept untouched.")
    mapping = {"EXPERIMENT_ROOT": str(destination)}
    for item in args.path_root:
        role, path = item.split("=", 1)
        mapping[role] = str(Path(path).resolve())
    shutil.copytree(source, destination)
    restored = []
    for record in manifest["files"]:
        path = destination / record["path"]
        data = path.read_bytes()
        if record["path_placeholders"]:
            text = data.decode("utf-8")
            for role, local in mapping.items():
                text = text.replace(f"@{role}@", local)
            data = text.encode("utf-8")
            path.write_bytes(data)
        restored.append({"path": record["path"], "published_sha256": record["published_sha256"],
                         "local_sha256": hashlib.sha256(data).hexdigest()})
    snapshots = json.loads((destination / "reproduction/source-snapshots.json").read_text())
    for snapshot in snapshots["snapshots"]:
        commit, base = snapshot["commit"], snapshot["base_commit"]
        target = destination / snapshot["destination"]
        if target.exists():
            raise RuntimeError(f"Snapshot destination already exists: {snapshot['destination']}")
        if not available(repo, commit) and args.fetch_missing:
            subprocess.run(["git", "-C", str(repo), "fetch", "origin", commit],
                           stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        found = available(repo, commit)
        revision = commit if found else base
        if not available(repo, revision):
            raise RuntimeError(f"Base commit is missing from the supplied repository: {base}")
        target.mkdir(parents=True)
        archive_tree(repo, revision, target)
        subprocess.run(["git", "init", "--quiet", str(target)], check=True)
        git(target, "config", "core.autocrlf", "false")
        if not found:
            patch = destination / snapshot["fallback_patch"]
            if patch.stat().st_size:
                subprocess.run(["git", "-C", str(target), "apply", "--binary", str(patch)], check=True)
        git(target, "add", "--force", "--all")
        tree = git(target, "write-tree").decode().strip()
        if tree != snapshot["tree"]:
            raise RuntimeError(f"Reconstructed tree differs: {snapshot['destination']}")
        # Generators query HEAD for metadata. This local commit identifies the verified tree;
        # the original measured commit remains in source-snapshots.json.
        env = os.environ | {"GIT_AUTHOR_NAME": "Reproduction", "GIT_AUTHOR_EMAIL": "reproduction@invalid",
                            "GIT_COMMITTER_NAME": "Reproduction", "GIT_COMMITTER_EMAIL": "reproduction@invalid",
                            "GIT_AUTHOR_DATE": "2000-01-01T00:00:00Z", "GIT_COMMITTER_DATE": "2000-01-01T00:00:00Z"}
        local_commit = git(target, "commit-tree", tree, "-m", f"Reproduce measured source tree {tree}", env=env).decode().strip()
        git(target, "update-ref", "HEAD", local_commit)
        snapshot["restored_tree"] = tree
        snapshot["restoration"] = "git-archive" if found else "base-plus-patch"
        print(f"Restored {snapshot['destination']} ({snapshot['restoration']}, tree verified)", flush=True)
    (destination / "reproduction/local-restoration.json").write_text(json.dumps({
        "files": restored, "snapshots": snapshots["snapshots"],
        "note": "Local path substitution may change text fingerprints. Original publication remains unchanged.",
    }, indent=2) + "\n")


if __name__ == "__main__":
    main()
