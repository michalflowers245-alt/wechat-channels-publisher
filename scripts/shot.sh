#!/bin/bash
# 截取某个窗口（按窗口 id），保存成 PNG 供核对坐标
# 用法：scripts/shot.sh <windowId> /tmp/out.png
set -e
test -n "$1" && test -n "$2" || { echo "usage: shot.sh <windowId> <out.png>"; exit 1; }
screencapture -x -o -l "$1" "$2"
echo "saved $2"
