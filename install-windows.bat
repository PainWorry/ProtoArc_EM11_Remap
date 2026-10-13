@echo off
setlocal EnableDelayedExpansion

title ProtoArc EM11 NL Mouse Remap - 1-Click Windows Installer

echo ============================================================================
echo      ProtoArc EM11 NL Mouse Remap - 1-Click Windows Installer
echo ============================================================================
echo.

set "SCRIPT_DIR=%~dp0"
set "SRC_EXE=%SCRIPT_DIR%ProtoArc_EM11_Remap.exe"
set "INSTALL_DIR=%LOCALAPPDATA%\ProtoArc_EM11_Remap"
set "DEST_EXE=%INSTALL_DIR%\ProtoArc_EM11_Remap.exe"
set "STARTUP_DIR=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup"
set "SHORTCUT_PATH=%STARTUP_DIR%\ProtoArc_EM11_Remap.lnk"

if not exist "%SRC_EXE%" (
    echo [ERROR] Source executable not found at:
    echo         "%SRC_EXE%"
    echo.
    echo Please ensure ProtoArc_EM11_Remap.exe is in the same folder as this script.
    echo.
    pause
    exit /b 1
)

echo [1/4] Creating installation directory at:
echo       "%INSTALL_DIR%"
if not exist "%INSTALL_DIR%" mkdir "%INSTALL_DIR%"

echo.
echo [2/4] Deploying executable...
copy /Y "%SRC_EXE%" "%DEST_EXE%" >nul
if errorlevel 1 (
    echo [ERROR] Failed to copy executable to destination directory.
    pause
    exit /b 1
)
echo       Installed successfully to "%DEST_EXE%"

echo.
echo [3/4] Registering Windows Startup autostart shortcut...
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
    "$wsh = New-Object -ComObject WScript.Shell; " ^
    "$sc = $wsh.CreateShortcut('%SHORTCUT_PATH%'); " ^
    "$sc.TargetPath = '%DEST_EXE%'; " ^
    "$sc.WorkingDirectory = '%INSTALL_DIR%'; " ^
    "$sc.Description = 'ProtoArc EM11 NL Mouse Remap (Front=Copy, Back=Paste)'; " ^
    "$sc.Save()"

if exist "%SHORTCUT_PATH%" (
    echo       Startup shortcut created: "%SHORTCUT_PATH%"
) else (
    echo [WARN] Could not verify startup shortcut creation.
)

echo.
echo [4/4] Launching ProtoArc EM11 NL Remap...
start "" "%DEST_EXE%"

echo.
echo ============================================================================
echo Installation Complete!
echo The mouse remap will now autostart automatically whenever Windows boots up.
echo - Front Thumb Button (XButton2) = Copy  (Ctrl + C)
echo - Back Thumb Button  (XButton1) = Paste (Ctrl + V)
echo ============================================================================
echo.
timeout /t 3 >nul
exit /b 0