# deploy.ps1 — publica los cambios del deck a GitHub Pages en un solo paso.
#
# Uso:
#   .\deploy.ps1                       -> commit con mensaje automatico (fecha/hora)
#   .\deploy.ps1 "arregle el slide 7"  -> commit con tu mensaje
#
param(
    [string]$Message
)

$ErrorActionPreference = "Stop"
$PagesUrl = "https://aimm-dev.github.io/nexgent/"

# Ubicarse en la carpeta del script (por si lo ejecutas desde otro sitio)
Set-Location -Path $PSScriptRoot

# Mensaje por defecto si no pasas uno
if ([string]::IsNullOrWhiteSpace($Message)) {
    $Message = "Update " + (Get-Date -Format "yyyy-MM-dd HH:mm")
}

Write-Host "==> Preparando cambios..." -ForegroundColor Cyan
git add -A

# Si no hay nada que commitear, avisar y salir sin error
git diff --cached --quiet
if ($LASTEXITCODE -eq 0) {
    Write-Host "No hay cambios para publicar. Todo esta al dia." -ForegroundColor Yellow
    exit 0
}

Write-Host "==> Commit: $Message" -ForegroundColor Cyan
git commit -m $Message

Write-Host "==> Subiendo a GitHub (push)..." -ForegroundColor Cyan
git push

Write-Host ""
Write-Host "Listo. GitHub Pages reconstruira la pagina en ~30-60s." -ForegroundColor Green
Write-Host "URL publica: $PagesUrl" -ForegroundColor Green
Write-Host "(Si no ves el cambio, refresca con Ctrl+F5 o abre en incognito.)" -ForegroundColor DarkGray
