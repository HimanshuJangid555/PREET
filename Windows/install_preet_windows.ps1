# HJ · PREET Windows Setup & Auto-Start Service Installer
# Registers PREET Core and PreetWindowsAgent to start automatically at logon/startup.
# Note: Under Windows lock screen, UI automation is paused by OS Session isolation;
# PREET reports honest lock-state status and queues interactive UI tasks safely.

$ErrorActionPreference = "Stop"
$PreetRoot = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
$AgentDir = Join-Path $PreetRoot "device-agents\windows\PreetAgent"
$CoreScript = Join-Path $PreetRoot "core-backend\server.py"

Write-Host "1. Building PreetWindowsAgent (.NET 8)..."
dotnet build "$AgentDir\PreetWindowsAgent.csproj" -c Release

$AgentExe = Join-Path $AgentDir "bin\Release\net8.0-windows\PreetWindowsAgent.exe"
$TaskActionAgent = New-ScheduledTaskAction -Execute $AgentExe
$TaskTrigger = New-ScheduledTaskTrigger -AtLogOn
$Settings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -StartWhenAvailable

Register-ScheduledTask -TaskName "HJ_PREET_WindowsAgent" -Action $TaskActionAgent -Trigger $TaskTrigger -Settings $Settings -Force | Out-Null
Write-Host "Registered startup task: HJ_PREET_WindowsAgent"

if (Get-Command python -ErrorAction SilentlyContinue) {
    $PythonPath = (Get-Command python).Source
    $TaskActionCore = New-ScheduledTaskAction -Execute $PythonPath -Argument "`"$CoreScript`""
    Register-ScheduledTask -TaskName "HJ_PREET_Core" -Action $TaskActionCore -Trigger $TaskTrigger -Settings $Settings -Force | Out-Null
    Write-Host "Registered startup task: HJ_PREET_Core"
}

Write-Host "Setup complete. HJ · PREET will start automatically when you sign in to Windows."
