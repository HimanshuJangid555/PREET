# Starts HJ · PREET Core & opens the UI on Windows (safe against duplicate starts)
$ErrorActionPreference = "SilentlyContinue"
$ScriptDir = $PSScriptRoot
$CandidateRoot = Split-Path -Parent (Split-Path -Parent $ScriptDir)
$InstallRoot = $CandidateRoot

if (-not (Test-Path (Join-Path $CandidateRoot "core-backend\server.py"))) {
    $LocalInstall = Join-Path $env:LOCALAPPDATA "HJ-PREET\HJ-PREET-2.0.0-Windows"
    if (Test-Path (Join-Path $LocalInstall "core-backend\server.py")) {
        $InstallRoot = $LocalInstall
    }
}

$CorePy = Join-Path $InstallRoot "core-backend\server.py"

$AlreadyRunning = $false
try {
    $resp = Invoke-WebRequest -Uri "http://127.0.0.1:8765/api/v1/health" -TimeoutSec 2 -UseBasicParsing
    if ($resp.StatusCode -eq 200) { $AlreadyRunning = $true }
} catch {}

if (-not $AlreadyRunning) {
    $PythonExe = $null
    foreach ($cmd in @("python", "python3", "py")) {
        $found = Get-Command $cmd -ErrorAction SilentlyContinue
        if ($found) { $PythonExe = $found.Source; break }
    }
    if ($PythonExe) {
        $CoreArg = if ((Split-Path -Leaf $PythonExe) -match "^py(\.exe)?$") { "-3 `"$CorePy`"" } else { "`"$CorePy`"" }
        Start-Process -WindowStyle Hidden -FilePath $PythonExe -ArgumentList $CoreArg
        Start-Sleep -Seconds 2
    } else {
        Write-Host "Python 3 not found in PATH."
    }
}

Start-Process "http://127.0.0.1:8765/"
