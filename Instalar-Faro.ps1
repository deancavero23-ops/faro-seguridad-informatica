<#
FARO Seguridad Informatica - Instalador / Installer
Copia FARO a una carpeta del usuario, crea atajos y la entrada de desinstalacion.
No necesita administrador (se instala en %LOCALAPPDATA%).

Uso / Usage:
  powershell -NoProfile -ExecutionPolicy Bypass -File .\Instalar-Faro.ps1
Opciones / Options:
  -InstallDir <ruta>     Carpeta de instalacion (por defecto %LOCALAPPDATA%\Programs\FARO)
  -NoShortcuts           No crear atajos (solo copiar archivos)
  -NoRegistry            No crear la entrada de "Agregar o quitar programas"
#>
param(
    [string]$InstallDir = (Join-Path $env:LOCALAPPDATA 'Programs\FARO'),
    [switch]$NoShortcuts,
    [switch]$NoRegistry,
    [string]$DesktopDir,
    [string]$StartMenuDir
)
$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot

function Say($es, $en, $color = 'White') {
    $ui = ((Get-Culture).Name -like 'es*')
    Write-Host ('  ' + $(if ($ui) { $es } else { $en })) -ForegroundColor $color
}

Write-Host ''
Write-Host '  FARO Seguridad Informatica - Instalador / Installer' -ForegroundColor Cyan

# 1. Archivos fuente
$srcApp = Join-Path $root 'Faro.ps1'
$srcUninstall = Join-Path $root 'Desinstalar-Faro.ps1'
$srcTools = Join-Path $root 'Faro-Herramientas.html'
$srcWeb = Join-Path $root 'index.html'
$srcIcon = Join-Path $root 'faro.ico'
if (-not (Test-Path $srcApp)) {
    Say 'ERROR: no se encuentra Faro.ps1 junto a este instalador.' 'ERROR: Faro.ps1 was not found next to this installer.' 'Red'
    exit 1
}

New-Item -ItemType Directory -Path $InstallDir -Force | Out-Null
Copy-Item $srcApp (Join-Path $InstallDir 'Faro.ps1') -Force
if (Test-Path $srcUninstall) { Copy-Item $srcUninstall (Join-Path $InstallDir 'Desinstalar-Faro.ps1') -Force }
if (Test-Path $srcTools) { Copy-Item $srcTools (Join-Path $InstallDir 'Faro-Herramientas.html') -Force }
if (Test-Path $srcWeb) { Copy-Item $srcWeb (Join-Path $InstallDir 'index.html') -Force }
if (Test-Path $srcIcon) { Copy-Item $srcIcon (Join-Path $InstallDir 'faro.ico') -Force }
$srcReadme = Join-Path $root 'Leer.txt'
if (Test-Path $srcReadme) { Copy-Item $srcReadme (Join-Path $InstallDir 'Leer.txt') -Force }
$srcBm = Join-Path $root 'Faro-Alerta-Phishing.bookmarklet.txt'
if (Test-Path $srcBm) { Copy-Item $srcBm (Join-Path $InstallDir 'Faro-Alerta-Phishing.bookmarklet.txt') -Force }
$srcExt = Join-Path $root (Join-Path 'extension' 'Faro-Alerta-Phishing')
$dstExt = Join-Path $InstallDir 'Extension-Faro-Alerta-Phishing'
if (Test-Path $srcExt) { Copy-Item $srcExt $dstExt -Recurse -Force }
Say "Archivos copiados en: $InstallDir" "Files copied to: $InstallDir" 'Green'

