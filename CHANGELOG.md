# Changelog

Todas las cambios notables de FARO Seguridad Informática se documentan acá.
Formato basado en [Keep a Changelog](https://keepachangelog.com/es-1.1.0/) y versionado semántico.

## [1.0.0] — 2026-12-07

### Agregado
- App principal `Faro.ps1` en un solo archivo, bilingüe (español / inglés), con modos:
  `auditoria`, `reparar`, `deshacer`, `herramientas`, `demo`, `publica`, `puertos`, `sitio`, `secretos` y `vigilancia`.
- Auditoría en solo lectura con informe HTML y puntaje de 0 a 100 (actualizaciones, Defender, firewall, cifrado, RDP, SMBv1, cuentas, puertos, inicio).
- Reparador reversible: punto de restauración, exportación de registro/firewall y cuarentena; modo simulacro `-Simulacro`.
- Deshacer para restaurar la cuarentena previa.
- Herramientas offline: medidor y generador de contraseñas, hash SHA-1/256/384/512, detector de phishing, checklist de Windows, tabla de puertos y glosario.
- Instalador por usuario `Instalar-Faro.ps1` y desinstalador `Desinstalar-Faro.ps1`, con atajos de Escritorio y Menú Inicio e icono `faro.ico`.
- Instalador autocontenido `FARO-Instalador.ps1` con todos los archivos embebidos, más envoltura de doble clic `FARO-Instalador.bat`.
- Página web moderna `index.html` que une presentación, instalación y herramientas interactivas.
- Parámetro `-Help` con uso y ejemplos; versión visible en el menú.
- Documentación: `README.md`, `SECURITY.md`, `LICENSE` MIT y esta bitácora.

### Corregido
- Silenciado de errores en cmdlets sensibles a permisos (BitLocker, SMB, usuarios, oyentes TCP, ARP).
- Rutas correctas en las instrucciones de deshacer.
- Nombre de informes con segundos para evitar sobrescrituras.
- Etiqueta Mostrar/Ocultar en el campo de contraseña de la página de herramientas.
- Encabezados de la tabla de puertos en la página offline.

### Seguridad
- Sin `Invoke-Expression`, sin descargas remotas automáticas y sin telemetría.
- Red limitada a consultas públicas opcionales (`api.ipify.org`, `internetdb.shodan.io`).
- La reparación crea respaldo y punto de restauración antes de modificar algo.
