# ProtoArc EM11 NL Mouse Remap Setup Guide

Cross-platform remapping utility and setup guide for the **ProtoArc EM11 NL** ergonomic mouse to map side action buttons as **Copy** and **Paste**.

* **Front action button** (`XButton2` / Mouse Button 9) $\rightarrow$ **Copy** (`Ctrl + C`)
* **Back action button** (`XButton1` / Mouse Button 8) $\rightarrow$ **Paste** (`Ctrl + V`)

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
4. Launch the background daemon immediately.

### Management Commands

```bash
# Check service status
protoarc-remap --status

# Interactive test mode (see live button clicks and simulated keypresses)
protoarc-remap --test

# Swap actions (Front = Paste, Back = Copy)
protoarc-remap --swap --daemon

# Stop background service
protoarc-remap --stop

# Restart background daemon
protoarc-remap --daemon
```

### Uninstallation

```bash
./uninstall-linux.sh
```

---

## 🪟 Windows Setup (PowerShell & AutoHotkey v2)

### 1. Install AutoHotkey v2 & Ahk2Exe Compiler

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

---

### 2. Create the Mouse Remap Script

```powershell
$scriptDir = "$env:USERPROFILE\Documents\AutoHotkey\ProtoArc_EM11_Remap"
if (!(Test-Path $scriptDir)) { New-Item -ItemType Directory -Path $scriptDir -Force }

@'
#Requires AutoHotkey v2.0
#SingleInstance Force

A_IconTip := "ProtoArc EM11 NL Remap`nFront: Copy | Back: Paste"

; Front thumb button (Browser Forward) -> Copy
*XButton2::Send "^c"

; Back thumb button (Browser Back) -> Paste
*XButton1::Send "^v"
'@ | Set-Content -Path "$scriptDir\ProtoArc_EM11_Remap.ahk" -Encoding UTF8
```

---

### 3. Compile to Standalone `.exe` via Command Line

```powershell
$scriptDir = "$env:USERPROFILE\Documents\AutoHotkey\ProtoArc_EM11_Remap"
$compiler = "$env:LOCALAPPDATA\Programs\AutoHotkey\Compiler\Ahk2Exe.exe"
$baseBin = "$env:LOCALAPPDATA\Programs\AutoHotkey\v2\AutoHotkey64.exe"

Start-Process -FilePath $compiler `
  -ArgumentList "/in `"$scriptDir\ProtoArc_EM11_Remap.ahk`" /out `"$scriptDir\ProtoArc_EM11_Remap.exe`" /base `"$baseBin`"" `
  -Wait
```

---

### 4. Add to Windows Startup & Launch

```powershell
$scriptDir = "$env:USERPROFILE\Documents\AutoHotkey\ProtoArc_EM11_Remap"
$exePath = "$scriptDir\ProtoArc_EM11_Remap.exe"
$startupDir = [Environment]::GetFolderPath("Startup")

# Create startup shortcut (.lnk)
$WshShell = New-Object -ComObject WScript.Shell
$Shortcut = $WshShell.CreateShortcut("$startupDir\ProtoArc_EM11_Remap.lnk")
$Shortcut.TargetPath = $exePath
$Shortcut.WorkingDirectory = $scriptDir
$Shortcut.Description = "ProtoArc EM11 NL Remap (Front=Copy, Back=Paste)"
$Shortcut.Save()

# Launch immediately
Start-Process -FilePath $exePath
```

---

### 5. Deploying to Another Windows Computer (Portable)

Because `ProtoArc_EM11_Remap.exe` is a pre-compiled standalone binary:
1. **Copy only `ProtoArc_EM11_Remap.exe`** to the new machine (no AutoHotkey required).
2. On the new machine, run this single PowerShell command to copy it directly into Startup and launch it:

```powershell
# Run from the directory where ProtoArc_EM11_Remap.exe is saved:
$dest = "$([Environment]::GetFolderPath('Startup'))\ProtoArc_EM11_Remap.exe"
Copy-Item ".\ProtoArc_EM11_Remap.exe" $dest -Force
Start-Process $dest
```
