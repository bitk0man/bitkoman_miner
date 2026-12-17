@echo off
chcp 65001 >nul
rem ============================================================
rem   bitkoman launcher. Edit settings below. Keep only this
rem   start.bat and bitkoman.exe in the folder.
rem ============================================================
cd /d %~dp0

rem ===================== SETTINGS =====================
set "WALLET=rin1q5gx0mrxj8tmtdf6ft7gqvyu4umm0l34szns30s"
set "WORKER=1000"
set "POOL=eu.rplant.xyz:17148"
set "CHUNK=auto"
set "EXTRA="
rem EXTRA examples: --no-tls   --devices 0,1   --batch 32768   --hpg 8
rem ===================================================

if not exist bitkoman.exe goto noexe

bitkoman.exe --wallet %WALLET% --worker %WORKER% --pool %POOL% --chunk %CHUNK% %EXTRA%
echo.
echo miner stopped
pause
exit /b 0

:noexe
echo [!] bitkoman.exe not found in this folder. Put the exe here first.
pause
exit /b 1
