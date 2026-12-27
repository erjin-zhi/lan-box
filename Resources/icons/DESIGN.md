# 投篮 LanBox 图标

把文件投进局域网（LAN）。浅色底上的蓝色折角文件带着白色无线信号，沿两道弧线落进橙色篮筐。橙色前沿遮住纸张下端，交叉的蓝色网线让篮筐在小尺寸下也能辨认。

## 图稿和使用位置

- [主图](../web/logo.svg) 使用 128 × 128 网格，供 Dock、Mac 窗口、扫码面板和网页页头使用。
- [小图](../web/favicon.svg) 使用 32 × 32 网格。16 和 32 px 的 macOS 图标、浏览器标签页使用这一版。它放大了折角和信号，保留一道轨迹，简化了篮网。
- [菜单栏](../../Sources/LanBox/Support/BoxStatusIcon.swift) 使用 22 pt 单色模板。面板收起时文件为空心，打开共享面板或出现投放区时文件变成实心，左侧出现两条轨迹。系统负责适配菜单栏的深浅色。
- [拖放面板](../../Sources/LanBox/Views/MenuBarDropView.swift) 以 SwiftUI 分层绘制。拖入时文件对准篮筐，松手时文件落入篮网。启用「减少动态效果」时立即切换状态。

## 导出与检查

在项目根目录执行以下命令。

```sh
swift scripts/make-icon.swift build/icon
cp build/icon/AppIcon.png Resources/icons/AppIcon-preview.png
./scripts/build-app.sh release universal
```

构建脚本将 16 至 1024 px 的图标编入 ICNS。macOS 图标四周留约 9.8% 的空间给系统布局和阴影，小尺寸向整像素对齐。180 px 的网页主屏图标去掉描边和圆角，保留不透明的浅色满版背景，由系统裁切。

菜单栏的两份 SVG 对应 `BoxStatusIcon.svg(open:)`，PNG 预览是 22 和 44 px 的透明底导出。可用 [preview.html](preview.html) 检查两种状态及深浅色效果。历史文件 `AppIcon-source.png` 不参与构建。
