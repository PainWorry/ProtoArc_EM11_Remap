# ProtoArc EM11 NL Mouse Remap Setup Guide

Cross-platform remapping utility and setup guide for the **ProtoArc EM11 NL** ergonomic mouse to map side action buttons as **Copy** and **Paste**.

* **Front action button** (`XButton2` / Mouse Button 9) $\rightarrow$ **Copy** (`Ctrl + C` / `Ctrl + Shift + C` in terminals)
* **Back action button** (`XButton1` / Mouse Button 8) $\rightarrow$ **Paste** (`Ctrl + V` / `Ctrl + Shift + V` in terminals)

---

## 🐧 Linux Setup (Linux Mint / Ubuntu / Debian / X11)

On Linux, Windows `.exe` driver hooks cannot intercept host X11 mouse events. This repository includes a native, zero-overhead background service (`protoarc-remap`) using `python3-xlib`.

### 1-Line Installation & Autostart

Run the installer directly from the repository folder:

```bash
git clone https://github.com/PainWorry/ProtoArc_EM11_Remap.git
cd ProtoArc_EM11_Remap
./install-linux.sh
```

This will:
1. Ensure the required dependency (`python3-xlib`) is present.
2. Install the daemon executable to `~/.local/bin/protoarc-remap`.
3. Configure the Linux Mint / Cinnamon startup entry at `~/.config/autostart/protoarc-remap.desktop`.
4. Install and enable the **systemd user service** (`protoarc-remap.service`) for bulletproof startup and auto-recovery.
5. Launch the background daemon immediately.

### Management Commands

```bash
# Check service status via systemd
systemctl --user status protoarc-remap

# Or check status via CLI
protoarc-remap --status

# Interactive test mode (see live button clicks and simulated keypresses)
protoarc-remap --test

# Swap actions (Front = Paste, Back = Copy)
protoarc-remap --swap --daemon

# Stop background service
systemctl --user stop protoarc-remap

# Restart background daemon
systemctl --user restart protoarc-remap
```

### Uninstallation

```bash
./uninstall-linux.sh
```

---

## 🪟 Windows Setup (Portable & AutoHotkey v2)

### 1-Click Installation & Autostart (Recommended)

No AutoHotkey installation is required. The repository includes a pre-compiled standalone binary `ProtoArc_EM11_Remap.exe`.

1. Clone or download this repository:
   ```cmd
   git clone https://github.com/PainWorry/ProtoArc_EM11_Remap.git
   cd ProtoArc_EM11_Remap
   ```
2. Double-click **`install-windows.bat`** (or execute `.\install-windows.bat`).

This will automatically:
1. Deploy `ProtoArc_EM11_Remap.exe` to a permanent location at `%LOCALAPPDATA%\ProtoArc_EM11_Remap\`.
2. Configure the Windows Startup shortcut (`shell:startup`) so it autostarts on every Windows boot.
3. Launch the remap process immediately in the background.

### 1-Click Uninstallation

Double-click **`uninstall-windows.bat`** to stop the background process, remove the Windows Startup shortcut, and clean up deployed files.

---

### Advanced / Custom Rebuild (Compiling from Source)

If you wish to customize the hotkey definitions or recompile the `.ahk` script yourself:

#### 1. Install AutoHotkey v2 & Ahk2Exe Compiler

Open **PowerShell** and execute:

```powershell
# 1. Install AutoHotkey v2 via winget
winget install --id AutoHotkey.AutoHotkey -e --accept-package-agreements --accept-source-agreements

# 2. Download and extract Ahk2Exe compiler
$compilerDir = "$env:LOCALAPPDATA\Programs\AutoHotkey\Compiler"
if (!(Test-Path $compilerDir)) { New-Item -ItemType Directory -Path $compilerDir -Force }
$zipPath = "$env:TEMP\Ahk2Exe.zip"
Invoke-WebRequest -Uri "https://github.com/AutoHotkey/Ahk2Exe/releases/download/Ahk2Exe1.1.37.02a2/Ahk2Exe1.1.37.02a2.zip" -OutFile $zipPath
Expand-Archive -Path $zipPath -DestinationPath $compilerDir -Force
Remove-Item $zipPath -Force

# 3. Add AutoHotkey and Compiler to User PATH
$installDir = "$env:LOCALAPPDATA\Programs\AutoHotkey"
$userPath = [Environment]::GetEnvironmentVariable("Path", "User")
$toAdd = @("$installDir\v2", "$installDir\Compiler", "$installDir\UX")
$currentPaths = $userPath -split ';'
foreach ($p in $toAdd) {
    if ($currentPaths -notcontains $p) { $userPath = "$userPath;$p" }
}
[Environment]::SetEnvironmentVariable("Path", $userPath, "User")

# 4. Register Right-Click "Compile script" in Windows Explorer
$shellKey = "HKCU:\Software\Classes\AutoHotkeyScript\Shell"
New-Item -Path "$shellKey\Compile\Command" -Force | Out-Null
Set-ItemProperty -Path "$shellKey\Compile" -Name "(Default)" -Value "Compile script"
Set-ItemProperty -Path "$shellKey\Compile\Command" -Name "(Default)" -Value "`"$compilerDir\Ahk2Exe.exe`" /in `"%l`" %*"
```

#### 2. Modify the Mouse Remap Script (`ProtoArc_EM11_Remap.ahk`)

```autohotkey
#Requires AutoHotkey v2.0
#SingleInstance Force

A_IconTip := "ProtoArc EM11 NL Remap`nFront: Copy | Back: Paste"

; Front thumb button (Browser Forward) -> Copy
*XButton2::Send "^c"

; Back thumb button (Browser Back) -> Paste
*XButton1::Send "^v"
```

#### 3. Compile to Standalone `.exe` via Command Line

```powershell
$scriptDir = "."
$compiler = "$env:LOCALAPPDATA\Programs\AutoHotkey\Compiler\Ahk2Exe.exe"
$baseBin = "$env:LOCALAPPDATA\Programs\AutoHotkey\v2\AutoHotkey64.exe"

Start-Process -FilePath $compiler `
  -ArgumentList "/in `"$scriptDir\ProtoArc_EM11_Remap.ahk`" /out `"$scriptDir\ProtoArc_EM11_Remap.exe`" /base `"$baseBin`"" `
  -Wait
```