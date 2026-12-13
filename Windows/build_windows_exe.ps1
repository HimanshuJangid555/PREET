$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
$Proj = Join-Path $Root "device-agents\windows\PreetAgent\PreetWindowsAgent.csproj"
dotnet publish "$Proj" -c Release -r win-x64 --self-contained false -o "$PSScriptRoot\PreetWindowsAgent-win-x64"
Write-Host "Built PreetWindowsAgent.exe in $PSScriptRoot\PreetWindowsAgent-win-x64\"
