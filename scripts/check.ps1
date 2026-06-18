Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$Root = Split-Path -Parent $PSScriptRoot
$Failures = New-Object System.Collections.Generic.List[string]
$env:UV_CACHE_DIR = Join-Path $Root ".uv-cache"
$env:UV_PYTHON_DOWNLOADS = "never"

function Invoke-NativeCheck {
    param(
        [string]$Name,
        [scriptblock]$Command
    )

    & $Command
    if ($LASTEXITCODE -ne 0) {
        throw "$Name failed with exit code $LASTEXITCODE"
    }
}

function Add-Failure {
    param([string]$Message)
    $Failures.Add($Message) | Out-Null
}

function Test-RequiredPath {
    param([string]$Path)

    $FullPath = Join-Path $Root $Path
    if (-not (Test-Path $FullPath)) {
        Add-Failure "Missing required path: $Path"
    }
}

Write-Host "== DevLoop Studio checks =="

Test-RequiredPath "AGENTS.md"
Test-RequiredPath "backend"
Test-RequiredPath "docs/PROJECT_MAP.md"
Test-RequiredPath "docs/ROADMAP.md"
Test-RequiredPath "docs/TASKS.md"
Test-RequiredPath "docs/DECISIONS.md"
Test-RequiredPath "docs/TEST_STRATEGY.md"
Test-RequiredPath "frontend"
Test-RequiredPath "scripts/check.ps1"

$BackendPath = Join-Path $Root "backend"
if (Test-Path $BackendPath) {
    $BackendPyproject = Join-Path $BackendPath "pyproject.toml"
    if (Test-Path $BackendPyproject) {
        $BackendPyprojectText = Get-Content $BackendPyproject -Raw
        Push-Location $BackendPath
        try {
            if ($BackendPyprojectText -match "(?m)^\[build-system\]$") {
                Write-Host "Running backend project import smoke test..."
                Invoke-NativeCheck "Backend project import smoke test" {
                    uv run python -c "import devloop"
                }
            }
            else {
                Write-Host "Running backend skeleton import smoke test..."
                $PreviousPythonPath = $env:PYTHONPATH
                try {
                    $env:PYTHONPATH = "src"
                    Invoke-NativeCheck "Backend skeleton import smoke test" {
                        uv run --no-project python -m devloop.smoke
                    }
                }
                finally {
                    $env:PYTHONPATH = $PreviousPythonPath
                }
            }
        }
        finally {
            Pop-Location
        }
    }
    else {
        Write-Host "Skipping backend checks: backend/pyproject.toml not found."
    }
}
else {
    Write-Host "Skipping backend checks: backend/ not found."
}

$FrontendPath = Join-Path $Root "frontend"
if (Test-Path $FrontendPath) {
    $PackageJson = Join-Path $FrontendPath "package.json"
    if (Test-Path $PackageJson) {
        Write-Host "Running frontend build..."
        Push-Location $FrontendPath
        try {
            Invoke-NativeCheck "Frontend build" {
                npm run build
            }
        }
        finally {
            Pop-Location
        }
    }
    else {
        Write-Host "Skipping frontend checks: frontend/package.json not found."
    }
}
else {
    Write-Host "Skipping frontend checks: frontend/ not found."
}

if ($Failures.Count -gt 0) {
    Write-Host "Check failures:"
    foreach ($Failure in $Failures) {
        Write-Host "- $Failure"
    }
    exit 1
}

Write-Host "All available checks passed."
