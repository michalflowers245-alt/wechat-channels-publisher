#!/bin/bash
# 发布前自检：锁屏 / 浏览器窗口 / 遮挡窗口
# 用法：scripts/preflight.sh
# 退出码：0 可以发布；1 环境不满足（按提示处理后重跑）
set -u
fail=0

# 1) 锁屏
lock=$(ioreg -n Root -d1 2>/dev/null | grep -c 'CGSSessionScreenIsLocked"=Yes')
if [ "$lock" -gt 0 ]; then
  echo "FAIL 屏幕已锁定：模拟点击/截图都到不了网页。请解锁（触控ID/密码），或临时关掉自动锁屏。"
  fail=1
else
  echo "OK   屏幕未锁定"
fi

# 2) 遮挡窗口
osascript >/dev/null 2>&1 <<'EOF'
tell application "System Events"
  try
    set visible of process "Typeless" to false
  end try
  try
    set visible of process "豆包" to false
  end try
end tell
EOF
echo "OK   已隐藏 Typeless / 豆包 浮窗（若在运行）"

# 3) 浏览器与视频号助手窗口
osascript <<'EOF' >/tmp/preflight_win.txt 2>/dev/null
tell application "System Events" to tell process "Doubao Browser"
  if (count of windows) = 0 then
    return "nowin"
  else
    set position of window 1 to {0, 33}
    set size of window 1 to {1728, 961}
    perform action "AXRaise" of window 1
    return "ok"
  end if
end tell
EOF
if grep -q ok /tmp/preflight_win.txt; then
  echo "OK   豆包浏览器窗口已归位并置前"
else
  echo "FAIL 豆包浏览器没有可用窗口：先打开 channels.weixin.qq.com/platform 并登录视频号助手"
  fail=1
fi

# 4) 提一句：要人工确认的只剩登录态
echo "提示：仍需确认视频号助手已登录（过期会停在二维码，需本人扫码）"

exit $fail
