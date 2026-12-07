#!/bin/bash
# 在已经打开的原生文件选择框里，用绝对路径选中文件并回车。
# 用法：scripts/pick_path.sh /abs/path/to/file.png
set -e
test -n "$1" || { echo "usage: pick_path.sh /abs/path"; exit 1; }
printf '%s' "$1" | pbcopy
osascript <<'EOF'
tell application "System Events"
  keystroke "g" using {command down, shift down}
  delay 1
  keystroke "v" using command down
  delay 1
  key code 36
  delay 1.5
  key code 36
  delay 3
end tell
EOF
echo "picked: $1"
