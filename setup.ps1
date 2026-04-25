# setup.ps1
#
# Script to set up the Python development environment using uv.
# This performs a clean installation, ensuring all dependencies (main and dev)
# are correctly installed for Windows.
#
# Usage:
#   - Full setup (clean install): .\setup.ps1
#   - Quick update (skip cleanup): .\setup.ps1 -QuickUpdate
#
# Prerequisites:
#   - uv (installed globally, e.g., 'pip install uv')

[CmdletBinding()]
Param (
    [switch]$QuickUpdate # Add switch parameter for quick updates
)

$ErrorActionPreference = "Stop" # Stop script execution on any error

Write-Host "Starting Python development environment setup..." -ForegroundColor Cyan

# --- 0. Prerequisite Check: uv ---
Write-Host "Checking for uv installation..." -ForegroundColor Cyan
try {
    uv --version | Out-Null
} catch {
    Write-Error "uv is not installed or not in your system's PATH. Please install uv globally first (e.g., 'pip install uv')."
    exit 1
}
Write-Host "uv is installed and accessible." -ForegroundColor Green

# --- 1. Cleanup Phase ---
# Skip if QuickUpdate is specified
if (-not $QuickUpdate) {
    Write-Host "`nPerforming a deep cleanup of existing environment components..." -ForegroundColor Cyan

    # Remove existing virtual environment
    $venvPath = ".\.venv"
    if (Test-Path $venvPath) {
        Write-Host "Removing existing virtual environment ($venvPath)..." -ForegroundColor Yellow
        Remove-Item -Path $venvPath -Recurse -Force -ErrorAction SilentlyContinue
    } else {
        Write-Host "No existing virtual environment found at ($venvPath)." -ForegroundColor DarkGray
    }

    # Remove uv.lock file
    $lockFilePath = ".\uv.lock"
    if (Test-Path $lockFilePath) {
        Write-Host "Removing uv.lock file ($lockFilePath)..." -ForegroundColor Yellow
        Remove-Item -Path $lockFilePath -ErrorAction SilentlyContinue
    } else {
        Write-Host "No existing uv.lock file found." -ForegroundColor DarkGray
    }

    # Clear uv's global cache
    Write-Host "Cleaning uv global package cache..." -ForegroundColor Yellow
    uv cache clean

    # Remove uv's managed Python installations (if any, as seen in your debug logs)
    $uvPythonManagedPath = "$env:USERPROFILE\AppData\Roaming\uv\python"
    if (Test-Path $uvPythonManagedPath) {
        Write-Host "Removing uv's managed Python installations ($uvPythonManagedPath)..." -ForegroundColor Yellow
        Remove-Item -Path $uvPythonManagedPath -Recurse -Force -ErrorAction SilentlyContinue
    } else {
        Write-Host "No uv managed Python installations found." -ForegroundColor DarkGray
    }

    # Remove local egg-info directories (build artifacts)
    Write-Host "Cleaning local build artifacts (egg-info directories)..." -ForegroundColor Yellow
    Remove-Item -Path ".\apps\api\api.egg-info" -Recurse -Force -ErrorAction SilentlyContinue
    Remove-Item -Path ".\libs\common\common.egg-info" -Recurse -Force -ErrorAction SilentlyContinue
    Remove-Item -Path ".\python_playground_project.egg-info" -Recurse -Force -ErrorAction SilentlyContinue
    Write-Host "Cleanup complete." -ForegroundColor Green
} else {
    Write-Host "`nSkipping cleanup phase due to -QuickUpdate parameter." -ForegroundColor Green
}

# --- 2. Installation Phase ---
Write-Host "`nStarting package installation..." -ForegroundColor Cyan

# Check if virtual environment exists, and create it if it doesn't
$venvPath = ".\.venv"
if (-not (Test-Path $venvPath)) {
    Write-Host "Virtual environment not found. Creating new virtual environment with Python 3.14..." -ForegroundColor Cyan
    uv venv --python 3.14
}

# Install all dependencies (main project dependencies AND dev optional dependencies)
Write-Host "Installing all project dependencies (main and dev extras)..." -ForegroundColor Cyan
# This command installs the root project in editable mode with its 'dev' optional-dependencies.
# This is the command that finally worked for you.
uv pip install ".[dev]" --verbose # --verbose can be removed once confident it works

Write-Host "Package installation complete." -ForegroundColor Green

# --- 3. Verification ---
Write-Host "`nVerifying key development tools installation..." -ForegroundColor Cyan
try {
    # Use 'uv run' to execute commands within the venv without explicit activation
    uv run ruff --version | Out-Host
    Write-Host "Ruff is installed and working." -ForegroundColor Green
} catch {
    Write-Error "Ruff verification failed. Something went wrong with Ruff installation."
    exit 1
}

try {
    uv run pytest --version | Out-Host
    Write-Host "Pytest is installed and working." -ForegroundColor Green
} catch {
    Write-Error "Pytest verification failed. Something went wrong with Pytest installation."
    exit 1
}

Write-Host "`nEnvironment setup completed successfully!" -ForegroundColor Green
Write-Host "`nNext steps:" -ForegroundColor Cyan
Write-Host "1. You do not need to manually activate the virtual environment." -ForegroundColor Cyan
Write-Host "2. Use 'uv run' to execute commands within the venv." -ForegroundColor Cyan
Write-Host "   'uv run ruff check .' (linting), 'uv run ruff format .' (formatting), 'uv run pytest' (tests)" -ForegroundColor Yellow
Write-Host "3. Start your containerized API for development (from the project root):" -ForegroundColor Cyan
Write-Host "   'docker-compose up --build' (or 'podman-compose up --build')" -ForegroundColor Yellow