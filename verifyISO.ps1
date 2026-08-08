Add-Type -AssemblyName System.Windows.Forms

# Fenêtre de sélection du fichier
$dialog = New-Object System.Windows.Forms.OpenFileDialog
$dialog.Filter = "Fichiers ISO (*.iso)|*.iso"
$dialog.Title  = "Sélection du fichier ISO à vérifier"

if ($dialog.ShowDialog() -ne "OK") {
    Write-Host "Aucun fichier n'a été sélectionné." -ForegroundColor Red
    exit 1
}

$FilePath = $dialog.FileName
Write-Host "Veuillez sélectionner un fichier à tester: $FilePath"

# Demande du hash attendu
$ExpectedHash = Read-Host "Entrez le hash SHA256 attendu pour le fichier à tester"

# Calcul du hash réel
$ActualHash = (Get-FileHash -Path $FilePath -Algorithm SHA256).Hash

# Affichage en majuscules
$ActualHash   = $ActualHash.ToUpper()
$ExpectedHash = $ExpectedHash.ToUpper()

Write-Host "Hash fourni  : $ExpectedHash"
Write-Host "Hash calculé : $ActualHash"

# Comparaison des deux hash
if ($ActualHash -eq $ExpectedHash) {
    Write-Host "`nLes hash correspondent, le fichier est donc authentique.`nEXIT 0" -ForegroundColor Green
    exit 0
} else {
    Write-Host "`nLes hash NE correspondent PAS!`nEXIT 2" -ForegroundColor Red
    exit 2
}

# Après, pour afficher le dernier code erreur:
# > echo $LASTEXITCODE