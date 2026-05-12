@echo off
chcp 65001 > nul
title 文昌公仔戏 - 环境检查

echo ========================================
echo       文昌公仔戏 - 环境检查工具
echo ========================================
echo.

echo 正在检查运行环境...
echo.

:: 检查 Node.js 是否安装（多种方式）
set NODE_PATH=
where node >nul 2>nul
if %errorlevel% equ 0 (
    set NODE_PATH=node
    echo [检查1/2] 检查 Node.js 环境...
    echo [OK] Node.js 环境正常 (通过 PATH 找到)
) else (
    :: 检查常见安装路径
    echo [检查1/2] 检查 Node.js 环境...
    if exist "C:\Program Files\nodejs\node.exe" (
        set NODE_PATH="C:\Program Files\nodejs\node.exe"
        echo [OK] Node.js 环境正常 (路径: C:\Program Files\nodejs\)
    ) else if exist "C:\Program Files (x86)\nodejs\node.exe" (
        set NODE_PATH="C:\Program Files (x86)\nodejs\node.exe"
        echo [OK] Node.js 环境正常 (路径: C:\Program Files (x86)\nodejs\)
    ) else if exist "D:\Nodejs\node.exe" (
        set NODE_PATH="D:\Nodejs\node.exe"
        echo [OK] Node.js 环境正常 (路径: D:\Nodejs\)
    ) else if exist "D:\nodejs\node.exe" (
        set NODE_PATH="D:\nodejs\node.exe"
        echo [OK] Node.js 环境正常 (路径: D:\nodejs\)
    ) else (
        echo.
        echo *** 重要提醒 ***
        echo 未检测到 Node.js 环境！
        echo.
        echo 解决方案:
        echo 1. 请访问 https://nodejs.org/zh-cn/ 下载 Node.js
        echo 2. 建议下载 LTS 版本（长期支持版）
        echo 3. 下载后双击安装包进行安装
        echo 4. 安装完成后重启电脑
        echo 5. 再次运行此脚本
        echo.
        echo 安装注意事项:
        echo - 安装过程中保持默认设置即可
        echo - 安装完成后可以在命令提示符中输入 node --version 验证
        echo - 常见安装路径: C:\Program Files\nodejs\ 或 D:\Nodejs\
        echo.
        echo 按任意键退出...
        pause >nul
        exit /b 1
    )
)

:: 显示 Node.js 版本
for /f "delims=" %%i in ('%NODE_PATH% --version 2^>nul') do set NODE_VERSION=%%i
echo Node.js 版本: %NODE_VERSION%

echo.
echo [检查2/2] 检查项目文件...
if not exist "server.js" (
    echo.
    echo *** 错误 ***
    echo 未找到 server.js 文件！
    echo 请确保此脚本与 server.js 文件在同一目录下
    echo 当前目录: %cd%
    echo.
    echo 按任意键退出...
    pause >nul
    exit /b 1
)
echo [OK] 项目文件完整

echo.
echo ========================================
echo 环境检查完成！一切正常。
echo ========================================
echo.
echo 现在可以运行完整的启动脚本了。
echo 请双击 "启动服务器.bat" 来启动网站服务器。
echo.
echo 按任意键退出...
pause >nul