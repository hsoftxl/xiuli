# 堆叠大师 - Windows 设置和运行脚本
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  堆叠大师 - Flutter 项目设置" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# 检查 Flutter 是否已安装
Write-Host "[1/6] 检查 Flutter 安装..." -ForegroundColor Yellow
try {
    $flutterVersion = flutter --version 2>$null
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✓ Flutter 已安装" -ForegroundColor Green
        flutter --version
    } else {
        Write-Host "✗ Flutter 未找到" -ForegroundColor Red
        Write-Host ""
        Write-Host "请先安装 Flutter SDK:" -ForegroundColor Yellow
        Write-Host "1. 访问 https://flutter.dev/docs/get-started/install/windows"
        Write-Host "2. 下载并解压到 C:\flutter"
        Write-Host "3. 将 C:\flutter\bin 添加到系统环境变量 Path"
        Write-Host "4. 重新打开 PowerShell 并再次运行此脚本"
        Write-Host ""
        Read-Host "按回车键退出"
        exit 1
    }
} catch {
    Write-Host "✗ Flutter 未找到" -ForegroundColor Red
    Write-Host ""
    Write-Host "请先安装 Flutter SDK:" -ForegroundColor Yellow
    Write-Host "1. 访问 https://flutter.dev/docs/get-started/install/windows"
    Write-Host "2. 下载并解压到 C:\flutter"
    Write-Host "3. 将 C:\flutter\bin 添加到系统环境变量 Path"
    Write-Host "4. 重新打开 PowerShell 并再次运行此脚本"
    Write-Host ""
    Read-Host "按回车键退出"
    exit 1
}

Write-Host ""

# 检查 Windows 桌面支持
Write-Host "[2/6] 检查 Windows 桌面支持..." -ForegroundColor Yellow
flutter config | Select-String "enable-windows-desktop" | Out-Null
if ($LASTEXITCODE -ne 0) {
    Write-Host "启用 Windows 桌面支持..." -ForegroundColor Yellow
    flutter config --enable-windows-desktop
    Write-Host "✓ Windows 桌面支持已启用" -ForegroundColor Green
} else {
    Write-Host "✓ Windows 桌面支持已启用" -ForegroundColor Green
}

Write-Host ""

# 备份 lib 文件夹
Write-Host "[3/6] 备份现有代码..." -ForegroundColor Yellow
$backupExists = Test-Path "lib_backup"
if ($backupExists) {
    Write-Host "移除旧备份..." -ForegroundColor Yellow
    Remove-Item -Recurse -Force "lib_backup"
}
Copy-Item -Recurse "lib" "lib_backup"
Write-Host "✓ 已备份到 lib_backup/" -ForegroundColor Green

Write-Host ""

# 初始化 Flutter 项目
Write-Host "[4/6] 初始化 Flutter 项目..." -ForegroundColor Yellow
Write-Host "这会创建完整的平台文件夹（windows/、android/ 等）" -ForegroundColor Gray
$pubspecBackup = "pubspec.yaml.backup"
Copy-Item "pubspec.yaml" $pubspecBackup
flutter create --org com.stackmaster .
Write-Host "✓ Flutter 项目初始化完成" -ForegroundColor Green

# 恢复 pubspec.yaml
Write-Host "恢复 pubspec.yaml..." -ForegroundColor Yellow
Copy-Item $pubspecBackup "pubspec.yaml" -Force
Remove-Item $pubspecBackup
Write-Host "✓ pubspec.yaml 已恢复" -ForegroundColor Green

# 恢复 lib 文件夹
Write-Host "恢复 lib 文件夹..." -ForegroundColor Yellow
Remove-Item -Recurse -Force "lib"
Copy-Item -Recurse "lib_backup" "lib"
Write-Host "✓ lib 文件夹已恢复" -ForegroundColor Green

Write-Host ""

# 安装依赖
Write-Host "[5/6] 安装项目依赖..." -ForegroundColor Yellow
flutter pub get
if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ 依赖安装成功" -ForegroundColor Green
} else {
    Write-Host "✗ 依赖安装失败" -ForegroundColor Red
    Read-Host "按回车键退出"
    exit 1
}

Write-Host ""

# 检查可用设备
Write-Host "[6/6] 检查可用设备..." -ForegroundColor Yellow
$devices = flutter devices
Write-Host $devices
Write-Host ""

# 询问是否运行
$choice = Read-Host "是否现在运行 Windows 版本？(Y/N)"
if ($choice -eq "Y" -or $choice -eq "y") {
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host "  启动游戏..." -ForegroundColor Cyan
    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host ""
    flutter run -d windows
} else {
    Write-Host ""
    Write-Host "设置完成！你可以稍后运行：" -ForegroundColor Green
    Write-Host "  flutter run -d windows" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "或者查看 WINDOWS_SETUP.md 获取更多帮助" -ForegroundColor Yellow
    Write-Host ""
}
