# Instala settings e extensoes do VS Code
# Uso: cd configuracoes; .\vscode\install.ps1

$settingsDir = "$env:APPDATA\Code\User"
$scriptDir = $PSScriptRoot

if (-not $scriptDir) {
    $scriptDir = Split-Path -Parent (Resolve-Path $MyInvocation.MyCommand.Path)
}

$settingsSource = Join-Path $scriptDir "settings.json"
$extensionsFile = Join-Path $scriptDir "extensions.txt"

if (-not (Test-Path $settingsSource)) {
    Write-Error "Nao encontrei $settingsSource - rode o script de dentro da pasta do repo."
    exit 1
}

Write-Host "Copiando settings.json para $settingsDir ..."
Copy-Item $settingsSource "$settingsDir\settings.json" -Force
Write-Host "  OK"

Write-Host ""
Write-Host "Instalando extensoes..."
$exts = Get-Content $extensionsFile | Where-Object { $_.Trim() -ne "" }
$total = $exts.Count
$i = 0
foreach ($ext in $exts) {
    $i++
    Write-Host "  [$i/$total] $ext"
    code --install-extension $ext --force
}

Write-Host ""
Write-Host "Pronto. Reinicie o VS Code para aplicar tudo."
Write-Host ""
Read-Host "Pressione Enter para fechar"
