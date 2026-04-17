# Flutter 完整安装指南（Windows）

## 🎮 先玩起来！

在安装Flutter之前，你可以直接玩HTML5版本：

**双击运行：** `open_game.bat`

或者直接双击：`stack-game-new.html`

---

## 📦 第一步：下载 Flutter SDK

### 1. 访问官网下载
https://flutter.dev/docs/get-started/install/windows

### 2. 直接下载链接（推荐）
https://storage.googleapis.com/flutter_infra_release/releases/stable/windows/flutter_windows_3.22.0-stable.zip

---

## 🔧 第二步：解压和配置

### 1. 解压文件
将下载的 `flutter_windows_*.zip` 解压到：
```
C:\flutter
```

（确保文件夹名为 `flutter`，里面有 `bin` 文件夹）

### 2. 配置环境变量

#### 方法 A：通过图形界面（推荐新手）

1. 按 `Win + S` 搜索"环境变量"
2. 点击"编辑系统环境变量"
3. 点击"环境变量"按钮
4. 在"用户变量"或"系统变量"中找到 `Path`，双击编辑
5. 点击"新建"，添加：
   ```
   C:\flutter\bin
   ```
6. 点击"确定"保存所有更改

#### 方法 B：通过 PowerShell（快速）

以管理员身份打开 PowerShell，运行：
```powershell
[Environment]::SetEnvironmentVariable("Path", $env:Path + ";C:\flutter\bin", "User")
```

### 3. 验证安装

**重要：关闭所有 PowerShell 和命令提示符窗口，重新打开一个新的！**

然后运行：
```powershell
flutter --version
```

如果显示版本信息（类似 `Flutter 3.22.0`），说明安装成功！

---

## ✅ 第三步：安装 Visual Studio（必需）

Flutter Windows 桌面开发需要 Visual Studio。

### 1. 下载 Visual Studio Community（免费）
https://visualstudio.microsoft.com/downloads/

### 2. 安装时选择工作负载
在安装程序中，勾选：
- ✅ **"使用 C++ 的桌面开发"** (Desktop development with C++)

在右侧的"安装详情"中，确保勾选：
- ✅ MSVC v143 - VS 2022 C++ x64/x86 生成工具
- ✅ Windows 10 SDK 或 Windows 11 SDK

### 3. 完成安装
点击"安装"，等待完成（可能需要一些时间）。

---

## 🚀 第四步：运行 Flutter 项目

### 1. 启用 Windows 桌面支持
```powershell
flutter config --enable-windows-desktop
```

### 2. 进入项目目录
```powershell
cd c:\Users\xl198\Documents\trae_projects\vb\stack_master_flutter
```

### 3. 初始化 Flutter 项目
```powershell
# 先备份 lib 文件夹
Copy-Item -Recurse lib lib_backup

# 初始化项目（创建 windows/ 等文件夹）
flutter create --org com.stackmaster .

# 恢复我们的代码
Copy-Item -Recurse lib_backup lib -Force
Remove-Item -Recurse lib_backup
```

### 4. 安装依赖
```powershell
flutter pub get
```

### 5. 检查设备
```powershell
flutter devices
```

你应该能看到：
```
Windows (desktop) • windows • windows-x64 • Windows
```

### 6. 运行游戏！
```powershell
flutter run -d windows
```

---

## 📋 常用命令速查

```powershell
# 检查 Flutter 环境
flutter doctor

# 检查 Flutter 环境（详细）
flutter doctor -v

# 查看可用设备
flutter devices

# 运行 Windows 版本
flutter run -d windows

# 构建 Windows 发布版本（exe文件）
flutter build windows --release

# 清理项目
flutter clean

# 重新安装依赖
flutter pub get
```

---

## ❓ 常见问题

### Q: 运行 `flutter doctor` 时提示缺少组件？

A: 根据提示安装缺少的组件，特别是 Visual Studio 和 Windows SDK。

### Q: 提示 "Visual Studio not installed"？

A: 确保安装了 Visual Studio 2022 或更高版本，并且安装了"使用 C++ 的桌面开发"工作负载。

### Q: 构建发布版本后，exe 文件在哪里？

A: 位于：
```
build\windows\x64\runner\Release\stack_master.exe
```

### Q: 如何卸载 Flutter？

A: 删除 `C:\flutter` 文件夹，然后从环境变量 Path 中移除 `C:\flutter\bin`。

---

## 🎯 完成！

按照上面的步骤，你就能：
1. ✅ 先玩HTML5版本（直接打开 `open_game.bat`）
2. ✅ 安装 Flutter SDK
3. ✅ 配置开发环境
4. ✅ 运行 Windows 原生版本！

祝你玩得开心！🎮
