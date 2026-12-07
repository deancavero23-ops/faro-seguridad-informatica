# Política de seguridad / Security policy

## Versiones compatibles / Supported versions

| Versión | Estado |
| --- | --- |
| 1.0.x | Compatible y recibe correcciones |
| < 1.0.0 | Sin mantenimiento |

## Reportar una vulnerabilidad / Reporting a vulnerability

FARO es una herramienta educativa que corre localmente. Si encontrás un problema de seguridad en el propio script (por ejemplo, una inyección, una elevación de privilegios no intencional o una fuga de datos), reportalo de forma privada:

1. En el repo, pestaña **Security → Report a vulnerability** (GitHub Private Advisory), o
2. **Issues** públicos solo para fallos que no exponen credenciales ni datos del equipo.

No publiques claves, tokens, contraseñas ni contenido de respaldos en el reporte.

## Qué se considera alcance / In scope

- `Faro.ps1` y los instaladores (`Instalar-Faro.ps1`, `FARO-Instalador.ps1`).
- Las páginas `index.html` y `Faro-Herramientas.html` (procesan todo en el navegador).
- Manejo de respaldos, cuarentena y punto de restauración.

Fuera de alcance: vulnerabilidades de terceros (Windows, navegadores, servicios consultados por los modulos [6] y [8]), y uso indebido de la herramienta contra equipos que no son propios.

## Respuesta / Response time

- Confirmación del reporte: dentro de los 7 días.
- Evaluación y corrección preliminar: dentro de los 30 días para problemas graves.
- Las correcciones se publican en una nueva versión con nota en `CHANGELOG.md`.

## Diseño de privacidad ya aplicado / Privacy design

- Sin `Invoke-Expression`, sin descargas remotas automáticas y sin telemetría.
- Las únicas consultas de red son públicas y opcionales: `api.ipify.org` (IP pública) e `internetdb.shodan.io` (exposición del propio IP), en el módulo [6].
- Los respaldos quedan solo en `Documentos\FARO-Respaldo`; no se suben a ningún servicio.
