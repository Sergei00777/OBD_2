@echo off
cd /d "%~dp0"
if exist ".venv\Scripts\python.exe" (set PY=.venv\Scripts\python.exe) else (set PY=python)

echo ============================================================
echo   Building Avtobroker.exe
echo   Takes 2-5 minutes. Internet needed (installs tools).
echo ============================================================
echo.

echo [1/2] Installing build tools (pyinstaller)...
%PY% -m pip install -q --upgrade pyinstaller flask pyserial reportlab
if errorlevel 1 goto failinstall

echo [2/2] Building .exe (do not close this window)...
%PY% -m PyInstaller --noconfirm --clean --onefile ^
  --name "Avtobroker" ^
  --icon "app.ico" ^
  --add-data "templates;templates" ^
  --add-data "vehicles.json;." ^
  --add-data "app.ico;." ^
  --collect-all reportlab ^
  --hidden-import serial.tools.list_ports ^
  --hidden-import doip --hidden-import dtc_db --hidden-import simulator ^
  --hidden-import report_pdf --hidden-import usb_scan ^
  app.py
if errorlevel 1 goto failbuild

echo.
echo ============================================================
echo   DONE!   File:  dist\Avtobroker.exe
echo.
echo   1. Copy dist\Avtobroker.exe anywhere and double-click it.
echo   2. Next to the exe you will see vehicles.json and a
echo      reports folder - these hold your cars and reports.
echo   3. You can rename the file, e.g. to Avtobroker.exe.
echo ============================================================
pause
exit /b 0

:failinstall
echo.
echo INSTALL FAILED. Check internet and run build.bat again.
pause
exit /b 1

:failbuild
echo.
echo BUILD FAILED. See the messages above and send them to me.
pause
exit /b 1
