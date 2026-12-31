# Temas AndesTI para iDempiere 13

Siete temas ZK para la interfaz web de iDempiere 13, sobre una base común: modo oscuro, densidad
compacta, gadgets de escritorio y login configurable. Se instalan como un solo fragment OSGi
(`org.andesti.zk.themes`) y conviven con el `iceblue_c` del core.

- [Requisitos](#requisitos)
- [Instalación](#instalación)
- [Configuración opcional](#configuración-opcional)
- [Actualizar o desinstalar](#actualizar-o-desinstalar)
- [Problemas frecuentes](#problemas-frecuentes)
- [Compilar](#compilar)
- [Qué se adaptó de Soropeza Theme](#qué-se-adaptó-de-soropeza-theme)
- [Licencia](#licencia)

## Requisitos

- iDempiere **13** (el fragment exige `org.adempiere.ui.zk` `[13.0.0,14.0.0)`; no sirve para la 12 ni la 14).
- Acceso a Apache Felix Web Console o a la carpeta del servidor, y al rol **System Administrator**.
- Un navegador actualizado (el CSS usa `:has()` y `color-mix()`).

## Instalación

> ⚠️ Instálalo primero en un ambiente de pruebas. El paso 3 desconecta a los usuarios conectados.

1. Descarga el `.jar` desde [Releases](https://github.com/andesti/org.andesti.zk.themes/releases) o
   [compílalo](#compilar).
2. En Apache Felix Web Console, **Bundles → Install/Update**, sube el `.jar`. Debe quedar como
   **Fragment / Resolved**; un fragment nunca pasa a *Active*.
3. Ejecuta **Refresh Packages** sobre `org.adempiere.ui.zk`.
4. Entra como System y en **System Configurator** pon `ZK_THEME` a nivel **System** con uno de estos valores:

   | Tema | Estilo |
   |---|---|
   | `andesti_teal` | turquesa |
   | `andesti_orange` | naranja |
   | `andesti_platinum` | azul acero |
   | `andesti_charcoal` | gris monocromo |
   | `andesti_almond` | tierra |
   | `andesti_red` | rojo |
   | `andesti_dosportres` | coral y azul oscuro |

5. Cierra sesión y recarga con **Ctrl+F5**.

**Comprobación:** el login muestra la imagen lateral y, dentro del sistema, la cabecera tiene dos
botones nuevos junto a "Cerrar sesión" (tema y densidad).

`ZK_THEME` es **global**: en iDempiere 13 un valor a nivel Cliente no tiene efecto. Para dar un aspecto
distinto a un cliente, rol o usuario, ver la
[sección 6 de la guía](ANDESTI-THEMES-README.md#6-activar-un-tema).

## Configuración opcional

| Qué | Dónde | Valor |
|---|---|---|
| Color de acento | System Configurator, `ANDESTI_THEME_ACCENT_COLOR` | `#RGB` o `#RRGGBB` |
| Tamaño de etiquetas | System Configurator, `ANDESTI_THEME_LABEL_FONT_SIZE` | `11` a `16` |
| Etiqueta sobre el campo | System Configurator, `ZK_FIELD_LABEL_ABOVE_INPUT` | `Y` |
| Imagen del login | System Configurator, `ZK_LOGIN_SIDE_IMAGE` | URL de la imagen |
| Textos del login | Ventana Mensajes, `ANDESTI_LoginTitle` y `ANDESTI_LoginSubtitle` | texto traducible; `-` lo oculta |

Los System Configurator van a nivel System. Después: **Reinicia Cache** y Ctrl+F5; si no toma, reinicia iDempiere.

### Gadgets del escritorio

No aparecen solos. Crea un registro de contenido de tablero (`PA_DashboardContent`) por cada uno:

| Gadget | Ruta ZUL |
|---|---|
| Indicadores | `/zul/andesti/indicadores.zul` |
| Documentos pendientes | `/zul/andesti/pendientes.zul` |

Marca *Show in Dashboard* y además *Show in Login*, o da acceso al rol. Consultan documentos al abrir
el escritorio: en bases grandes mide antes el rendimiento en una copia.

La guía completa (logos, paletas nuevas, personalización por cliente, estructura) está en
[ANDESTI-THEMES-README.md](ANDESTI-THEMES-README.md).

## Actualizar o desinstalar

- **Actualizar:** repite los pasos 1 a 3 con el `.jar` nuevo y recarga con Ctrl+F5.
- **Desinstalar:** pon `ZK_THEME` = `iceblue_c`, desactiva los registros de los gadgets, desinstala el
  bundle y ejecuta **Refresh Packages** sobre `org.adempiere.ui.zk`.

El bundle no crea tablas ni modifica datos; lo que registres en las ventanas se quita a mano.

## Problemas frecuentes

| Síntoma | Causa y solución |
|---|---|
| Sigue el tema `iceblue_c` | Nombre mal escrito en `ZK_THEME`, o falta **Refresh Packages** |
| Log: `The theme andesti_... does not exist` con el bundle instalado | Caché OSGi vieja: detén iDempiere, mueve fuera `configuration/org.eclipse.osgi` y arranca |
| Colores o textos anteriores | Reinicia Cache y Ctrl+F5 |
| No aparece un gadget | Falta *Show in Login* o el acceso del rol |
| El modo oscuro no se mantiene en otro equipo | La preferencia se guarda en cada navegador, no en el usuario |

## Compilar

Requiere un JDK 17 o superior. El resultado queda en `dist/`.

```bash
./build.sh
```

En PowerShell:

```powershell
jar --create --file org.andesti.zk.themes_2.1.0.jar --manifest META-INF\MANIFEST.MF metainfo web zul LICENSE
```

## Qué se adaptó de Soropeza Theme

La versión 2.1 incorpora código e ideas de
[**Soropeza Theme for iDempiere**](https://github.com/sergioropeza/com.soropeza.theme),
© **Sergio Oropeza**, GPL-2.0-or-later. Gracias a Sergio por publicarlo como software libre.

| Adaptado de Soropeza Theme | Archivo aquí | Qué cambiamos |
|---|---|---|
| Modo oscuro | `web/theme/andesti_base/css/dark-base.css.dsp` y `dark.css.dsp` de cada tema | Nuestros tokens y tonos para las 7 paletas |
| Botones de tema y densidad | `web/js/andesti/theme-switch.js` | Adaptado para actuar solo con los temas `andesti_*` |
| Estilos de formularios, listas, login y densidad compacta | `web/theme/andesti_base/css/components.css.dsp` | Tokens, selectores y valores; más componentes del CSS de ZK cubiertos |
| Gadget Indicadores | `zul/andesti/indicadores.zul` | El facturado se calcula sin impuestos |
| Gadget Documentos pendientes | `zul/andesti/pendientes.zul` | Integrado a nuestro diseño |
| Validación del color de acento | `web/theme/andesti_base/css/accent.css.dsp` y `accent-dark.css.dsp` | Tonos derivados para nuestros tokens |
| Textos del login desde Mensajes | `web/theme/andesti_base/zul/login/login-left.zul` | Mensajes propios, sobre nuestra imagen |

Cada archivo base derivado lleva la atribución en su cabecera.

**No se incorporó:** el formulario Java de configuración y sus 2Packs, la cabecera de color y el gadget
Performance.

**De AndesTI:** las siete paletas, la base por tokens, el diseño de la v2.0 y la imagen lateral del login.
**De iDempiere:** los fragments CSS, los `.zul` y los iconos copiados del tema `iceblue_c`.

## Licencia

GPL v2, la misma de iDempiere. Texto completo en [LICENSE](LICENSE). Si redistribuyes o modificas estos
temas, conserva los avisos de copyright, incluidos los de Sergio Oropeza.
