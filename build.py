"""Writes run/<name>.ssd for every program in programs/: a single-sided Acorn DFS disc whose !BOOT file is the
program's lines followed by RUN, with boot option 3 (EXEC), so SHIFT+BREAK types the program into BBC BASIC and
runs it.

    python build.py
"""
from pathlib import Path

HERE = Path(__file__).resolve().parent
TRACKS = 80
SECTORS = TRACKS * 10


def ssd(files, title, boot_option=3):
    """A DFS disc image holding files [(name, bytes, load, exec)]."""
    body = bytearray(512)
    entries = []
    sector = 2
    for name, data, load, exe in files:
        entries.append((name, data, load, exe, sector))
        n = (len(data) + 255) // 256
        body += data + bytes(n * 256 - len(data))
        sector += n
    cat0, cat1 = bytearray(256), bytearray(256)
    t = title.ljust(12)[:12].encode("ascii")
    cat0[0:8], cat1[0:4] = t[:8], t[8:12]
    cat1[5] = len(entries) * 8
    cat1[6] = (boot_option << 4) | (SECTORS >> 8)
    cat1[7] = SECTORS & 0xFF
    for i, (name, data, load, exe, start) in enumerate(sorted(entries, key=lambda e: -e[4])):
        o = 8 + i * 8
        cat0[o:o + 7] = name.ljust(7)[:7].encode("ascii")
        cat0[o + 7] = ord("$")
        size = len(data)
        cat1[o:o + 8] = bytes([load & 0xFF, (load >> 8) & 0xFF, exe & 0xFF, (exe >> 8) & 0xFF,
                               size & 0xFF, (size >> 8) & 0xFF,
                               (((exe >> 16) & 3) << 6) | (((size >> 16) & 3) << 4)
                               | (((load >> 16) & 3) << 2) | ((start >> 8) & 3),
                               start & 0xFF])
    body[0:256], body[256:512] = cat0, cat1
    return bytes(body)


def main():
    out = HERE / "run"
    out.mkdir(exist_ok=True)
    for bas in sorted((HERE / "programs").glob("*.bas")):
        lines = ["NEW"] + bas.read_text(encoding="ascii").splitlines() + ["RUN"]
        boot = ("\r".join(lines) + "\r").encode("ascii")
        disc = ssd([("!BOOT", boot, 0, 0)], bas.stem.upper()[:12])
        (out / (bas.stem + ".ssd")).write_bytes(disc)
        print(f"run/{bas.stem}.ssd")


if __name__ == "__main__":
    main()
