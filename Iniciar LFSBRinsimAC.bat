@echo off
title LFSBRinsimAC
cd /d "%~dp0"
where py >nul 2>nul && (py -3 LFSBRinsimAC.py & goto fim)
python LFSBRinsimAC.py
:fim
pause