# 2. Atajos / Shortcuts
$psExe = Join-Path $env:SystemRoot 'System32\WindowsPowerShell\v1.0\powershell.exe'
if (-not $NoShortcuts) {
    $desk = if ($DesktopDir) { $DesktopDir } else { [Environment]::GetFolderPath('Desktop') }
    $smRoot = if ($StartMenuDir) { $StartMenuDir } else { Join-Path $env:APPDATA 'Microsoft\Windows\Start Menu\Programs' }
    New-Item -ItemType Directory -Path $desk -Force | Out-Null
    New-Item -ItemType Directory -Path $smRoot -Force | Out-Null

    $ws = New-Object -ComObject WScript.Shell
    $app = Join-Path $InstallDir 'Faro.ps1'
    $argMain = '-NoProfile -ExecutionPolicy Bypass -File "{0}"' -f $app
    $icoPath = Join-Path $InstallDir 'faro.ico'
    $icoLoc = if (Test-Path $icoPath) { "$icoPath,0" } else { "$psExe,0" }

    $lnkMainDesk = Join-Path $desk 'FARO Seguridad Informatica.lnk'
    $lnkMainSm = Join-Path $smRoot 'FARO Seguridad Informatica.lnk'
    foreach ($p in @($lnkMainDesk, $lnkMainSm)) {
        $s = $ws.CreateShortcut($p)
        $s.TargetPath = $psExe
        $s.Arguments = $argMain
        $s.WorkingDirectory = $InstallDir
        $s.Description = 'FARO Seguridad Informatica para tu PC / Cybersecurity for your PC'
        $s.IconLocation = $icoLoc
        $s.Save()
    }

    $toolsFile = Join-Path $InstallDir 'Faro-Herramientas.html'
    if (Test-Path $toolsFile) {
        $lnkTools = Join-Path $desk 'FARO Herramientas.lnk'
        $s = $ws.CreateShortcut($lnkTools)
        $s.TargetPath = $toolsFile
        $s.WorkingDirectory = $InstallDir
        $s.Description = 'FARO Herramientas sin conexion / Offline tools'
        $s.IconLocation = $icoLoc
        $s.Save()
    }

    $webFile = Join-Path $InstallDir 'index.html'
    if (Test-Path $webFile) {
        $lnkWeb = Join-Path $desk 'FARO - Pagina web.lnk'
        $s = $ws.CreateShortcut($lnkWeb)
        $s.TargetPath = $webFile
        $s.WorkingDirectory = $InstallDir
        $s.Description = 'FARO Pagina web: caracteristicas, instalacion y herramientas / Web page with features, install steps and tools'
        $s.IconLocation = $icoLoc
        $s.Save()
    }
    Say 'Atajos creados en el Escritorio y en el Menu Inicio.' 'Shortcuts created on the Desktop and Start Menu.' 'Green'
}

# 3. Entrada de desinstalacion / Uninstall entry
if (-not $NoRegistry) {
    $k = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\FARO'
    New-Item -Path $k -Force | Out-Null
    $uninstallCmd = 'powershell.exe -NoProfile -ExecutionPolicy Bypass -File "{0}"' -f (Join-Path $InstallDir 'Desinstalar-Faro.ps1')
    Set-ItemProperty -Path $k -Name DisplayName -Value 'FARO Seguridad Informática'
    Set-ItemProperty -Path $k -Name DisplayVersion -Value '1.1.2'
    Set-ItemProperty -Path $k -Name Publisher -Value 'FARO'
    Set-ItemProperty -Path $k -Name InstallLocation -Value $InstallDir
    Set-ItemProperty -Path $k -Name UninstallString -Value $uninstallCmd
    Set-ItemProperty -Path $k -Name NoModify -Value 1
    Set-ItemProperty -Path $k -Name NoRepair -Value 1
    Set-ItemProperty -Path $k -Name DisplayIcon -Value $(if (Test-Path $icoPath) { $icoPath } else { $psExe })
    Say 'Entrada de desinstalacion agregada (Panel > Agregar o quitar programas).' 'Uninstall entry added (Apps & features).' 'Green'
}

Write-Host ''
Say 'LISTO. Doble clic en el atajo "FARO Seguridad Informática" para abrir el menu.' 'DONE. Double-click the "FARO Seguridad Informática" shortcut to open the menu.' 'Cyan'
Say 'La opcion [2] Reparar debe ejecutarse con clic derecho > Ejecutar como administrador.' 'Option [2] Repair must be run with right-click > Run as administrator.' 'Yellow'
Say 'Desinstalar: ejecute Desinstalar-Faro.ps1 o use Agregar o quitar programas.' 'Uninstall: run Desinstalar-Faro.ps1 or use Apps & features.' 'Gray'
Write-Host ''
