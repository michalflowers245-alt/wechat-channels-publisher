#!/bin/bash
# 编译 Swift 小工具到 ./bin
set -e
cd "$(dirname "$0")/.."
mkdir -p bin
for t in list_windows click scroll; do
  swiftc -O -o "bin/$t" "scripts/$t.swift"
  echo "built bin/$t"
done
