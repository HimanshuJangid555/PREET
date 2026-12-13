# Starts HJ · PREET Core & opens the UI on Windows
$PreetRoot = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
$CorePy = Join-Path $PreetRoot "core-backend\server.py"
Start-Process -WindowStyle Hidden -FilePath "python" -ArgumentList "`"$CorePy`""
Start-Sleep -Seconds 1
Start-Process "http://127.0.0.1:8765/"
