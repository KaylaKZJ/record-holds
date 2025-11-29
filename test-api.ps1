# Test the Self-Posting API

# This script tests the /api/submit endpoint

# Generate a test token (run this once):
# node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"

$SECRET_TOKEN = "your-secret-token-here"
$BASE_URL = "http://localhost:4321"

# Test payload
$payload = @{
    title = "Test Post - $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
    date = Get-Date -Format "yyyy-MM-dd"
    author = "Kayla (test)"
    content = @"
# Test Submission

This is a test post to verify the self-posting API is working correctly.

## Features Tested
- Bearer token authentication
- JSON payload parsing
- Content formatting

**Status:** Testing in progress...
"@
    signature = "-----BEGIN PGP SIGNATURE-----\nTest signature (implement GPG signing in Phase 2)\n-----END PGP SIGNATURE-----"
    attractor_hash = "test-hash-$(Get-Random)"
} | ConvertTo-Json

Write-Host "Testing POST /api/submit..." -ForegroundColor Cyan
Write-Host ""

try {
    $response = Invoke-RestMethod `
        -Uri "$BASE_URL/api/submit" `
        -Method POST `
        -Headers @{
            "Authorization" = "Bearer $SECRET_TOKEN"
            "Content-Type" = "application/json"
        } `
        -Body $payload

    Write-Host "✓ Success!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Response:" -ForegroundColor Yellow
    $response | ConvertTo-Json -Depth 3 | Write-Host
} catch {
    Write-Host "✗ Failed!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Error:" -ForegroundColor Yellow
    $_.Exception.Message | Write-Host
    if ($_.Exception.Response) {
        $reader = New-Object System.IO.StreamReader($_.Exception.Response.GetResponseStream())
        $reader.BaseStream.Position = 0
        $reader.ReadToEnd() | Write-Host
    }
}
