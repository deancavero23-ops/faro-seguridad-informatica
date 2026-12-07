<#
FARO Seguridad Informatica - Desinstalador / Uninstaller
Quita los atajos, la entrada de registro y la carpeta de instalacion.
Conserva los informes del Escritorio y los respaldos de Documents\FARO-Respaldo.

Uso / Usage:
  powershell -NoProfile -ExecutionPolicy Bypass -File .\Desinstalar-Faro.ps1
  ... -Force      No pedir confirmacion / Skip confirmation
#>
param([switch]$Force, [string]$DesktopDir, [string]$StartMenuDir)

function Say($es, $en, $color = 'White') {
    $ui = ((Get-Culture).Name -like 'es*')
    Write-Host ('  ' + $(if ($ui) { $es } else { $en })) -ForegroundColor $color
}

Write-Host ''
Write-Host '  FARO Seguridad Informatica - Desinstalador / Uninstaller' -ForegroundColor Cyan

$k = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\FARO'
$dir = $null
if (Test-Path $k) { $dir = (Get-ItemProperty -Path $k).InstallLocation }
if (-not $dir) { $dir = Join-Path $env:LOCALAPPDATA 'Programs\FARO' }

if (-not $Force) {
    $r = Read-Host '  Desinstalar FARO? [S/N] / Uninstall FARO? [Y/N]'
    if ($r -notmatch '^(s|si|sí|y|yes|S|Y)$') { Say 'Cancelado.' 'Cancelled.' 'Yellow'; return }
}

# 1. Atajos / Shortcuts
$desk = if ($DesktopDir) { $DesktopDir } else { [Environment]::GetFolderPath('Desktop') }
$smRoot = if ($StartMenuDir) { $StartMenuDir } else { Join-Path $env:APPDATA 'Microsoft\Windows\Start Menu\Programs' }
$shortcuts = @(
    (Join-Path $desk 'FARO Seguridad Informatica.lnk'),
    (Join-Path $desk 'FARO Herramientas.lnk'),
    (Join-Path $desk 'FARO - Pagina web.lnk'),
    (Join-Path $desk 'FARO - Instalar o reparar.lnk'),
    (Join-Path $smRoot 'FARO Seguridad Informatica.lnk'),
    (Join-Path $smRoot 'FARO Herramientas.lnk'),
    (Join-Path $smRoot 'FARO - Pagina web.lnk'),
    # Nombres de versiones anteriores, para limpiar al reinstalar / old names
    (Join-Path $desk 'FARO - Ciberseguridad.lnk'),
    (Join-Path $desk 'FARO - Herramientas.lnk'),
    (Join-Path $smRoot 'FARO - Ciberseguridad.lnk')
)
foreach ($p in $shortcuts) {
    if (Test-Path $p) { Remove-Item $p -Force; Say "Atajo eliminado: $p" "Shortcut removed: $p" 'Gray' }
}

# 2. Registro / Registry entry
if (Test-Path $k) { Remove-Item -Path $k -Recurse -Force; Say 'Entrada de desinstalacion eliminada.' 'Uninstall entry removed.' 'Gray' }

# 3. Carpeta / Install folder
if (Test-Path $dir) {
    Remove-Item -Path $dir -Recurse -Force -ErrorAction SilentlyContinue
    if (Test-Path $dir) {
        Say 'Algun archivo estaba en uso; cierre el programa y vuelva a ejecutar este desinstalador.' 'Some file was in use; close the app and run this uninstaller again.' 'Yellow'
    } else {
        Say "Carpeta eliminada: $dir" "Folder removed: $dir" 'Gray'
    }
}

Write-Host ''
Say 'DESINSTALADO. No se borran los informes del Escritorio ni los respaldos de Documents\FARO-Respaldo.' 'UNINSTALED. Desktop reports and Documents\FARO-Respaldo backups are kept.' 'Green'
Write-Host ''
