# 堆叠大师 - Flutter 游戏启动脚本
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  堆叠大师 - Flutter 一键运行" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# 函数：查找 Flutter
function Find-Flutter {
    $possiblePaths = @(
        "C:\flutter\bin\flutter.bat",
        "$env:USERPROFILE\flutter\bin\flutter.bat",
        "C:\src\flutter\bin\flutter.bat",
        "$env:USERPROFILE\Downloads\flutter\bin\flutter.bat"
    )
    
    foreach ($path in $possiblePaths) {
        if (Test-Path $path) {
            return $path
        }
    }
    
    # 尝试从 PATH 找
    try {
        $flutterCmd = Get-Command flutter -ErrorAction SilentlyContinue
        if ($flutterCmd) {
            return $flutterCmd.Source
        }
    } catch {
        return $null
    }
    
    return $null
}

# 步骤1：查找 Flutter
Write-Host "[1/5] 查找 Flutter..." -ForegroundColor Yellow
$flutterPath = Find-Flutter

if (-not $flutterPath) {
    Write-Host "✗ 未找到 Flutter" -ForegroundColor Red
    Write-Host ""
    Write-Host "请先安装 Flutter SDK:" -ForegroundColor Yellow
    Write-Host "1. 访问 https://flutter.dev/docs/get-started/install/windows"
    Write-Host "2. 下载并解压到 C:\flutter"
    Write-Host "3. 将 C:\flutter\bin 添加到环境变量 Path"
    Write-Host ""
    Read-Host "按回车键退出"
    exit 1
}

Write-Host "✓ 找到 Flutter: $flutterPath" -ForegroundColor Green

# 获取 Flutter 命令（去掉 .bat 扩展名）
if ($flutterPath -match "\.bat$") {
    $flutterCmd = $flutterPath -replace "\.bat$", ""
} else {
    $flutterCmd = $flutterPath
}

Write-Host ""

# 步骤2：检查并初始化项目
Write-Host "[2/5] 检查项目..." -ForegroundColor Yellow

if (-not (Test-Path "windows")) {
    Write-Host "项目未初始化，正在初始化..." -ForegroundColor Yellow
    
    # 备份 lib
    if (Test-Path "lib_backup") {
        Write-Host "lib_backup 已存在" -ForegroundColor Gray
    } else {
        Write-Host "备份 lib 文件夹..." -ForegroundColor Yellow
        Copy-Item -Recurse -Path "lib" -Destination "lib_backup" -Force
    }
    
    Write-Host "初始化 Flutter 项目..." -ForegroundColor Yellow
    & $flutterCmd create --org com.stackmaster .
    if ($LASTEXITCODE -ne 0) {
        Write-Host "✗ 初始化失败" -ForegroundColor Red
        Read-Host "按回车键退出"
        exit 1
    }
    
    # 恢复 lib
    Write-Host "恢复代码..." -ForegroundColor Yellow
    if (Test-Path "lib_backup") {
        Remove-Item -Recurse -Force "lib"
        Copy-Item -Recurse -Path "lib_backup" "lib" -Force
    }
    
    Write-Host "✓ 项目初始化完成！" -ForegroundColor Green
} else {
    Write-Host "✓ 项目已初始化" -ForegroundColor Green
}

Write-Host ""

# 步骤3：安装依赖
Write-Host "[3/5] 安装依赖..." -ForegroundColor Yellow
& $flutterCmd pub get
if ($LASTEXITCODE -ne 0) {
    Write-Host "依赖安装失败，尝试清理..." -ForegroundColor Yellow
    & $flutterCmd clean
    & $flutterCmd pub get
}
Write-Host "✓ 依赖安装完成！" -ForegroundColor Green

Write-Host ""

# 步骤4：检查设备
Write-Host "[4/5] 检查可用设备..." -ForegroundColor Yellow
& $flutterCmd devices
Write-Host ""

# 步骤5：运行游戏
Write-Host "[5/5] 启动游戏..." -ForegroundColor Yellow
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
& $flutterCmd run -d windows

Write-Host ""
Write-Host "游戏已结束！" -ForegroundColor Cyan
Read-Host "按回车键退出"
