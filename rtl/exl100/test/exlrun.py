#!/usr/bin/env python3
"""Run one EXL 100 title in the Verilator system sim (obj_sis/Vtb_sistema).

  exlrun.py --k7 GAME.k7 --out OUTDIR            LOAD "1.NAME" + ESC, play, RUN
  exlrun.py --cart GAME.rom [--cartskip 512] --out OUTDIR --seconds 20
  exlrun.py --type 'PRINT 12*3\\n' --out OUTDIR --seconds 6

Text to type: letters, digits, space, symbols (shifted ones get a SHIFT press
first, like the real keyboard), \\n = ENTER, \\e = ESC.
Writes OUTDIR/log.txt, OUTDIR/fNNNN.png every --every seconds, OUTDIR/final.png.
Times are machine time (CPU clock 2.42 MHz, ncen cycles).
"""
import argparse, os, subprocess, sys, time
from PIL import Image

HZ = 2_420_000
HERE = os.path.dirname(os.path.abspath(__file__))
SIM = os.path.join(HERE, "obj_sis", "Vtb_sistema")
SIM29 = os.path.join(HERE, "obj_sis29", "Vtb_sistema")   # 29 MHz, needed for --turbo
SIMVOZ = os.path.join(HERE, "obj_voz29", "Vtb_sistema")  # 29 MHz with the real TMS5220 (make sistema29voz)

# EXL key channels (exl_ps2.v / MAME)
LETTERS = {c: k for c, k in zip(
    "ZEXRVACOHTMNGSUKYBDWPJFQIL",
    [0, 5, 10, 13, 18, 24, 26, 33, 34, 36, 37, 38, 39, 40, 41, 42, 44, 46, 47, 48, 49, 50, 55, 56, 57, 58])}
DIGITS = {"1": 20, "6": 21, "8": 22, "0": 23, "2": 28, "3": 29, "9": 30, "4": 52, "7": 53, "5": 60}
SHIFT, ENTER, ESC, SPACE = 32, 59, 12, 6
# character -> (shifted, channel), from exl() in exl_ps2.v
SYMBOLS = {
    "&": (1, 20), '"': (1, 29), "'": (1, 52), "(": (1, 60), "$": (1, 21), "!": (1, 22),
    "_": (0, 7), "-": (1, 7), "/": (0, 11), ":": (1, 11), "?": (0, 14), ",": (1, 14),
    "+": (0, 19), "=": (1, 19), ".": (0, 27), ";": (1, 27), "#": (0, 31), ")": (1, 31),
    "<": (0, 35), "[": (1, 35), ">": (0, 43), "]": (1, 43), "~": (0, 51), "^": (1, 51),
    "*": (0, 54), "\\": (1, 54), "%": (0, 61), "@": (1, 61),
}


def keys(text):
    """Text -> list of EXL channels (letters typed without LOCK give capitals)."""
    out, i = [], 0
    while i < len(text):
        c = text[i]
        if c == "\n": out.append(ENTER)
        elif c == "\x1b": out.append(ESC)
        elif c == "\b": out.append(25)          # EXL delete key (channel 25)
        elif c == "\x02": out.append(4)         # left arrow
        elif c == " ": out.append(SPACE)
        elif c.upper() in LETTERS: out.append(LETTERS[c.upper()])
        elif c in DIGITS: out.append(DIGITS[c])
        elif c in SYMBOLS:
            sh, k = SYMBOLS[c]
            if sh: out.append(SHIFT)
            out.append(k)
        else: raise ValueError("can't type %r" % c)
        i += 1
    return out


def hexkeys(text):
    return "".join("%02x" % k for k in keys(text))


def k7_blocks(data):
    """[(name, start, end)] of a .K7 (see tools/k7_info.py)."""
    i, out = 0, []
    while i < len(data):
        while i < len(data) and data[i] == 0x55: i += 1
        if i + 10 > len(data): break
        h = data[i + 1:i + 10]; fin = h[6] << 8 | h[5]; ini = h[8] << 8 | h[7]
        # the first character is stored complemented (bit 7 set): B4 -> 4B "K"
        out.append((bytes((~c & 0x7F) if c & 0x80 else c for c in h[3::-1]).decode("latin1"), ini, fin))
        if fin < ini: break
        i += 10 + fin - ini + 3
    return out


def k7_seconds(data):
    """Play time of a .K7 in exl_k7.v: 4 half periods per bit, plus gaps."""
    ones = sum(bin(b).count("1") for b in data)
    zeros = 8 * len(data) - ones
    return (ones * 4 * 203e-6 + zeros * 4 * 395e-6) + 1.0 * max(1, len(k7_blocks(data))) + 0.5


