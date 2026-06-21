# Exemple d'utilisation:
# PS C:\Users\Nicolas\Desktop> .\Check-FileHash.ps1 -FilePath "C:\ISO\proxmox-ve_9.2-1.iso" -ExpectedHash "4e88fe416df9b527624a175f24c9aa07c714d3332afb1ee3dbf3879573ef2c6c"

param(
    [Parameter(Mandatory=$true)]
    [string]$FilePath,

    [Parameter(Mandatory=$true)]
    [string]$ExpectedHash
)

# Verification du fichier
if (-not (Test-Path $FilePath)) {
    Write-Host "`n/!\ Le fichier '$FilePath' est introuvable à l'endroit indiqué..." -ForegroundColor Red
    exit 1
}

# Calcul du hash reel
Write-Host "`nMerci, je calcule tout ça pour vous..." -ForegroundColor DarkCyan
$ActualHash = (Get-FileHash -Path $FilePath -Algorithm SHA256).Hash

# Normalisation (majuscules)
$ActualHash   = $ActualHash.ToUpper()
$ExpectedHash = $ExpectedHash.ToUpper()

Write-Host "`n`nHash fourni  : $ExpectedHash" -ForegroundColor Yellow
Write-Host "Hash obtenu  : $ActualHash" -ForegroundColor Yellow

Write-Host "`nVoici les résultats de ma profonde réflexion:" -ForegroundColor DarkCyan

# Comparaison
if ($ActualHash -eq $ExpectedHash) {
    Write-Host "`nOK: Le hash correspond --> le fichier est donc bien authentique et vous pouvez l'utiliser sans crainte." -ForegroundColor Green
    exit 0
} else {
    Write-Host "`nNOK: Le fichier hash ne correspond pas!" -ForegroundColor Red
    exit 2
}