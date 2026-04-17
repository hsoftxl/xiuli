@echo off
chcp 65001 >nul
echo ========================================
echo   堆叠大师 - Flutter 一键运行
echo ========================================
echo.

REM 尝试查找Flutter
echo [1/5] 查找 Flutter...
if exist "C:\flutter\bin\flutter.bat" (
    set FLUTTER_PATH=C:\flutter\bin\flutter.bat
    echo 找到 Flutter: C:\flutter
) else if exist "%USERPROFILE%\flutter\bin\flutter.bat" (
    set FLUTTER_PATH=%USERPROFILE%\flutter\bin\flutter.bat
    echo 找到 Flutter: %USERPROFILE%\flutter
) else (
    echo 未找到 Flutter！
    echo.
    echo 请先安装 Flutter SDK:
    echo 1. 访问 https://flutter.dev/docs/get-started/install/windows
    echo 2. 下载并解压到 C:\flutter
    echo 3. 将 C:\flutter\bin 添加到环境变量 Path
    echo.
    pause
    exit /b 1
)

echo.

REM 检查是否已初始化
echo [2/5] 检查项目...
if not exist "windows" (
    echo 项目未初始化，正在初始化...
    echo.
    if exist "lib_backup" (
        echo lib_backup 已存在，跳过备份
    ) else (
        echo 备份 lib 文件夹...
        xcopy /E /I /Y "lib" "lib_backup" >nul
    )
    
    echo 初始化 Flutter 项目...
    call "%FLUTTER_PATH%" create --org com.stackmaster .
    if errorlevel 1 (
        echo 初始化失败！
        pause
        exit /b 1
    )
    
    echo 恢复代码...
    if exist "lib_backup" (
        rmdir /s /q "lib"
        xcopy /E /I /Y "lib_backup" "lib" >nul
    )
    echo ✓ 项目初始化完成！
) else (
    echo ✓ 项目已初始化
)

echo.

REM 安装依赖
echo [3/5] 安装依赖...
call "%FLUTTER_PATH%" pub get
if errorlevel 1 (
    echo 依赖安装失败，尝试清理...
    call "%FLUTTER_PATH%" clean
    call "%FLUTTER_PATH%" pub get
)
echo ✓ 依赖安装完成！

echo.

REM 检查设备
echo [4/5] 检查可用设备...
call "%FLUTTER_PATH%" devices
echo.

REM 运行游戏
echo [5/5] 启动游戏...
echo ========================================
echo.
call "%FLUTTER_PATH%" run -d windows

echo.
echo 游戏已结束！
pause
