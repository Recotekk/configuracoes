# Instala settings e extensoes do VS Code
# Uso: powershell -ExecutionPolicy Bypass -File install.ps1

$settingsDir = "$env:APPDATA\Code\User"
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path

Write-Host "Copiando settings.json..."
Copy-Item "$scriptDir\settings.json" "$settingsDir\settings.json" -Force

Write-Host "Instalando extensoes..."
Get-Content "$scriptDir\extensions.txt" | ForEach-Object {
    $ext = $_.Trim()
    if ($ext) {
        Write-Host "  -> $ext"
        code --install-extension $ext --force 2>$null
    }
}

Write-Host "Pronto."
