# Auto-commit and push script for FSD Workshop
# This script monitors the repository for changes and automatically commits/pushes them

param(
    [int]$CheckInterval = 5  # Check for changes every 5 seconds
)

$repoPath = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $repoPath

Write-Host "🚀 Auto-commit service started for: $repoPath" -ForegroundColor Green
Write-Host "📝 Checking for changes every $CheckInterval seconds..." -ForegroundColor Cyan
Write-Host "Press Ctrl+C to stop" -ForegroundColor Yellow
Write-Host ""

$lastCommitTime = Get-Date

while ($true) {
    try {
        # Check for uncommitted changes
        $status = git status --porcelain
        
        if ($status) {
            $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
            
            # Stage all changes
            git add .
            
            # Commit with timestamp
            $commitMessage = "Auto commit - $timestamp"
            git commit -m $commitMessage -q
            
            if ($LASTEXITCODE -eq 0) {
                Write-Host "✅ Committed at $timestamp" -ForegroundColor Green
                
                # Push to remote
                $pushOutput = git push origin master 2>&1
                if ($LASTEXITCODE -eq 0) {
                    Write-Host "📤 Pushed successfully" -ForegroundColor Green
                } else {
                    Write-Host "⚠️  Push failed: $pushOutput" -ForegroundColor Yellow
                }
            }
        }
        
        Start-Sleep -Seconds $CheckInterval
    }
    catch {
        Write-Host "❌ Error: $_" -ForegroundColor Red
        Start-Sleep -Seconds $CheckInterval
    }
}
