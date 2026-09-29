"""Build a plugin ZIP from a committed revision, without local drafts or tooling."""
import argparse
from datetime import datetime, timezone
import hashlib
import io
import json
from pathlib import Path
import re
import subprocess
import zipfile

ROOT = Path(__file__).resolve().parents[1]


def git(*args):
    return subprocess.check_output(["git", *args], cwd=ROOT)


def release_file(name):
    if name.startswith("src/dev/"):
        return False
    if name in {"main.lua", "plugin.json"}:
        return True
    if name.startswith(("src/", "quests/", "quests-new/")):
        return name.endswith(".lua")
    return name.startswith("resources/") and not name.endswith("/")


def validate_manifest(manifest):
    if not re.fullmatch(r"[^\s@]+@[^\s@]+\.[^\s@]+", manifest.get("contactEmailAddress", "")):
        raise ValueError("The release manifest needs a contactEmailAddress")
    permissions = manifest.get("requiredPermissions", []) + manifest.get("optionalPermissions", [])
    if manifest.get("urls") and "httpAccess" not in permissions:
        raise ValueError("URLs require httpAccess; remove unused URLs from the manifest")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--ref", default="HEAD")
    parser.add_argument("--output", type=Path, default=ROOT / "output/releases")
    prettyui_options = parser.add_mutually_exclusive_group()
    prettyui_options.add_argument("--prettyui-dependency", help="External plugin name to import as prettyui")
    prettyui_options.add_argument("--prettyui-mod-id", type=int, help="Published PrettyUI mod.io ID for a submission build")
    args = parser.parse_args()
    if args.prettyui_dependency and not re.fullmatch(r"[A-Za-z0-9_-]+", args.prettyui_dependency):
        parser.error("The external dependency must be a plugin identifier")
    if args.prettyui_mod_id is not None and args.prettyui_mod_id <= 0:
        parser.error("The PrettyUI mod.io ID must be positive")
    commit = git("rev-parse", "--verify", args.ref + "^{commit}").decode().strip()
    with zipfile.ZipFile(io.BytesIO(git("archive", "--format=zip", commit))) as archive:
        files = {name: archive.read(name) for name in archive.namelist() if release_file(name)}
    manifest = json.loads(files["plugin.json"])
    if not args.prettyui_dependency and args.prettyui_mod_id is None:
        args.prettyui_mod_id = 6398181
    if args.prettyui_dependency or args.prettyui_mod_id is not None:
        dependencies = {}
        for key in ("dependencies", "requiredDependencies"):
            declared = manifest.pop(key, {})
            dependencies.update(declared if isinstance(declared, dict) else {name: name for name in declared})
        dependencies["prettyui"] = args.prettyui_mod_id if args.prettyui_mod_id is not None else args.prettyui_dependency
        manifest["requiredDependencies"] = dependencies
        files["plugin.json"] = (json.dumps(manifest, indent=4) + "\n").encode()
    validate_manifest(manifest)
    version = manifest["version"]
    if not version or any(ch not in "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789.-_" for ch in version):
        raise ValueError("Manifest version must be safe to use in a filename")
    variant = "-modio" if args.prettyui_mod_id is not None else (f"-{args.prettyui_dependency}" if args.prettyui_dependency else "")
    destination = args.output.resolve() / f"questhelper-lua-{version}-{commit[:7]}{variant}"
    destination.mkdir(parents=True, exist_ok=True)
    output = destination / f"questhelper-lua-{version}.zip"
    timestamp = int(git("show", "-s", "--format=%ct", commit))
    date = datetime.fromtimestamp(timestamp, timezone.utc)
    date_tuple = (date.year, date.month, date.day, date.hour, date.minute, date.second)
    with zipfile.ZipFile(output, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=9) as archive:
        for name, data in sorted(files.items()):
            entry = zipfile.ZipInfo(name, date_tuple)
            entry.compress_type = zipfile.ZIP_DEFLATED
            entry.create_system = 3
            entry.external_attr = 0o100644 << 16
            archive.writestr(entry, data)
    with zipfile.ZipFile(output) as archive:
        assert archive.testzip() is None
        assert set(archive.namelist()) == set(files)
        assert {"main.lua", "plugin.json"} <= set(archive.namelist())
    sha256 = hashlib.sha256(output.read_bytes()).hexdigest()
    report = {
        "name": manifest["name"], "version": version, "commit": commit,
        "archive": output.name, "sizeBytes": output.stat().st_size, "sha256": sha256,
        "dependencies": manifest.get("dependencies", []),
        "requiredDependencies": manifest.get("requiredDependencies", {}),
        "permissions": {key: manifest.get(key, []) for key in ("requiredPermissions", "optionalPermissions")},
        "source": "Committed quest helper revision; uncommitted edits and untracked helpers excluded."
                  + (f" External PrettyUI plugin: {args.prettyui_dependency}." if args.prettyui_dependency else "")
                  + (f" PrettyUI submission dependency: mod.io ID {args.prettyui_mod_id}; release manifest adapted." if args.prettyui_mod_id is not None else ""),
        "files": [{"path": name, "sha256": hashlib.sha256(data).hexdigest()} for name, data in sorted(files.items())],
    }
    (destination / "build-manifest.json").write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    (destination / "SHA256SUMS.txt").write_text(f"{sha256}  {output.name}\n", encoding="utf-8")
    print(json.dumps({key: value for key, value in report.items() if key != "files"}, indent=2))
    print(destination)


if __name__ == "__main__":
    main()