def run(args):
    os.makedirs(args.out, exist_ok=True)
    tini = int(2.3 * HZ)
    kstep = 290000 + 145000                     # press + gap (tb defaults)
    plus = ["+TINI=%d" % tini, "+NUMERICO=1", "+OUT=%s" % args.out]
    first = args.type or ""
    if args.k7:
        data = open(args.k7, "rb").read()
        bl = k7_blocks(data)
        name = args.name or (bl[0][0].strip() if bl else "")
        try: keys(name)
        except ValueError: name = ""
        if not args.type:
            first = 'LOAD "1.%s"\n\x1b' % name if name else 'LOAD "1"\n\x1b'
        t2 = args.type2 if args.type2 is not None else "RUN\n"
        plus += ["+K7=%s" % args.k7, "+AUTOK7=1" if args.auto else "+AUTOPLAY=1"]
        if args.turbo: plus.append("+TURBO=1")
        if t2: plus.append("+TECLAS2=%s" % hexkeys(t2))
        total = (tini + len(keys(first)) * kstep + 1.0 * HZ + k7_seconds(data) * HZ * 1.05
                 + 1.0 * HZ + len(keys(t2)) * kstep + args.seconds * HZ)
    else:
        total = tini + len(keys(first)) * kstep + args.seconds * HZ
    if args.memoire: plus.append("+MEMOIRE=1")
    if args.voz and args.k7: plus.append("+VOZRAW=1")
    if args.voz: plus.append("+VSPT=1")
    if args.cart:
        plus += ["+CART=%s" % args.cart, "+CARTSALTA=%d" % args.cartskip]
        if args.cartclear: plus.append("+CARTBORRA=1")
    if first: plus.append("+TECLAS=%s" % hexkeys(first))
    if args.ps2:                                 # real keyboard path (exl_ps2), kvms timing
        plus.append("+PS2=%s" % args.ps2)
        total += len(args.ps2) // 3 * (args.ps2hold + args.ps2gap + 3) / 1000 * HZ
        plus += ["+PS2HOLD=%d" % args.ps2hold, "+PS2GAP=%d" % args.ps2gap]
    plus += args.plus or []
    n = int(total)
    plus += ["+N=%d" % n, "+CUADRO=%d" % (n - 200000), "+EVERY=%d" % int(args.every * HZ)]
    t0 = time.time()
    with open(os.path.join(args.out, "log.txt"), "w") as log:
        sim = SIMVOZ if args.voz else SIM29 if (args.turbo or args.clk29) else SIM
        log.write(" ".join([sim] + plus) + "\n"); log.flush()
        r = subprocess.run([sim] + plus, cwd=HERE, stdout=log, stderr=subprocess.STDOUT)
    for f in sorted(os.listdir(args.out)):
        if f.endswith(".ppm"):
            p = os.path.join(args.out, f)
            dst = "final.png" if f == "cuadro.ppm" else f[:-4] + ".png"
            Image.open(p).save(os.path.join(args.out, dst)); os.remove(p)
    return r.returncode, time.time() - t0, n / HZ


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--k7"); ap.add_argument("--name", help="program name for LOAD (default: first block)")
    ap.add_argument("--ps2", help="PS/2 keys through exl_ps2: 3-hex tokens fcc (f=1 shift, 2 extended)")
    ap.add_argument("--ps2hold", type=int, default=80); ap.add_argument("--ps2gap", type=int, default=120)
    ap.add_argument("--voz", action="store_true", help="real TMS5220 build (obj_voz29), writes OUT/voz.raw")
    ap.add_argument("--cart"); ap.add_argument("--cartskip", type=int, default=0)
    ap.add_argument("--turbo", action="store_true", help="tape turbo (5x while loading; uses obj_sis29)")
    ap.add_argument("--auto", action="store_true", help="the core starts and stops the tape (no Play press)")
    ap.add_argument("--clk29", action="store_true", help="use the 29 MHz build without turbo")
    ap.add_argument("--memoire", action="store_true", help="Exelmemoire 16K on (RAM at 8000-BFFF)")
    ap.add_argument("--cartclear", action="store_true", help="fill the cart space with FF first")
    ap.add_argument("--type", help="text typed after boot (default for --k7: LOAD \"1.NAME\" ENTER ESC)")
    ap.add_argument("--type2", help="text typed after the tape ends (default RUN ENTER)")
    ap.add_argument("--seconds", type=float, default=20, help="machine seconds to run after the last action")
    ap.add_argument("--every", type=float, default=5, help="frame every N machine seconds")
    ap.add_argument("--out", required=True)
    ap.add_argument("--plus", action="append", help="extra +ARG=VAL passed to the sim (repeatable)")
    a = ap.parse_args()
    a.type = a.type.encode().decode("unicode_escape") if a.type else a.type
    a.type2 = a.type2.encode().decode("unicode_escape") if a.type2 is not None else None
    rc, wall, mach = run(a)
    print("rc=%d  %.0f s machine in %.0f s wall -> %s" % (rc, mach, wall, a.out))
    sys.exit(rc)


if __name__ == "__main__":
    main()
