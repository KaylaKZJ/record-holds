# GPG Key Setup Script for The Record Holds
# Run this script to generate and export your GPG key

Write-Host "=== The Record Holds - GPG Key Setup ===" -ForegroundColor Cyan
Write-Host ""

# Add GPG to PATH
$env:Path += ";C:\Program Files\Git\usr\bin"

# Check if keys exist
$keys = gpg --list-secret-keys --keyid-format=long 2>&1
if ($keys -match "sec") {
    Write-Host "✓ Existing GPG keys found:" -ForegroundColor Green
    gpg --list-secret-keys --keyid-format=long
    Write-Host ""
    $useExisting = Read-Host "Use existing key? (y/n)"
    
    if ($useExisting -eq "y") {
        $keyId = Read-Host "Enter the Key ID (e.g., rsa4096/ABCD1234EFGH5678)"
        $keyId = $keyId -replace ".*/"  # Extract just the hex part
    } else {
        Write-Host "Creating new key..." -ForegroundColor Yellow
        gpg --full-generate-key
    }
} else {
    Write-Host "No existing keys found. Let's create one!" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Instructions:" -ForegroundColor Cyan
    Write-Host "1. Select: (1) RSA and RSA (default)"
    Write-Host "2. Keysize: 4096"
    Write-Host "3. Expiration: 0 (key does not expire) - for permanent record"
    Write-Host "4. Real name: Kayla (or your preferred name)"
    Write-Host "5. Email: your-email@example.com"
    Write-Host "6. Comment: Principal Investigator - The Record Holds"
    Write-Host ""
    
    gpg --full-generate-key
    
    Write-Host ""
    Write-Host "Key generated! Listing keys..." -ForegroundColor Green
    gpg --list-secret-keys --keyid-format=long
}

Write-Host ""
Write-Host "Now let's export your PUBLIC key..." -ForegroundColor Cyan
$email = Read-Host "Enter the email you used for the key"

# Export public key
$publicKeyPath = "public\keys\kayla.asc"
gpg --armor --export $email > $publicKeyPath

if (Test-Path $publicKeyPath) {
    Write-Host "✓ Public key exported to: $publicKeyPath" -ForegroundColor Green
    Write-Host ""
    Write-Host "IMPORTANT: Keep your PRIVATE key safe!" -ForegroundColor Red
    Write-Host "The public key has been added to your repo."
    Write-Host "Never commit or share your private key!"
    Write-Host ""
    Write-Host "✓ Step 2 Complete!" -ForegroundColor Green
} else {
    Write-Host "✗ Failed to export key. Check the email address." -ForegroundColor Red
}

Write-Host ""
Write-Host "Next: Run .\step3-git-setup.ps1" -ForegroundColor Cyan
