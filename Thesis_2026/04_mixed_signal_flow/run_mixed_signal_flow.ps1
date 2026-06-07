$ErrorActionPreference = "Stop"

$PythonCandidates = @(
    "C:\Users\palla\AppData\Roaming\uv\python\cpython-3.14.5-windows-x86_64-none\python.exe",
    "py",
    "python"
)

$ScriptPath = Join-Path $PSScriptRoot "scripts\run_mixed_signal_flow.py"

foreach ($Python in $PythonCandidates) {
    try {
        & $Python $ScriptPath
        if ($LASTEXITCODE -eq 0) {
            exit 0
        }
    } catch {
        Write-Host "Skipping Python candidate: $Python"
    }
}

throw "Could not run the mixed-signal flow with any configured Python executable."
