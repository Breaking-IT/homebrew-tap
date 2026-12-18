"""Render both Homebrew packages from the latest stable BreakTest release."""
import hashlib
import json
from pathlib import Path
import re
import subprocess

REPO = "Breaking-IT/breaktest"
ROOT = Path(__file__).resolve().parent


def generate(release, sums):
    tag = release["tag_name"]
    if release["draft"] or release["prerelease"] or not re.fullmatch(r"v\d+\.\d+\.\d+", tag):
        raise ValueError(f"Expected a stable vX.Y.Z tag, got {tag!r}")
    version = tag[1:]
    assets = {asset["name"]: asset["digest"] for asset in release["assets"]}
    if assets["SHA256SUMS.txt"] != "sha256:" + hashlib.sha256(sums).hexdigest():
        raise ValueError("Checksum manifest digest mismatch")
    checksums = {}
    for line in sums.decode().splitlines():
        digest, name = line.split()
        if name in checksums or not re.fullmatch("[a-f0-9]{64}", digest):
            raise ValueError(f"Invalid checksum entry for {name}")
        checksums[name] = digest

    def checksum(name):
        if assets[name] != "sha256:" + checksums[name]:
            raise ValueError(f"Digest mismatch for {name}")
        return checksums[name]

    values = {"VERSION": version}
    for arch in ("arm64", "x86_64"):
        for os in ("macos", "linux"):
            values[f"{os}-{arch}"] = checksum(f"bt-{version}-{os}-{arch}.tar.gz")
        values[f"pkg-{arch}"] = checksum(f"BreakTest-{version}-macos-{arch}.pkg")

    files = {}
    for dest in ("Formula/breaktest.rb", "Casks/breaktest-studio.rb"):
        template = (ROOT / "templates" / Path(dest).name).read_text()
        files[ROOT / dest] = re.sub(r"@([\w-]+)@", lambda m: values[m[1]], template)
    return files


if __name__ == "__main__":
    release = json.loads(subprocess.check_output(["gh", "api", f"repos/{REPO}/releases/latest"]))
    sums = subprocess.check_output(["gh", "release", "download", release["tag_name"],
                                   "-R", REPO, "-p", "SHA256SUMS.txt", "-O", "-"])
    for path, content in generate(release, sums).items():
        path.write_text(content)
    print(release["tag_name"])
