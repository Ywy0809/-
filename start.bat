@echo off
chcp 65001 >nul
echo ========================================
echo   校园跑腿服务平台 - 启动器
echo ========================================
echo.

set NODE_PATH=C:\Users\26648\.workbuddy\binaries\node\versions\20.18.0.installing.112532.__extract_temp__\node-v20.18.0-win-x64
set NODE_EXE=%NODE_PATH%\node.exe

echo [1/3] 启动后端服务 (端口 3000)...
start "CampusRunner-Backend" cmd /k "cd /d %~dp0backend && %NODE_EXE% src/app.js"

timeout /t 2 /nobreak >nul

echo [2/3] 启动前端服务 (端口 5173)...
start "CampusRunner-Frontend" cmd /k "cd /d %~dp0frontend && %NODE_EXE% node_modules\vite\bin\vite.js"

timeout /t 2 /nobreak >nul

echo.
echo ========================================
echo   服务已启动！
echo ========================================
echo.
echo   - 后端 API:  http://localhost:3000
echo   - 前端界面:  http://localhost:5173
echo   - API文档:  http://localhost:3000/api/v1/health
echo.
echo   注意: 需要安装 MySQL 才能正常使用
echo.
pause
