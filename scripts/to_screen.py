#!/usr/bin/env python3
"""把窗口截图上的“预览坐标”换算成屏幕坐标。

截图是 2 倍像素（Retina），预览图往往是缩小的，所以按比例算：
    屏幕点 = 窗口原点 + 预览坐标 × (窗口宽 / 预览宽)

用法：
    python3 scripts/to_screen.py --origin 0,33 --win 1728x961 --preview 1072x596 --point 645,550
    python3 scripts/to_screen.py ... --point 645,550 --point 700,300
"""
import argparse


def parse_pair(s, sep):
    a, b = s.split(sep)
    return float(a), float(b)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--origin", required=True, help="窗口左上角屏幕坐标，如 0,33")
    ap.add_argument("--win", required=True, help="窗口尺寸（点），如 1728x961")
    ap.add_argument("--preview", required=True, help="截图预览尺寸，如 1072x596")
    ap.add_argument("--point", action="append", required=True, help="预览坐标，如 645,550，可多次")
    args = ap.parse_args()

    ox, oy = parse_pair(args.origin, ",")
    ww, wh = parse_pair(args.win, "x")
    pw, ph = parse_pair(args.preview, "x")
    kx, ky = ww / pw, wh / ph

    for p in args.point:
        px, py = parse_pair(p, ",")
        print(f"{p} -> {ox + px * kx:.0f},{oy + py * ky:.0f}")


if __name__ == "__main__":
    main()
