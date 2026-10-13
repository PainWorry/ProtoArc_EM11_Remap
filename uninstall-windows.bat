@echo off
setlocal EnableDelayedExpansion

title ProtoArc EM11 NL Mouse Remap - 1-Click Windows Uninstaller

echo ============================================================================
echo     ProtoArc EM11 NL Mouse Remap - 1-Click Windows Uninstaller
echo ============================================================================
echo.

set "INSTALL_DIR=%LOCALAPPDATA%\ProtoArc_EM11_Remap"
set "STARTUP_DIR=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup"
set "SHORTCUT_PATH=%STARTUP_DIR%\ProtoArc_EM11_Remap.lnk"

echo [1/3] Terminating running ProtoArc_EM11_Remap processes...
taskkill /F /IM ProtoArc_EM11_Remap.exe >nul 2>&1
echo       Process stopped.

echo.
echo [2/3] Removing Windows Startup autostart shortcut...
if exist "%SHORTCUT_PATH%" (
    del /F /Q "%SHORTCUT_PATH%" >nul 2>&1
    echo       Removed: "%SHORTCUT_PATH%"
) else (
    echo       Startup shortcut was not present.
)

echo.
echo [3/3] Removing installation files from:
echo       "%INSTALL_DIR%"
if exist "%INSTALL_DIR%" (
    rd /S /Q "%INSTALL_DIR%" >nul 2>&1
    echo       Cleaned up installation directory.
) else (
    echo       Installation directory was not present.
)

echo.
echo ============================================================================
echo Uninstallation Complete!
echo ProtoArc EM11 NL Remap has been cleanly removed from Windows autostart.
echo ============================================================================
echo.
timeout /t 3 >nul
exit /b 0