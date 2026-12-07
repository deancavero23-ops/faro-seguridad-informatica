# FARO Seguridad Informática

Herramienta educativa de ciberseguridad para Windows 10 / 11: auditoría en solo lectura, reparación reversible con respaldo, contraseñas, verificación de archivos (hash), detector de phishing, checklist de endurecimiento, puertos comunes y glosario. Todo en español y la mayor parte funciona sin conexión.

> FARO revisa tu PC, te dice qué corregir y lo repara con punto de restauración y copia de seguridad. La página web incluida (`index.html`) además trae las herramientas interactivas que corren en el navegador.

## Características

- **Auditoría [1]** sin modificar nada: actualizaciones, Defender, firewall, cifrado, RDP, SMBv1, cuentas, puertos y programas de inicio; informe HTML con puntaje.
- **Reparación [2]** con respaldo: punto de restauración, exportación de registro/firewall y cuarentena en vez de borrado. Modo simulacro (`-Simulacro`) para ver qué haría sin tocar el equipo.
- **Deshacer [3]** para restaurar los elementos puestos en cuarentena.
- **Herramientas [4]**: medidor y generador de contraseñas, hash de archivos y textos, detector de phishing, checklist de Windows, tabla de puertos y glosario.
- **Red [6] [7]**: IP pública, DNS en uso, puertos visibles y escaneo de equipos propios de la red.
- **Sitios [8]**: DNS/SPF/DMARC, TLS, cabeceras de seguridad y cookies.
- **Secretos [9]** y **vigilancia en vivo [W]**: claves/tokens olvidados en carpetas y monitoreo de conexiones nuevas.

## Requisitos

- Windows 10 u 11 de 64 bits.
- PowerShell 5.1 (ya viene incluido en Windows).
- No requiere internet para la auditoría, la reparación ni las herramientas locales.

## Instalación rápida (recomendada)

1. Extraer el contenido del paquete en una carpeta (no ejecutar desde adentro del ZIP).
2. Doble clic en **`FARO-Instalador.bat`**.
3. Doble clic en el atajo **FARO Seguridad Informática** del Escritorio.

Alternativa por línea de comandos, desde la carpeta extraída:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\FARO-Instalador.ps1
```

Uso directo, sin instalar:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\Faro.ps1
```

Si Windows muestra el aviso azul de SmartScreen: **Más información → Ejecutar de todas formas** (el script no tiene firma digital, pero es legible y local).

## Uso del menú principal

| Opción | Qué hace | Privilegios |
| --- | --- | --- |
| [1] Auditoría | Informe HTML con puntaje de seguridad | Sin administrador |
| [2] Reparar | Aplica correcciones con respaldo previo | Ejecutar como administrador |
| [3] Deshacer | Restaura elementos en cuarentena | Sin administrador |
| [4] Herramientas | Página de contraseñas, hash y phishing | Sin administrador |
| [5] Demo | Muestra un informe de ejemplo | Sin administrador |
| [6] IP pública y DNS | Datos de red pública | Sin administrador |
| [7] Puertos abiertos | Escanea solo equipos propios de la red | Sin administrador |
| [8] Análisis de sitio | DNS, TLS y cabeceras de seguridad | Sin administrador |
| [9] Secretos olvidados | Busca claves y tokens en una carpeta | Sin administrador |
| [W] Vigilancia en vivo | Registra conexiones a puertos sospechosos | Sin administrador |

Parámetros útiles:

```powershell
.\Faro.ps1 -Modo auditoria          # solo el informe de auditoría
.\Faro.ps1 -Modo reparar -Simulacro # muestra qué haría sin modificar nada
.\Faro.ps1 -Modo demo               # informe de ejemplo
```

## Página web incluida

`index.html` es una página autocontenida (sin dependencias externas obligatorias) con:

- Presentación, características y pasos de instalación.
- Herramientas interactivas: medidor/generador de contraseñas, hash SHA-1/256/384/512, detector de phishing, checklist de Windows, tabla de puertos y glosario.
- Las herramientas se procesan en el navegador; no envían datos a ningún servidor.

Abrir con doble clic en el archivo `index.html` o desde el atajo **FARO - Página web**.

## Estructura del paquete

| Archivo | Función |
| --- | --- |
| `Faro.ps1` | Aplicación principal (menú y todos los módulos) |
| `Instalar-Faro.ps1` | Instalador por usuario: copia archivos, crea atajos y entrada de desinstalación |
| `Desinstalar-Faro.ps1` | Desinstalador: quita atajos, registro y carpeta; conserva informes y respaldos |
| `FARO-Instalador.ps1` | Instalador autocontenido: lleva todos los archivos embebidos y se autoextrae |
| `FARO-Instalador.bat` | Envoltura de doble clic para el instalador autocontenido |
| `Faro-Herramientas.html` | Página de herramientas offline embebida en la opción [4] del menú |
| `index.html` | Página moderna con presentación y herramientas interactivas |
| `faro.ico` | Icono de los atajos del Escritorio y del Menú Inicio |
| `Leer.txt` | Guía bilingüe rápida (español / inglés) |

## Privacidad y seguridad

- La auditoría y la reparación no dependen de internet; no hay cuentas ni telemetría.
- Los informes quedan en el Escritorio y los respaldos en `Documentos\FARO-Respaldo\<fecha>`.
- La reparación crea un punto de restauración antes de aplicar cambios y usa cuarentena en lugar de borrado definitivo.
- Es una herramienta educativa: complementa, no reemplaza, el sentido común ni el soporte técnico profesional.

## Desinstalación

Configuración → Aplicaciones → FARO Seguridad Informática → Desinstalar, o ejecutar `Desinstalar-Faro.ps1`. Los informes y respaldos se conservan para decidir qué hacer con ellos.

## Licencia

MIT (uso libre con atribución); ver el texto de licencia que acompaña el paquete.
