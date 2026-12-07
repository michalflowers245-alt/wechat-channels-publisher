# wechat-channels-publisher

在 macOS 上，用豆包浏览器（Chromium）里的**微信视频号助手**自动发布视频与图文，并回查结果。

没有公开的发布 API，也没有可用的自动化接口时，这套「Swift 点击 + 截图核对」是稳定可行的做法：每一步都有截图佐证，出错能定位到具体一步。

## 装

```bash
git clone https://github.com/michalflowers245-alt/wechat-channels-publisher.git
cd wechat-channels-publisher
bash scripts/build.sh          # 编译 bin/list_windows、bin/click、bin/scroll
```

系统需要给终端/宿主 App 开「辅助功能」与「屏幕录制」权限。

## 用

```bash
scripts/bring_window.sh                     # 摆好浏览器窗口，挪开浮窗
bin/list_windows | grep 豆包浏览器           # 找窗口 id
scripts/shot.sh <windowId> /tmp/s.png       # 截图核对
python3 scripts/to_screen.py --origin 0,33 --win 1728x961 --preview 1072x596 --point 645,550
bin/click 645 550                           # 点
bin/scroll 1200 700 -12                     # 滚
scripts/pick_path.sh /abs/path/file.png     # 文件框里选中
scripts/restore_windows.sh                  # 收尾还原
```

完整流程见 `SKILL.md`；坑见 `references/pitfalls.md`；页面结构见 `references/selectors.md`；回查清单见 `references/verification.md`。

## 边界

- 只管视频号；公众号图文是另一套后台，不走这里。
- 登录态过期会停在二维码，需要本人扫码，脚本不代扫。
- 平台可能在审核后移除内容，后台不一定给原因；发布后隔几小时回查一次。
- 自动化靠坐标，页面改版后需要按截图更新坐标。

## License

MIT
