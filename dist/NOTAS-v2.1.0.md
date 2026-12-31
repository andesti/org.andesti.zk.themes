Primera versión descargable de los temas AndesTI para **iDempiere 13**: 7 paletas sobre una base común.

## Qué incluye
- Temas: `andesti_teal`, `andesti_orange`, `andesti_platinum`, `andesti_charcoal`, `andesti_almond`, `andesti_red`, `andesti_dosportres`.
- Modo oscuro y densidad compacta, con botones en la cabecera.
- Gadgets Indicadores y Documentos pendientes.
- Color de acento, tamaño de etiqueta y textos del login configurables sin recompilar.

## Instalación
1. Descarga el `.jar` de esta página e instálalo desde Apache Felix Web Console (**Bundles → Install/Update**).
2. Ejecuta **Refresh Packages** sobre `org.adempiere.ui.zk`. ⚠️ Desconecta a los usuarios conectados.
3. En System Configurator, a nivel **System**, pon `ZK_THEME` = `andesti_teal` (u otro tema).
4. Cierra sesión y recarga con Ctrl+F5.

Instálalo primero en un ambiente de pruebas. Guía completa, incluidos los gadgets: [README.md](https://github.com/andesti/org.andesti.zk.themes/blob/v2.1.0/README.md).

## Alcance de las pruebas
Probado en iDempiere 13 con PostgreSQL 16 y GardenWorld. Sin probar: SSO/MFA, las paletas `andesti_almond` y `andesti_dosportres` con sus colores propios, y el rendimiento de los gadgets con volumen real.

## Verificación
SHA-256: `9e51effa7e52a981ff2cc22c5b37ef2d0e22b6307927491ff12cab16f19f0211`

## Licencia
GPL v2. Incluye adaptaciones de [Soropeza Theme](https://github.com/sergioropeza/com.soropeza.theme), © Sergio Oropeza, GPL-2.0-or-later.
