$ErrorActionPreference = "Stop"

$dest = "$env:LOCALAPPDATA\CLIApp"

Write-Host "Desinstalando CLIApp..."

# 1. Matar proceso si existe
Get-Process cliapp -ErrorAction SilentlyContinue | Stop-Process -Force

# 2. Borrar carpeta
if (Test-Path $dest) {
    Remove-Item $dest -Recurse -Force
    Write-Host "Archivos eliminados"
}

# 3. Leer PATH
$path = [Environment]::GetEnvironmentVariable("Path", "User")

if (-not $path) {
    $path = ""
}

$paths = $path -split ';' | Where-Object { $_ -and $_.Trim() -ne "" }

# 4. Remover SOLO nuestra ruta
$newPaths = $paths | Where-Object { $_ -ne $dest }

# 5. Solo escribir si cambió algo
if (($newPaths.Count -ne $paths.Count)) {

    $newPath = $newPaths -join ';'

    [Environment]::SetEnvironmentVariable("Path", $newPath, "User")

    Write-Host "PATH limpiado"
} else {
    Write-Host "PATH no contenía CLIApp"
}

Write-Host "Desinstalación completa"