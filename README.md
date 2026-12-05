# 灵光 · Lingguang

开放的 AI 做图提示词社区与 Codex 插件。

[进入灵光广场](https://prompt-atelier-1205.gardenguppy260.chatgpt.site/) · [分享灵感](https://prompt-atelier-1205.gardenguppy260.chatgpt.site/?compose=1) · [当前可用插件 0.2.0](https://prompt-atelier-1205.gardenguppy260.chatgpt.site/downloads/lingguang-codex-plugin-0.2.0.zip)

## 桌面一键入口

最简单的方式：[下载灵光.url](https://github.com/dianfenchangedc-bit/lingguang/raw/refs/heads/main/%E7%81%B5%E5%85%89.url)，保存到 Windows 桌面后双击，就会使用默认浏览器进入社区。

想要独立网页窗口：下载本仓库的 [创建桌面入口.ps1](./创建桌面入口.ps1)，右键选择“使用 PowerShell 运行”。已安装 PowerShell 7 时也可以在下载目录运行：

```powershell
pwsh -File ./创建桌面入口.ps1
```

脚本会优先寻找 Chrome，其次 Edge，在当前用户桌面生成“灵光”图标；没有这两种浏览器时生成普通网址入口。无需管理员权限，不安装软件、不下载程序、不更改浏览器设置或开机启动，仅写入桌面入口和当前用户 LocalAppData/Lingguang 中的小图标。可通过 -Browser Edge 或 -Browser DefaultBrowser 指定打开方式。

如果电脑禁止运行脚本，直接使用灵光.url 即可，无需调整系统安全策略。

### 这种方式的限制

- 仍然需要联网，没有离线作品库，浏览器仍会占用相应内存。
- 草稿、收藏和投稿管理权限跟随浏览器及其用户资料。之前在 Codex 内置浏览器的记录不会自动带到 Chrome/Edge；自己的投稿可用管理恢复码恢复管理权限。
- 网址或浏览器路径改变时可能需要重新生成快捷方式。浏览器更新或本机策略可能影响独立窗口打开方式。
- 这是桌面入口，未向 Codex 原生侧栏添加按钮。Windows 默认双击打开；使用单击打开设置的电脑可单击。

移除桌面快捷方式不会删除社区作品。

## 共享灵感

所有默认入口与网页访客共用同一份云端作品库。作品公开后，其他人刷新或等待 30 秒自动同步即可看到。

支持 43 种艺术风格、多标签与自定义人物标签、可选生图模型和版本、本机图片风格建议、参考图放大及主体占位符替换。无需额外填写 API 密钥。

## 当前发布状态

网站已公开运行。插件 0.2.0 可从上面的链接下载，完整解压后按包内说明安装。

本仓库已包含网址快捷方式、桌面入口生成脚本、说明和许可证。网站完整源码及插件 0.2.1 已整理并验证，完整源码上传尚未完成；**当前仓库仍不是可直接通过 Git 源安装的插件仓库**。官方公开插件商店收录是另一个提交审核流程。

## 许可与素材

桌面入口代码及通用书卷图标按 [MIT](LICENSE) 开源。网站源码的第三方依赖、字体和模型保留各自许可证。官方原创角色“妖夭”、专属看板和背景未随开源入口分发；社区投稿也不属于本仓库 MIT 授权。

## English

Lingguang is a public AI image-prompt community. Download Lingguang.url for a default-browser shortcut, or run the Windows PowerShell script to create a desktop entry that prefers Chrome, then Edge, in an app-style window. No administrator access or additional software installation is required. The shortcut needs internet access and uses the selected browser profile; browser-local drafts and ownership do not automatically transfer between browsers.

The repository currently includes the desktop entry and documentation. Upload of the complete website source and plugin 0.2.1 remains pending; this is not yet a Git-backed plugin installation source. Original character artwork and community submissions are excluded from the MIT grant.
