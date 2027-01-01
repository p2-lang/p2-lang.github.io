@echo off
title Installing P2
echo P2 - Say it. Train it.
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "irm https://p2-lang.github.io/install.ps1 | iex"
echo.
pause
