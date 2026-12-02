#!/usr/bin/env python3
"""Run every .k7 / .rom under some folders through the sim, in parallel.

  sweep.py OUTDIR DIR [DIR ...] [-j 14] [--seconds 20] [--only k7|rom] [--basic FILE.rom]

Per title: OUTDIR/NNN_name/ (log.txt, fNNNN.png, final.png), then
OUTDIR/results.tsv and OUTDIR/index.html (contact sheet: frame just before
RUN and the final frame). Titles already done (final.png present) are skipped,
so an interrupted sweep can be restarted. Don't rebuild obj_sis while it runs.
"""
import argparse, html, os, re, subprocess, sys, time
from concurrent.futures import ThreadPoolExecutor, as_completed

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import exlrun  # noqa: E402

HZ = exlrun.HZ


def slug(path):
    b = os.path.splitext(os.path.basename(path))[0]
    b = re.sub(r"\s*\(.*", "", b) or b
    return re.sub(r"[^A-Za-z0-9+]+", "_", b).strip("_")[:40]


def one(job):
    idx, f, a = job
    out = os.path.join(a.out, "%03d_%s" % (idx, slug(f)))
    if os.path.exists(os.path.join(out, "final.png")):
        return idx, f, out, "cached", 0
    cmd = [sys.executable, os.path.join(HERE, "exlrun.py"), "--out", out,
           "--seconds", str(a.seconds), "--every", str(a.every)]
    if f.lower().endswith(".k7"):
        cmd += ["--k7", f]
        if a.basic: cmd += ["--cart", a.basic]
        if a.memoire: cmd.append("--memoire")
        if a.turbo: cmd.append("--turbo")
        if a.auto: cmd.append("--auto")
    else:
        cmd += ["--cart", f]
    t0 = time.time()
    r = subprocess.run(cmd, capture_output=True, text=True)
    return idx, f, out, "rc=%d" % r.returncode, time.time() - t0


def summarize(out, f):
    """Facts from log.txt: tape end position, blocks entered, RUN typed."""
    log = open(os.path.join(out, "log.txt"), errors="replace").read() if os.path.exists(os.path.join(out, "log.txt")) else ""
    m = re.search(r"CINTA ACABADA \(pos (\d+) de (\d+)\)", log)
    tape = "%s/%s" % m.groups() if m else ""
    frames = sorted(x for x in os.listdir(out) if re.match(r"f\d+\.png$", x)) if os.path.isdir(out) else []
    t2 = re.search(r"^(\d+) TECLAS2", log, re.M)
    pre = ""
    if t2:  # last periodic frame before RUN was typed
        c = int(t2.group(1)) // 100000
        before = [x for x in frames if int(x[1:5]) <= c]
        pre = before[-1] if before else ""
    name = ""
    if f.lower().endswith(".k7"):
        bl = exlrun.k7_blocks(open(f, "rb").read())
        name = " ".join("%s:%04X-%04X" % b for b in bl[:4])
    return tape, pre, name, "RUN" if t2 else ""


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("out"); ap.add_argument("dirs", nargs="+")
    ap.add_argument("-j", type=int, default=14)
    ap.add_argument("--seconds", type=float, default=20)
    ap.add_argument("--every", type=float, default=10)
    ap.add_argument("--only", choices=["k7", "rom"])
    ap.add_argument("--memoire", action="store_true", help="Exelmemoire 16K on")
    ap.add_argument("--turbo", action="store_true", help="tape turbo (obj_sis29)")
    ap.add_argument("--auto", action="store_true", help="the core starts and stops the tape")
    ap.add_argument("--basic", help="cartridge to use for tapes (default Exelbasic)")
    a = ap.parse_args()
    exts = {"k7": (".k7",), "rom": (".rom", ".bin")}.get(a.only, (".k7", ".rom", ".bin"))
    files = []
    for d in a.dirs:
        for root, _, fs in os.walk(d):
            files += [os.path.join(root, x) for x in fs if x.lower().endswith(exts)]
    files.sort(key=lambda p: os.path.basename(p).lower())
    os.makedirs(a.out, exist_ok=True)
    print("%d titles -> %s (-j %d)" % (len(files), a.out, a.j), flush=True)
    rows = {}
    with ThreadPoolExecutor(a.j) as ex:
        futs = [ex.submit(one, (i, f, a)) for i, f in enumerate(files)]
        for n, fu in enumerate(as_completed(futs), 1):
            idx, f, out, st, wall = fu.result()
            rows[idx] = (f, out, st, wall)
            print("[%d/%d] %s %s %.0fs" % (n, len(files), os.path.basename(f), st, wall), flush=True)
    with open(os.path.join(a.out, "results.tsv"), "w") as t, open(os.path.join(a.out, "index.html"), "w") as h:
        t.write("idx\ttitle\tstatus\twall_s\ttape_end\tran\tblocks\tdir\n")
        h.write("<!doctype html><meta charset=utf-8><title>EXL100 sweep</title><style>"
                "body{font:12px sans-serif;background:#222;color:#ddd}div{display:inline-block;margin:4px;width:470px;vertical-align:top}"
                "img{width:232px;image-rendering:pixelated}</style>\n")
        for idx in sorted(rows):
            f, out, st, wall = rows[idx]
            tape, pre, name, ran = summarize(out, f)
            rel = os.path.relpath(out, a.out)
            t.write("%d\t%s\t%s\t%.0f\t%s\t%s\t%s\t%s\n" % (idx, os.path.basename(f), st, wall, tape, ran, name, rel))
            h.write("<div><b>%03d %s</b><br>%s %s<br>" % (idx, html.escape(os.path.basename(f)), html.escape(name), tape))
            if pre: h.write('<img src="%s/%s">' % (rel, pre))
            h.write('<img src="%s/final.png"></div>\n' % rel)
    print("done:", os.path.join(a.out, "index.html"))


if __name__ == "__main__":
    main()
