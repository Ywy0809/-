@echo off
chcp 65001 >nul
set PATH=C:\Users\26648\.workbuddy\binaries\node\versions\20.18.0.installing.112532.__extract_temp__\node-v20.18.0-win-x64;%PATH%
echo 开始安装前端依赖...
cd /d C:\Users\26648\Desktop\校园跑腿服务平台\frontend
call npm install
echo.
echo 安装完成！启动前端...
call npm run dev
