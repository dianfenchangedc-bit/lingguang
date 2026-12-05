# 灵光 · Lingguang

把灵光一现，变成可分享的画面。开放的 AI 做图提示词社区与 Codex 插件。

[进入公共广场](https://prompt-atelier-1205.gardenguppy260.chatgpt.site/) · [分享灵感](https://prompt-atelier-1205.gardenguppy260.chatgpt.site/?compose=1) · [English](#english)

## 现在可以做什么

- 浏览公开投稿、复制完整提示词，按 43 种艺术风格、多标签、作者和生图模型搜索。
- 自定义人物及风格标签；可选填写生图模型与对应版本。
- 上传图片后，在浏览器本机获得可能混搭的风格建议，由作者选择确认。
- 自动保存本机草稿、收藏作品、替换主体占位符、放大参考图。
- 免登录发布；其他访客刷新或等待 30 秒自动同步即可看见。
- 自愿生成管理恢复码，在其他设备管理自己的投稿。

## 在 Codex 安装

需要支持插件的 Codex。把本仓库作为插件源添加：

```sh
codex plugin marketplace add dianfenchangedc-bit/lingguang
codex plugin add lingguang@lingguang-community
```

也可下载并完整解压本仓库，运行 `安装灵光.ps1` 或 `sh install.sh`。安装后重启宿主，在新聊天中说“打开灵光”。

插件优先在 Codex 聊天右侧的内置网页面板打开广场；浏览、搜索和投稿保留在该面板。宿主是否提供面板工具由当前 Codex 决定。此插件不修改 Codex 原生左侧栏，也不保证一个永久常驻的原生按钮。没有内置浏览器的宿主仍可使用普通网页链接。

示例：

- “打开灵光，看看最新作品。”
- “在灵光里找赛博朋克和二次元混搭的灵感。”
- “看看这张图可能融合了哪些风格。”
- “把我的提示词整理成投稿草稿。”

无需另填 API 密钥。插件的图片分析使用宿主已有的图片理解能力；插件自身不提供生图模型。搜索脚本如遇网站防护拦截，会明确报错，改用内置浏览器即可。准备草稿不等于发布作品。

## 所有人看到同一个广场

本仓库插件默认连接上面的公共网站，安装者看到的是同一份云端作品。GitHub 保存源码，不存储投稿数据库、用户图片、浏览器身份或恢复码。自行部署的分支拥有独立数据，不会自动合并到官方广场。

代码开源及 Git 插件源安装不需要等待官方插件商店收录；公开商店上架是单独的提交审核流程。本仓库不代表已通过官方审核。

## 源码与开发

```text
.agents/plugins/marketplace.json   插件源目录
plugins/lingguang/                 Codex 插件、技能与辅助脚本
web/                              React + Vinext + Cloudflare D1/R2 网站
docs/DEPLOYMENT.md                 本地开发与部署边界
THIRD_PARTY_NOTICES.md             第三方许可证与素材说明
```

网站源码保留 Sites 构建适配，本地开发及部署详见 [部署说明](docs/DEPLOYMENT.md)。没有内置服务器账号、生产环境密钥或原网站私有 Git 历史。

## 许可与素材

原创代码及通用书卷 SVG 示例按 [MIT](LICENSE) 开源。第三方依赖、字体和识别模型保留各自许可证，见 [说明](THIRD_PARTY_NOTICES.md)。

官方站点的原创角色“妖夭”及专属看板、背景不包含在本开源包，未通过本仓库授予角色或素材使用权。开源演示使用通用书卷插画。社区作者上传的作品和提示词也不因代码开源而自动获得 MIT 授权。

## English

Lingguang is a public AI image-prompt gallery and a Codex plugin. Explore 43 art styles, combine tags, record optional generation models and versions, get local image-style suggestions, and prepare contributions.

Install the Git marketplace using the commands above, restart the host, and ask it to open Lingguang. The plugin prefers an in-app browser panel when supported. It does not inject a permanent native sidebar button or provide an image-generation model.

All default installations use the same public gallery. Self-hosted forks have independent databases. Source code is MIT licensed; dependencies keep their own licenses. The official site's original character artwork and community submissions are excluded from the MIT grant. Publishing to GitHub does not imply approval or listing in the official plugin directory.
