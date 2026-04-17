# 🚀 快速开始

## 方法一：使用自动化脚本（推荐）

如果你已经安装了 Flutter，直接运行：

```powershell
cd stack_master_flutter
.\setup_and_run.ps1
```

这个脚本会自动：
- ✓ 检查 Flutter 环境
- ✓ 初始化完整的 Flutter 项目
- ✓ 安装依赖
- ✓ 启动游戏

---

## 方法二：手动设置

### 第一步：安装 Flutter（如果还没装）

1. 下载 Flutter SDK: https://flutter.dev/docs/get-started/install/windows
2. 解压到 `C:\flutter`
3. 添加 `C:\flutter\bin` 到环境变量 Path
4. 打开新的 PowerShell，运行：
   ```powershell
   flutter --version
   ```

### 第二步：准备项目

```powershell
cd stack_master_flutter

# 1. 备份 lib 文件夹
Copy-Item -Recurse lib lib_backup

# 2. 初始化 Flutter 项目（创建 windows/ 等文件夹）
flutter create --org com.stackmaster .

# 3. 恢复我们的代码
Copy-Item -Recurse lib_backup lib -Force
Remove-Item -Recurse lib_backup

# 4. 安装依赖
flutter pub get
```

### 第三步：运行！

```powershell
flutter run -d windows
```

---

## 常见问题

### ❌ 提示 "flutter 不是内部或外部命令"

**原因**：Flutter 没有安装或没有添加到环境变量

**解决**：
1. 下载并安装 Flutter SDK
2. 将 `C:\flutter\bin` 添加到系统环境变量 Path
3. **重新打开** PowerShell 窗口

### ❌ 运行时缺少 windows/ 文件夹

**解决**：运行 `flutter create .` 初始化项目

### ❌ 依赖安装失败

**解决**：
```powershell
flutter clean
flutter pub get
```

---

## 需要更多帮助？

查看详细文档：
- 📖 [WINDOWS_SETUP.md](./WINDOWS_SETUP.md) - 完整的 Windows 设置指南
- 📖 [README.md](./README.md) - 项目介绍

祝你玩得开心！🎮
