# Changelog

Todas las cambios notables de FARO Seguridad Informática se documentan acá.
Formato basado en [Keep a Changelog](https://keepachangelog.com/es-1.1.0/) y versionado semántico.

## [1.1.2] — 2026-12-07

### Agregado
- Opción de menú **[A]** y modo `-Modo alerta`: ubica la carpeta de la extensión, muestra los pasos de carga y puede abrirla junto con `chrome://extensions`.
- Instalador autocontenido con la extensión embebida (17 payloads); el instalador la copia a `Programs\FARO\Extension-Faro-Alerta-Phishing`.

### Mejorado
- Todo el conjunto queda en el mismo paquete: auditoría, reparación reversible, herramientas web, red/DNS, análisis de sitio, marcador y extensión de phishing.

## [1.1.1] — 2026-12-07

### Agregado
- Extensión de navegador Manifest V3 `extension/Faro-Alerta-Phishing` para Chrome / Edge: análisis automático ALTO / MEDIO / BAJO en cada sitio, insignia de color en el icono, aviso flotante en ALTO/MEDIO y ventana emergente con el detalle. No envía la URL ni datos a internet.
- El instalador local copia la extensión a `Programs\FARO\Extension-Faro-Alerta-Phishing`; el desinstalador la elimina con el resto de la carpeta.

### Mejorado
- Paquete ZIP con la carpeta de la extensión incluida y guía de carga manual en `LEER-EXTENSION.txt`.

## [1.1.0] — 2026-12-07

### Agregado
- Red y DNS: geolocalización aproximada por IP (ciudad, región, país), proveedor/ASN vía `ipapi.co`, latencia de DNS públicos de referencia (1.1.1.1 y 8.8.8.8) comparada con el DNS local, aviso si el DNS local no responde o tarda más de 250 ms, y detección de IPv6 global activa.
- Análisis de sitio: puntaje de suplantación (phishing) del dominio con nivel ALTO / MEDIO / BAJO (IP literal, punycode `xn--`, `@` en la URL, exceso de subdominios o guiones, palabras gancho y acortadores de URL), más cadena de redirecciones HTTP(S) de hasta 5 saltos con aviso cuando es larga (3 o más).
- Alerta de phishing al navegar: marcador `Faro-Alerta-Phishing.bookmarklet.txt` que, desde cualquier página ya abierta, muestra un aviso flotante con el nivel y las señales detectadas; corre 100% en el equipo y no envía la URL a ningún servidor.
- Panel web de phishing con nivel ALTO / MEDIO / BAJO y puntaje, además del código del marcador dentro de la pestaña Detector.

### Mejorado
- Módulo de IP pública: contexto geográfico y de proveedor, además de los puertos expuestos.
- Módulo de sitio: la evaluación de riesgo corre incluso si el dominio no resuelve.

### Seguridad
- El marcador solo lee el DOM de la página actual: no hace peticiones de red ni guarda datos.

### Corregido
- Versión 1.1.0 visible en el menú y en la entrada de desinstalación.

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
