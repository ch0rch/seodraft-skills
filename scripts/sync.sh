#!/usr/bin/env bash
# Re-download the seodraft skills package from https://seodraft.app/skills
# into skills/<name>/. Writes each file verbatim. Does not edit README.md.
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
index="$(mktemp)"
trap 'rm -f "$index"' EXIT

curl -fsSL --retry 3 --retry-delay 1 "https://seodraft.app/skills" -o "$index"

python3 - "$root" "$index" << 'PY'
import hashlib
import json
import os
import re
import shutil
import sys
import urllib.request
from pathlib import Path

root = Path(sys.argv[1])
package = json.loads(Path(sys.argv[2]).read_text(encoding="utf-8"))

version = package.get("version")
package_hash = package.get("hash")
skills = package.get("skills")
if not isinstance(version, str) or not version:
    raise SystemExit("skills index has no version")
if not isinstance(package_hash, str) or not re.fullmatch(r"[0-9a-f]{64}", package_hash):
    raise SystemExit("skills index has no package hash")
if not isinstance(skills, list) or not skills:
    raise SystemExit("skills index has no skills")

name_re = re.compile(r"seodraft-[a-z0-9-]+")
file_re = re.compile(r"[A-Za-z0-9][A-Za-z0-9._-]*")


class SameHost(urllib.request.HTTPRedirectHandler):
    def redirect_request(self, req, fp, code, msg, headers, newurl):
        if not str(newurl).startswith("https://seodraft.app/"):
            raise SystemExit(f"refusing redirect to {newurl}")
        return super().redirect_request(req, fp, code, msg, headers, newurl)


opener = urllib.request.build_opener(SameHost)


def fetch(url: str) -> bytes:
    if not url.startswith("https://seodraft.app/skills/"):
        raise SystemExit(f"refusing url {url}")
    request = urllib.request.Request(url, headers={"User-Agent": "seodraft-skills-sync"})
    with opener.open(request, timeout=60) as response:
        data = response.read()
        final = response.geturl()
        etag = (response.headers.get("ETag") or "").strip()
    if not final.startswith("https://seodraft.app/skills/"):
        raise SystemExit(f"{url} resolved to {final}")
    if etag.startswith("W/"):
        etag = etag[2:].strip()
    etag = etag.strip('"')
    digest = hashlib.sha256(data).hexdigest()
    if etag and etag != digest:
        raise SystemExit(f"{url}: sha256 {digest} does not match etag {etag}")
    return data


skills_root = root / "skills"
skills_root.mkdir(exist_ok=True)
kept = set()
file_count = 0

for skill in skills:
    name = skill.get("name")
    files = skill.get("files")
    if not isinstance(name, str) or not name_re.fullmatch(name):
        raise SystemExit(f"unexpected skill name: {name!r}")
    if name in kept:
        raise SystemExit(f"duplicate skill name: {name}")
    if not isinstance(files, list) or not files:
        raise SystemExit(f"{name} lists no files")
    kept.add(name)
    dest = skills_root / name
    dest.mkdir(exist_ok=True)
    kept_files = set()
    for fname in files:
        if not isinstance(fname, str) or not file_re.fullmatch(fname) or "/" in fname or fname in {".", ".."}:
            raise SystemExit(f"{name} has an unexpected file name: {fname!r}")
        if fname in kept_files:
            raise SystemExit(f"{name} lists {fname} twice")
        kept_files.add(fname)
        url = f"https://seodraft.app/skills/{name}/{fname}"
        data = fetch(url)
        partial = dest / f".{fname}.partial"
        partial.write_bytes(data)
        os.replace(partial, dest / fname)
        file_count += 1
        print(f"{name}/{fname} {len(data)} bytes")
    for child in list(dest.iterdir()):
        if child.name.startswith("."):
            continue
        if child.is_file() and child.name not in kept_files:
            child.unlink()
            print(f"removed {name}/{child.name}")

for child in list(skills_root.iterdir()):
    if child.is_dir() and child.name.startswith("seodraft-") and child.name not in kept:
        shutil.rmtree(child)
        print(f"removed skills/{child.name}")

print(f"seodraft skills {version}")
print(f"hash {package_hash}")
print(f"{len(kept)} skills, {file_count} files")

readme = root / "README.md"
recorded = readme.read_text(encoding="utf-8") if readme.exists() else ""
if package_hash not in recorded:
    print(
        f"warning: README.md does not record package hash {package_hash}",
        file=sys.stderr,
    )
PY
