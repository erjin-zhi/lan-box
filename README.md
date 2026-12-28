<p align="center">
  <img src="Resources/web/logo.svg" width="100" height="100" alt="蓝色文件带着无线信号落进橙色篮筐">
</p>

<h1 align="center">投篮 ToLAN</h1>

<p align="center"><strong>把文件投进局域网（LAN），手机扫码就能接住。</strong></p>

<p align="center">
  把文件拖进 Mac 菜单栏下的篮筐，同一网络的手机、平板和电脑就能用浏览器收发文件。<br>
  无需注册账号，文件直接在设备之间传输。
</p>

<p align="center">
  <a href="https://github.com/erjin-zhi/tolan/releases/latest"><img src="https://img.shields.io/badge/下载-最新版本-007AFF?style=flat-square" alt="下载最新版本"></a>
  <img src="https://img.shields.io/badge/macOS-26%2B-555555?style=flat-square&logo=apple&logoColor=white" alt="macOS 26 或更高版本">
  <img src="https://img.shields.io/badge/Apple_Silicon_%26_Intel-Universal-555555?style=flat-square" alt="Apple Silicon 与 Intel 通用版">
</p>

<p align="center">
  <a href="#快捷安装">快捷安装</a> ·
  <a href="#功能">功能</a> ·
  <a href="#界面预览">界面预览</a> ·
  <a href="#使用与说明">使用与说明</a> ·
  <a href="https://github.com/erjin-zhi/tolan/issues">反馈问题</a>
</p>

## 快捷安装

