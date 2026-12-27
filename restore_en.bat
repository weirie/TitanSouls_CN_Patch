@echo off
chcp 65001 >nul
title Titan Souls 还原英文
set "GAME=%~1"
if "%GAME%"=="" set "GAME=D:\Steam\steamapps\common\Titan Souls"
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0restore_en.ps1" -Game "%GAME%"
echo.
echo 已还原为原版英文。
echo.
pause
