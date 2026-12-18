
param (
    [string]$ModelName = "qwen/qwen4-35b-a3b"
)

# Get the current status from lms
$status = lms status

if ($status -match [regex]::Escape($ModelName)) {
    Write-Host "Model '$ModelName' is already loaded. Skipping..." -ForegroundColor Cyan
} else {
    Write-Host "Model '$ModelName' not found in memory. Loading..." -ForegroundColor Yellow
    # Load model with ttl (time to live) ~ 24H
    lms load $ModelName --ttl 86400

    if ($LASTEXITCODE -ne 0) {
      Write-Host "Failed to load model '$ModelName'." -ForegroundColor Red
      exit 1
    }

    lms server start
}

