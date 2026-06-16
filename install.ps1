$ErrorActionPreference = "Stop"

$dest = "$env:LOCALAPPDATA\CLIApp"
$exeUrl = "https://github.com/FelixStaff/CLIApp/releases/download/dev/main.exe"
$exePath = Join-Path $dest "cliapp.exe"

Write-Host "Instalando CLIApp..."

# 1. Crear carpeta
New-Item -ItemType Directory -Force -Path $dest | Out-Null

# 2. Descargar exe
Invoke-WebRequest -Uri $exeUrl -OutFile $exePath

# 3. Leer PATH actual
$path = [Environment]::GetEnvironmentVariable("Path", "User")

if (-not $path) {
    $path = ""
}

$paths = $path -split ';' | Where-Object { $_ -and $_.Trim() -ne "" }

# 4. Evitar duplicados
if ($paths -contains $dest) {
    Write-Host "PATH ya contiene CLIApp, no se modifica."
} else {
    $newPath = ($paths + $dest) -join ';'

    # 5. Backup
    [Environment]::SetEnvironmentVariable("CLIAPP_PATH_BACKUP", $path, "User")

    # 6. Escribir PATH nuevo
    [Environment]::SetEnvironmentVariable("Path", $newPath, "User")

    Write-Host "PATH actualizado correctamente."
}

Write-Host "Instalación completa en $dest"
Write-Host "Cierra y abre la terminal para usar cliapp"