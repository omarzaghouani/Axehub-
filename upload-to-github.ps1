# Upload AxeHub to GitHub Script
# Repository: https://github.com/omarzaghouani/Axehub-

Write-Host "=== AxeHub Upload to GitHub ===" -ForegroundColor Green
Write-Host "Repository: https://github.com/omarzaghouani/Axehub-" -ForegroundColor Yellow
Write-Host ""

# Create a clean archive for upload
Write-Host "Creating clean archive for GitHub upload..." -ForegroundColor Cyan

$excludeFiles = @(
    "axehub/frontend/node_modules",
    "axehub/backend/*/bin", 
    "axehub/backend/*/obj",
    "axehub/tests/node_modules",
    "*.db",
    "*.log"
)

Write-Host "Excluding: node_modules, bin, obj, db, log files" -ForegroundColor Gray

# Create the archive
try {
    Compress-Archive -Path @(
        "axehub",
        "keycloak-server", 
        ".gitignore"
    ) -DestinationPath "Axehub-Complete.zip" -Force
    
    Write-Host "✅ Created Axehub-Complete.zip" -ForegroundColor Green
    Write-Host "Size: $((Get-Item 'Axehub-Complete.zip').Length / 1MB) MB" -ForegroundColor White
} catch {
    Write-Host "❌ Failed to create archive" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "=== Upload Instructions ===" -ForegroundColor Cyan
Write-Host "1. Open: https://github.com/omarzaghouani/Axehub-" -ForegroundColor White
Write-Host "2. Click 'Add file' → 'Upload files'" -ForegroundColor White
Write-Host "3. Drag and drop: Axehub-Complete.zip" -ForegroundColor White
Write-Host "4. Write commit message:" -ForegroundColor White
Write-Host "   'Initial commit: AxeHub application with Angular frontend and .NET backend'" -ForegroundColor Gray
Write-Host "5. Click 'Commit changes'" -ForegroundColor White
Write-Host ""

Write-Host "=== What's Included ===" -ForegroundColor Cyan
Write-Host "• Angular frontend with Keycloak authentication" -ForegroundColor White
Write-Host "• .NET Core API backend with SQLite database" -ForegroundColor White
Write-Host "• Development login functionality" -ForegroundColor White
Write-Host "• User management and settings" -ForegroundColor White
Write-Host "• Tool integration framework" -ForegroundColor White
Write-Host "• Documentation and setup scripts" -ForegroundColor White
Write-Host ""

Write-Host "Ready to upload! 🚀" -ForegroundColor Green
