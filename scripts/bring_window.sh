#!/bin/bash
# 把豆包浏览器窗口摆到可点击的位置，并把可能浮在上面的窗口挪开。
# 用法：scripts/bring_window.sh
set -e
BROWSER_TITLE="${BROWSER_TITLE:-视频号}"
osascript <<'EOF'
tell application "System Events"
  try
    set visible of process "豆包" to false
  end try
end tell
delay 0.4
tell application "Doubao Browser" to activate
delay 0.6
tell application "System Events" to tell process "Doubao Browser"
  repeat with w in windows
    if (name of w) contains "视频号" then
      set position of w to {0, 33}
      set size of w to {1728, 961}
      perform action "AXRaise" of w
    end if
  end repeat
end tell
delay 0.8
EOF
# 把 Harness 一类的浮窗挪出可视区（避免点击落到它身上）
osascript <<'EOF'
tell application "System Events"
  try
    tell process "DeepSeek Harness"
      set position of window 1 to {0, 1100}
      set size of window 1 to {600, 400}
    end tell
  end try
end tell
EOF
echo "browser window ready"
