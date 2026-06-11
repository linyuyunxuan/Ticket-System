@echo off
cd "D:\66\xcl_gongdan" 
rem 1. 安装依赖
call npm install
rem 2. 启动开发服务器
call npm run dev
cmd /k