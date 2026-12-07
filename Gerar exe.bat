@echo off
title Gerar LFSBRinsimAC.exe
cd /d "%~dp0"
set PY=py -3
where py >nul 2>nul
if errorlevel 1 set PY=python
echo Instalando o que precisa (so na primeira vez)...
%PY% -m pip install --upgrade pyinstaller pywebview
if errorlevel 1 goto erro
set ICONE=
if exist LFSBRinsimAC.ico set ICONE=--icon LFSBRinsimAC.ico
%PY% -m PyInstaller --noconfirm --onefile --windowed --name LFSBRinsimAC %ICONE% LFSBRinsimAC.py
if errorlevel 1 goto erro
copy /y dist\LFSBRinsimAC.exe LFSBRinsimAC.exe >nul
echo.
echo Pronto! O LFSBRinsimAC.exe esta nesta pasta.
echo Deixe o configuracao.ini e o tempos_lfs.json junto com ele.
goto fim
:erro
echo.
echo Deu erro. Confira se o Python esta instalado e se tem internet.
:fim
pause
