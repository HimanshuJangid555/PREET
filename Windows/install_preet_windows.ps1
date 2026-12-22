# HJ · PREET v2.0.0 Windows One-Click Setup & Auto-Start Installer
# Works both inside extracted zip OR directly from the GitHub Windows folder.
# Gracefully supports native .NET 8 Agent (if installed) OR built-in Python/ctypes fallback (zero extra SDK needed!).

$ErrorActionPreference = "Stop"
$ScriptDir = $PSScriptRoot
$ZipInSameDir = Join-Path $ScriptDir "HJ-PREET-2.0.0-Windows-Setup.zip"
$CandidateRoot = Split-Path -Parent (Split-Path -Parent $ScriptDir)
$InstallRoot = $CandidateRoot

if (-not (Test-Path (Join-Path $CandidateRoot "core-backend\server.py"))) {
    if (Test-Path $ZipInSameDir) {
        $TargetDir = Join-Path $env:LOCALAPPDATA "HJ-PREET"
        Write-Host "Extracting HJ PREET v2.0.0 to $TargetDir..."
        if (Test-Path $TargetDir) { Remove-Item -Recurse -Force $TargetDir }
        Expand-Archive -Path $ZipInSameDir -DestinationPath $TargetDir -Force
        $Nested = Join-Path $TargetDir "HJ-PREET-2.0.0-Windows"
        if (Test-Path (Join-Path $Nested "core-backend\server.py")) {
            $InstallRoot = $Nested
        } else {
            $InstallRoot = $TargetDir
        }
    } else {
        throw "Could not find core-backend\server.py or HJ-PREET-2.0.0-Windows-Setup.zip."
    }
}

$CoreScript = Join-Path $InstallRoot "core-backend\server.py"
$AgentDir = Join-Path $InstallRoot "device-agents\windows\PreetAgent"
$StartScript = Join-Path $InstallRoot "installers\windows\start_preet_windows.ps1"

# Detect Python 3 cleanly
$PythonExe = $null
foreach ($cmd in @("python", "python3", "py")) {
    $found = Get-Command $cmd -ErrorAction SilentlyContinue
    if ($found) {
        $PythonExe = $found.Source
        break
    }
}
if (-not $PythonExe) {
    throw "Python 3.10+ was not found in PATH. Install Python from https://www.python.org/downloads/ (check 'Add Python to PATH')."
}

$PyArgs = if ((Split-Path -Leaf $PythonExe) -match "^py(\.exe)?$") { "-3 `"$CoreScript`"" } else { "`"$CoreScript`"" }

# Optional native .NET 8 desktop agent build (falls back cleanly to pure-Python ctypes bridge if .NET SDK isn't installed)
$AgentExe = Join-Path $AgentDir "bin\Release\net8.0-windows\PreetWindowsAgent.exe"
if ((Get-Command dotnet -ErrorAction SilentlyContinue) -and (Test-Path (Join-Path $AgentDir "PreetWindowsAgent.csproj"))) {
    try {
        Write-Host "Optional .NET SDK detected: building native PreetWindowsAgent..."
        & dotnet build "$AgentDir\PreetWindowsAgent.csproj" -c Release | Out-Null
        if (Test-Path $AgentExe) {
            $TaskActionAgent = New-ScheduledTaskAction -Execute $AgentExe
            $TaskTrigger = New-ScheduledTaskTrigger -AtLogOn
            $Settings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -StartWhenAvailable
            Register-ScheduledTask -TaskName "HJ_PREET_WindowsAgent" -Action $TaskActionAgent -Trigger $TaskTrigger -Settings $Settings -Force | Out-Null
        }
    } catch {
        Write-Host "Skipping optional .NET build; using built-in zero-dependency Windows fallback bridge."
    }
} else {
    Write-Host "Using built-in Python/Win32 automation bridge (no .NET SDK required)."
}

# Register Core auto-start at logon (best-effort without failing non-admin sessions)
try {
    $TaskActionCore = New-ScheduledTaskAction -Execute $PythonExe -Argument $PyArgs
    $TaskTrigger = New-ScheduledTaskTrigger -AtLogOn
    $Settings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -StartWhenAvailable
    Register-ScheduledTask -TaskName "HJ_PREET_Core" -Action $TaskActionCore -Trigger $TaskTrigger -Settings $Settings -Force | Out-Null
    Write-Host "Registered Windows startup task: HJ_PREET_Core"
} catch {
    Write-Host "Startup task skipped (run as Administrator if needed). Desktop shortcut will launch PREET anytime."
}

# Create Desktop Shortcut ("HJ PREET.lnk")
try {
    $DesktopPath = [Environment]::GetFolderPath("Desktop")
    $WshShell = New-Object -ComObject WScript.Shell
    $Shortcut = $WshShell.CreateShortcut((Join-Path $DesktopPath "HJ PREET.lnk"))
    $Shortcut.TargetPath = "powershell.exe"
    $Shortcut.Arguments = "-NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File `"$StartScript`""
    $Shortcut.WorkingDirectory = $InstallRoot
    $Shortcut.Description = "Launch HJ PREET Offline AI Assistant"
    $Shortcut.Save()
    Write-Host "Created Desktop shortcut: HJ PREET.lnk"
} catch {
    Write-Host "Desktop shortcut skipped."
}

Write-Host "Setup complete! Install path: $InstallRoot"
