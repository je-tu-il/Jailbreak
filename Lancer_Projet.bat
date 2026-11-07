@echo off
chcp 65001 >nul
title iOS 18 Security Research Lab
echo ====================================================
echo   iOS 18 Security Lab - iPhone 14,2 (24A437/24B119)
echo ====================================================
echo 1. Consulter la feuille de route
echo 2. Verifier les UUIDs CoreGraphics
set /p c="Choix : "
if "%c%"=="1" type "%~dp0Feuille_de_route.txt" | more
if "%c%"=="2" powershell -File "%~dp0verifier_uuid_coregraphics.ps1"
pause
