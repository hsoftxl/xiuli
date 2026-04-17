# Windows 版运行指南

## 第一步：安装 Flutter SDK

### 1. 下载 Flutter

访问 Flutter 官网下载 Windows 版本：
https://flutter.dev/docs/get-started/install/windows

或者直接下载：
https://storage.googleapis.com/flutter_infra_release/releases/stable/windows/flutter_windows_3.19.0-stable.zip

### 2. 解压 Flutter

将下载的压缩包解压到你想要的位置，例如：
```
C:\flutter
```

### 3. 配置环境变量

1. 右键点击"此电脑" → "属性" → "高级系统设置" → "环境变量"
2. 在"用户变量"或"系统变量"中找到 `Path`，点击"编辑"
3. 点击"新建"，添加：
   ```
   C:\flutter\bin
   ```
4. 点击"确定"保存所有更改

### 4. 验证安装

打开新的命令提示符或 PowerShell 窗口，运行：
```bash
flutter --version
```

如果显示版本信息，说明安装成功！

## 第二步：安装 Windows 桌面开发工具

### 1. 运行 Flutter 诊断

```bash
flutter doctor
```

这会检查你的开发环境，并告诉你需要安装什么。

### 2. 安装 Visual Studio（必需）

Flutter Windows 桌面开发需要 Visual Studio 2022 或更高版本（免费的 Community 版本即可）。

1. 下载 Visual Studio Community：
   https://visualstudio.microsoft.com/downloads/

2. 安装时，选择 **"使用 C++ 的桌面开发"** 工作负载
3. 确保勾选以下组件：
   - MSVC v143 - VS 2022 C++ x64/x86 生成工具
   - Windows 10 SDK（或 Windows 11 SDK）

### 3. 启用 Windows 桌面支持

```bash
flutter config --enable-windows-desktop
```

## 第三步：运行项目

### 1. 进入项目目录

```bash
cd c:\Users\xl198\Documents\trae_projects\vb\stack_master_flutter
```

### 2. 初始化 Flutter 项目（重要！）

由于我们只创建了部分文件，需要先初始化完整的 Flutter 项目结构：

```bash
# 删除我们创建的文件，然后重新创建标准项目（先备份！）
# 或者，先备份 lib 文件夹，然后运行：

flutter create .
```

这会自动创建所有必需的平台文件夹（android/、ios/、windows/、linux/、macos/、web/）。

### 3. 恢复我们的代码

将我们创建的 `lib/` 文件夹内容复制到项目中，替换自动生成的文件。

### 4. 安装依赖

```bash
flutter pub get
```

### 5. 检查可用设备

```bash
flutter devices
```

你应该能看到 Windows (desktop) 设备。

### 6. 运行 Windows 版本！

```bash
flutter run -d windows
```

## 快速命令参考

```bash
# 检查 Flutter 环境
flutter doctor

# 启用 Windows 桌面支持
flutter config --enable-windows-desktop

# 查看可用设备
flutter devices

# 运行 Windows 版本
flutter run -d windows

# 构建 Windows 发布版本
flutter build windows --release

# 清理构建
flutter clean
```

## 常见问题

### Q: `flutter create .` 命令会覆盖我的代码吗？

A: 会的！所以在运行之前，请先备份你的 `lib/` 文件夹。

### Q: 我已经有 Visual Studio 了，还需要重装吗？

A: 不需要，但需要确保安装了"使用 C++ 的桌面开发"工作负载。你可以打开 Visual Studio Installer 来修改。

### Q: 如何构建可执行文件？

A: 运行 `flutter build windows --release`，生成的 exe 文件位于：
`build/windows/x64/runner/Release/`

### Q: 项目运行时出现依赖错误？

A: 运行 `flutter clean` 然后 `flutter pub get` 重新安装依赖。

## 需要帮助？

如果遇到问题，可以运行：
```bash
flutter doctor -v
```

这会给出详细的诊断信息，帮助你找出问题所在。

祝你玩得开心！🎮
