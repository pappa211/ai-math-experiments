"""Check the source inventory and sealed paper bytes in a clean repository."""
from collections import Counter
import hashlib
import json
from pathlib import Path, PurePosixPath
import stat
import unicodedata
import zipfile

ROOT = Path(__file__).resolve().parents[2]
ORIGINAL = "problems/TUZA-29/"
MAP = "problems/TUZA-29-SOURCE_MANIFEST.json"
VERIFY = "verification/tuza-29/"
PAPER = ("papers/tuza-overlap-three/", "problems/TUZA-29A/", "verification/tuza-overlap-three/")
ZIP = VERIFY + "distribution/tuza-overlap-three-v1.zip"
ZIPSHA = "97949e829f177bd142a941aa6fc1ae4c0e8fbd0b2364012581d3c709dae2fdc7"
PDFSHA = "b9588b838358c3d192482db0cca5f80bd6247b813f9cdf41b07dcd67c19850ff"
PREFIX = "tuza-overlap-three/"


def need(value, what):
    if not value:
        raise SystemExit(f"Mismatch or invalid entry for {what}")


def digest(data):
    return hashlib.sha256(data).hexdigest()


def safe(name):
    path = PurePosixPath(name)
    need(name and name != "." and not path.is_absolute() and str(path) == name, name)
    need(not any(part in ("..", ".git") for part in path.parts), name)
    need(not any(c in name for c in "\\:") and name.isprintable(), name)
    return name


def read(name):
    path = ROOT / safe(name)
    need(path.resolve() == path and path.is_file(), name)
    return path.read_bytes()


def listing(directory):
    base = ROOT / directory
    need(base.is_dir() and not base.is_symlink(), directory)
    names = set()
    for path in base.rglob("*"):
        need(not path.is_symlink(), path)
        if not path.is_dir():
            need(path.is_file(), path)
            names.add(safe(path.relative_to(ROOT).as_posix()))
    return names


def table(data):
    pairs = {}
    for line in data.decode("utf-8").splitlines():
        hexdigest, name = line.split("  ", 1)
        need(name not in pairs and len(hexdigest) == 64, name)
        pairs[safe(name)] = hexdigest
    return pairs


def verify_archive():
    data = json.loads(read(MAP))
    rows = data["entries"]
    need(data["tracked"] == len(rows) == 811, "pause count")
    need([r["id"] for r in rows] == [f"T{i:04d}" for i in range(1, 812)], "unique source IDs")
    counts = Counter(r["disposition"] for r in rows)
    outside = [r for r in rows if not r["selected"]]
    need(counts == data["dispositions"] and counts["excluded"] == 63, "dispositions")
    selected = data["selection"]
    need(len(outside) == selected["outside"] == 499 and
         len(rows) - len(outside) == selected["tracked_matches"] == 312, "selection")
    need(Counter(r["disposition"] for r in outside) == selected["outside_dispositions"], "remainder")
    targets = set()

    def record(path, sha):
        need(path.startswith(ORIGINAL) or path in (VERIFY + "verify.py", VERIFY + "ReplayExact.lean"),
             path)
        need(digest(read(path)) == sha, path)
        targets.add(path)

    for row in rows:
        need(row["reason"] and row["disposition"] in
             {"retained", "sanitized", "excluded", "deduplicated"}, row["id"])
        if "source" in row:
            safe(row["source"])
        if row["disposition"] == "excluded":
            need("public_path" not in row and "public_sha256" not in row, row["id"])
        else:
            record(row["public_path"], row["public_sha256"])
        for extra in row.get("other_outputs", []):
            record(extra["path"], extra["sha256"])
    for item in data["supplementary"] + data["editorial"]:
        record(item["path"], item["sha256"])
    for row in rows:
        if "source_instead" in row:
            need(row["source_instead"] in targets, row["id"])
    need(listing(ORIGINAL) == {p for p in targets if p.startswith(ORIGINAL)}, "campaign membership")
    for path in sorted(targets):
        if path.endswith((".sha256", "/SHA256SUMS")):
            for name, expected in table(read(path)).items():
                candidate = ORIGINAL + name
                if candidate not in targets:
                    candidate = str(PurePosixPath(path).parent / name)
                need(candidate in targets and digest(read(candidate)) == expected, candidate)
    print("PASS original campaign", dict(counts), "outside selection", len(outside),
          "campaign directory files", len(listing(ORIGINAL)))


def verify_paper():
    need(digest(read(ZIP)) == ZIPSHA, "ZIP")
    need(table(read(ZIP + ".sha256")) == {PurePosixPath(ZIP).name: ZIPSHA}, "ZIP sidecar")
    members = {}
    folded = set()
    with zipfile.ZipFile(ROOT / ZIP) as z:
        need(len(z.infolist()) == 140 and sum(i.file_size for i in z.infolist()) < 100_000_000,
             "ZIP member count and size")
        for info in z.infolist():
            name = safe(info.filename)
            need(info.orig_filename == name and name.startswith(PREFIX), name)
            key = unicodedata.normalize("NFC", name).casefold()
            need(key not in folded and not info.flag_bits & 1 and not info.is_dir(), name)
            folded.add(key)
            need(stat.S_IFMT(info.external_attr >> 16) in (0, stat.S_IFREG), name)
            members[safe(name[len(PREFIX):])] = z.read(info)
        need(z.testzip() is None, "ZIP CRCs")
    sums = members.pop("SHA256SUMS")
    need(digest(sums) == "d1d122df9a54f8bd9502c6bef65defe6f4e7da6d059cfa9fefb29b4356cd3009",
         "standalone manifest")
    need(table(sums) == {name: digest(data) for name, data in members.items()}, "139 payload hashes")
    need({n for n in members if "/" not in n} == {"README.md", "LICENSE"}, "distribution roots")
    need(digest(members[PAPER[0] + "main.pdf"]) == PDFSHA, "PDF")
    for folder, count in zip(PAPER, (9, 117, 11)):
        payload = {p for p in members if p.startswith(folder)}
        need(len(payload) == count and payload == listing(folder), folder)
        for name in payload:
            need(members[name] == read(name), name)
    print("PASS standalone ZIP, CRCs, 139 hashes, 137 identical repository files and PDF")


def verify_edition():
    name = VERIFY + "SHA256SUMS"
    paths = {"README.md", "REPRODUCTION.md", "THIRD_PARTY_NOTICES.md", "TUZA_29_ARCHIVE.md", MAP}
    for folder in (ORIGINAL, VERIFY, *PAPER):
        paths.update(listing(folder))
    paths.remove(name)
    expected = table(read(name))
    need(set(expected) == paths, "edition membership")
    for path, fingerprint in expected.items():
        need(fingerprint == digest(read(path)), path)
    print("PASS edition hashes", len(paths))


if __name__ == "__main__":
    verify_paper()
    verify_archive()
    verify_edition()
