# wechat-channels-publisher

在 macOS 上，用豆包浏览器（Chromium）里的**微信视频号助手**准备并发布视频或图文，再以截图回查发布结果。它是本机 UI 自动化 Skill，不是微信官方工具。

当前流程通过 Swift 辅助功能点击和截图核对操作。网页改版、窗口尺寸或缩放变化都可能让坐标失效，因此每次发布前都要检查页面状态，发布后要回看结果。任何面向公开账号的实际发布，都必须先获得用户对该条内容的明确授权。

## 输入与输出

- **输入：** 用户已准备的视频/图片、标题、文案和发布设置；工具不代写内容或选择公开受众。
- **操作：** 在已登录的豆包浏览器中打开视频号助手，按截图逐步填入并操作。
- **输出：** 视频号助手中的发布结果、用于定位步骤的本机截图，以及可能的人工登录或修复提示。
- **数据边界：** 不导出浏览器 Cookie、账号令牌或密码。截图和临时路径保存在本机指定位置；发送给平台的素材由用户选择，发布动作会对外生效。

## 安装与构建

```bash
git clone https://github.com/michalflowers245-alt/wechat-channels-publisher.git
cd wechat-channels-publisher
bash scripts/build.sh          # 编译 bin/list_windows、bin/click、bin/scroll
```

需要 macOS、Swift 编译器、Python 3、系统自带的 AppleScript/屏幕捕捉工具，以及豆包浏览器和视频号助手账号。终端/宿主 App 需经本人授权开启「辅助功能」与「屏幕录制」权限。仓库中预置的 `bin/` 程序是 macOS ARM64 构建；其他架构请运行 `scripts/build.sh` 重编。

## 操作示例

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

完整流程见 `SKILL.md`；常见问题见 `references/pitfalls.md`；页面结构见 `references/selectors.md`；回查清单见 `references/verification.md`；项目状态与许可范围见 `CHANGELOG.md`、`LICENSE-SCOPE.md`。

## 边界

- 只管视频号；公众号图文是另一套后台，不走这里。
- 登录态过期会停在二维码，需要本人扫码，脚本不代扫。
- 平台可能在审核后移除内容，后台不一定给原因；发布后隔几小时回查一次。
- 自动化靠坐标，页面改版后需要按截图更新坐标。
- 脚本读取屏幕并模拟本机输入；不要在屏幕上显示与本次任务无关的隐私信息。
- 不提供跨平台支持；没有在非 macOS、非豆包 Chromium 环境或实体触屏设备上验证。

## 常见故障

- **窗口找不到：** 执行 `bin/list_windows`，确认豆包浏览器窗口已打开；必要时重摆窗口后重试。
- **截屏或点击失败：** 检查辅助功能与屏幕录制权限，重新打开宿主 App，并用 `scripts/shot.sh` 核对当前窗口截图。
- **页面改版或坐标偏移：** 停止发布流程，先核对页面截图和 `references/selectors.md`；更新坐标后再小范围验证。
- **登录二维码出现：** 停止自动化并让本人完成扫码登录，之后再从当前页面继续。
- **发布结果不确定：** 先回到视频号助手的内容列表核查；不要盲目重复发布。

## 支持与贡献

问题反馈请到 [GitHub Issues](https://github.com/michalflowers245-alt/wechat-channels-publisher/issues) 描述 macOS 版本、窗口缩放、失败步骤和脱敏后的错误信息。请勿附账号、令牌、原始用户内容或未脱敏的业务截图。

提交代码时运行 `bash scripts/build.sh`，并在自己账号的测试内容上核对窗口发现、点击、截图和文件选择流程。不要未经本人授权在真实视频号发布测试内容。详见 `CONTRIBUTING.md`。

## License

原创源码与文档采用 MIT。微信、视频号、豆包等名称及其产品界面归各自权利人；本项目不隶属或代表这些平台。完整范围见 `LICENSE-SCOPE.md`。
