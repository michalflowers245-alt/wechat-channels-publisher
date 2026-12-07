#!/bin/bash
# 收尾：把之前挪开的窗口恢复原位
set -e
osascript <<'EOF'
tell application "System Events"
  try
    set visible of process "豆包" to true
  end try
end tell
delay 0.4
tell application "System Events"
  try
    tell process "DeepSeek Harness"
      set position of window 1 to {521, 70}
      set size of window 1 to {1040, 848}
      set value of attribute "AXMinimized" of window 1 to false
    end tell
  end try
end tell
delay 0.3
tell application "DeepSeek Harness" to activate
EOF
echo "windows restored"
