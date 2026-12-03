"""Package the existing Linux demo payload and the current evaluation terms."""

import io
import json
import shutil
import sys
import tarfile
from hashlib import sha256
from pathlib import Path


def build(source_archive: Path, output: Path) -> None:
    repo = Path(__file__).parent
    output.mkdir(parents=True, exist_ok=True)
    archive = output / "revodb-demo-linux-amd64.tar.gz"
    agreement = (repo / "EVALUATION-LICENSE.md").read_bytes()

    with tarfile.open(source_archive) as source:
        manifest = json.load(source.extractfile("./manifest.json"))
        for name, expected in manifest["release_binaries_sha256"].items():
            actual = sha256(source.extractfile("./" + name).read()).hexdigest()
            if actual != expected:
                raise ValueError(f"Binary checksum mismatch for {name}")

        with tarfile.open(archive, "w:gz") as target:
            for entry in source:
                if entry.name.removeprefix("./") != "EVALUATION-LICENSE.md":
                    payload = source.extractfile(entry) if entry.isfile() else None
                    target.addfile(entry, payload)
            entry = tarfile.TarInfo("./EVALUATION-LICENSE.md")
            entry.size = len(agreement)
            entry.mode = 0o644
            target.addfile(entry, io.BytesIO(agreement))

    installer = output / "install-revodb-demo.sh"
    shutil.copyfile(repo / installer.name, installer)
    checksums = [f"{sha256(asset.read_bytes()).hexdigest()}  {asset.name}\n" for asset in (archive, installer)]
    (output / "SHA256SUMS").write_text("".join(checksums), encoding="ascii", newline="\n")


if __name__ == "__main__":
    if len(sys.argv) != 3:
        raise SystemExit("Usage: python3 package-demo.py SOURCE_ARCHIVE OUTPUT_DIRECTORY")
    build(Path(sys.argv[1]), Path(sys.argv[2]))