推荐使用 [Homebrew](https://github.com/erjin-zhi/homebrew-tap) 一键安装（会自动解除首次打开的系统隔离拦截）：

```bash
brew tap erjin-zhi/tap
brew trust --cask erjin-zhi/tap/tolan # Homebrew 7+ 首次需要
brew install --cask erjin-zhi/tap/tolan
```

也可以前往 [GitHub Releases](https://github.com/erjin-zhi/tolan/releases/latest) 手动下载 `macOS-universal.zip`（支持 Apple Silicon 与 Intel，需 macOS 26+），解压后将 `ToLAN.app` 拖入「应用程序」。

<p align="center">
  <img src="docs/images/mac-main.png" width="980" alt="ToLAN Mac 主窗口：左侧为共享地址、二维码和在线设备，右侧为共享文件列表">
</p>

### 已经安装过 LanBox 或 ToLAN？

从 v1.1.2 起，LanBox 更名为 **投篮 ToLAN**。v1.1.3 起，应用直接从新仓库检查更新。旧版的更新链接会自动跳转，原有共享设置、访问码和共享目录保持不变。请沿用原来的安装方式升级，避免同时保留两份应用。

- **Homebrew** 用户请先运行以下命令。原配方 `lan-box` 已迁移至 `tolan`。

  ```bash
  brew update
  brew trust --cask erjin-zhi/tap/tolan # Homebrew 7+ 首次需要
  brew upgrade --cask --greedy erjin-zhi/tap/tolan
  ```

- **应用内更新** 用户可在 v1.1.0 及以上版本中点击「检查更新…」。更新后原路径可能仍为 `LanBox.app`，可在「关于 ToLAN」确认版本。
- **手动更新** 请先完成传输、保存临时文件并退出旧版。将旧版应用移出「应用程序」，再放入新版 `ToLAN.app`。无需删除偏好设置或共享目录。

## 功能

| | 能做什么 |
| --- | --- |
| **拖入即共享** | 把文件拖近菜单栏图标，移到弹出的篮筐上松手即可共享。也支持拖到主窗口、Dock 图标或点击选择文件。默认以替身共享，无需先复制一份。 |
| **扫码就能连接** | 手机扫码，或在另一台电脑上打开共享链接。默认启用 6 位访问码，二维码和拷贝链接已包含访问码。 |
| **双向传文件** | 访客可以下载 Mac 上的文件，也能把文件上传回来。电脑浏览器还支持拖入整个文件夹。 |
| **粘贴也能分享** | 在 Mac 窗口或电脑网页中粘贴文件、截图或文字；文字自动保存为 TXT。 |
| **先看再下载** | 网页支持图片预览，以及浏览器可播放的音视频、PDF 和纯文本。文件夹和 App 文件包自动打包成 ZIP 下载。 |
| **传输看得见** | 查看在线设备、正在访问的内容，以及传输进度、速度和剩余时间；可停止传输、阻止设备访问或关闭上传。 |
| **随手开，随手收** | 菜单栏面板与独立主窗口都能使用，支持登录时启动、新设备和收到文件通知，也可选择固定的共享文件夹。 |
| **应用内更新** | 自动检查新版本，确认后下载安装；也可以随时手动检查，并在设置中关闭自动检查。 |

## 界面预览

<p align="center">
  <img src="docs/images/browser-mobile.png" width="320" alt="手机浏览器中的 ToLAN，可查看连接设备、下载文件并上传到 Mac">
</p>

<p align="center">手机扫码打开网页，即可查看共享文件、下载或上传。</p>

<details>
  <summary>查看电脑浏览器界面</summary>
  <br>
  <img src="docs/images/browser-desktop.png" width="980" alt="电脑浏览器中的 ToLAN 文件列表和设备连接状态">
</details>

截图使用演示文件、地址和设备数据，手机视图由浏览器模拟。

## 使用与说明

1. 通过上方 [Homebrew 命令](#快捷安装)一键安装，或前往 **[Releases 下载最新版](https://github.com/erjin-zhi/tolan/releases/latest)**，下载 `macOS-universal.zip` 解压后将 `ToLAN.app` 拖入「应用程序」。需要 **macOS 26 或更高版本**，同时支持 Apple Silicon 和 Intel。
2. 打开 ToLAN，允许系统提示的局域网访问与传入连接，把需要共享的文件拖进窗口。
3. 让另一台设备连接同一网络，扫描二维码或打开拷贝的链接。点击文件可预览或下载，点击「上传到 Mac」可把文件传回来。

> [!NOTE]
> 当前版本尚未经过 Apple 公证。如果 macOS 拦截首次打开，请确认下载来源后，前往「系统设置 → 隐私与安全性」选择「仍要打开」。

### 保持更新

从 **v1.1.0** 起，ToLAN 会自动检查更新，发现新版本后提示下载安装。也可以在应用菜单或齿轮设置中点击「检查更新…」，并通过「自动检查更新」开关调整偏好。

更新检查通过 HTTPS 访问 GitHub，不会上传共享文件；更新信息和安装包均经过签名验证。安装重启时，会提醒处理正在进行的传输和临时收到的文件。

**v1.0.0 用户需要先从 Releases 手动安装一次新版本**，之后即可在应用内更新。

### 文件放在哪里？

- **从 Mac 拖入的文件**：默认只创建替身，不复制原文件；移除替身不会删除原文件。也可在设置中切换为「拷贝一份」。原文件移动或删除后，需要重新加入共享。
- **其他设备上传的文件**：保存在当前共享文件夹。上传不会通过替身写入原始文件夹。
- **临时收到的文件**：默认使用临时共享文件夹，退出时会提醒移到「下载」。重要文件请及时保存，也可在面板底部选择一个固定文件夹。

### 连接与访问

ToLAN 面向同一局域网使用，文件直接在设备间传输。当前连接使用 HTTP，适合可信的家庭或办公网络。共享链接和二维码包含访问码，请只发给需要访问的人；更换访问码后，已连接设备需要重新验证。

如果另一台设备打不开网页，请检查双方是否在同一网络、Mac 是否仍在共享，以及防火墙是否允许 ToLAN 接收连接。访客 Wi-Fi 或开启设备隔离的网络可能无法互相访问。

自动更新由 [Sparkle](https://sparkle-project.org/) 提供。
