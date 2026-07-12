# Helper script to copy built Shaka Player to CrossSound (SCSC)

$ShakaDistDir = "C:\Users\RedLintu16\Documents\Shaka\dist"
$ShakaCompiled = "$ShakaDistDir\shaka-player.compiled.js"
$CrossSoundPath = "C:\Users\RedLintu16\Documents\SCSC\node_modules\shaka-player\dist"
$CrossSoundFile = "$CrossSoundPath\shaka-player.compiled.js"

if (-not (Test-Path $ShakaCompiled)) {
    Write-Host "Error: $ShakaCompiled not found. Run build first:" -ForegroundColor Red
    Write-Host "  python build/all.py"
    exit 1
}

Write-Host "Backing up original Shaka Player..." -ForegroundColor Cyan
$timestamp = Get-Date -Format "yyyyMMdd-HHmmss"
Copy-Item $CrossSoundFile "$CrossSoundFile.backup-$timestamp"

Write-Host "Copying SoundCloud-optimized Shaka Player to CrossSound..." -ForegroundColor Cyan
Copy-Item $ShakaCompiled $CrossSoundFile -Force

Write-Host "Done! Restart CrossSound to test the changes." -ForegroundColor Green
Write-Host ""
Write-Host "Look for these log messages in console:" -ForegroundColor Yellow
Write-Host "  [SC] Stall detected at ..."
Write-Host "  [SC] Recovery 1/3: ..."
Write-Host "  [SC] Jumping forward ..."
Write-Host "  [SC] Gap detected at range edge: ..."
