@echo off
chcp 65001 >nul
title Titan Souls 简体中文补丁 - 安装
set "GAME=%~1"
if "%GAME%"=="" set "GAME=D:\Steam\steamapps\common\Titan Souls"
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0apply_cn.ps1" -Game "%GAME%"
echo.
echo 安装完成！请启动游戏（语言设置已自动切换为 CHINESE）。
echo 如果提示未找到游戏目录，请把本文件拖到游戏目录（TITAN.exe 所在文件夹）上执行。
echo.
pause
