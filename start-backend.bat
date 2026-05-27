@echo off
echo ========================================
echo   校园跑腿服务平台 - 后端启动脚本
echo ========================================
echo.

cd /d "%~dp0backend"
echo [1/2] 安装后端依赖...
call ..\node\node.exe npm install --silent
echo [2/2] 启动后端服务...
echo.
echo 后端服务已启动: http://localhost:3000
echo 按 Ctrl+C 停止服务
echo.
call ..\node\node.exe src/app.js
pause
