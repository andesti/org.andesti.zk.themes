# Temas AndesTI para iDempiere 13 (v2.0)

Bundle único (`org.andesti.zk.themes`) con **7 temas ZK nombrados** que conviven con el
`iceblue_c` del core. Se activan por `ZK_THEME` (nivel System o por Cliente/tenant).

Desde la versión 2.0 todos los temas comparten una **base común** (`andesti_base`) y cada
tema solo aporta su paleta (unas 10 líneas de tokens CSS), su `preference.zul`, los `.zul`
que el core busca por nombre de tema y sus imágenes.

---

## 1. Catálogo

| Tema (`ZK_THEME`) | Marca (`--at-brand`) | Fuerte (`--at-strong`) | Notas |
|---|---|---|---|
| `andesti_teal`       | `#27b1ae` | `#137573` | turquesa Atlas (default de la base) |
| `andesti_orange`     | `#ed7132` | `#b4511c` | naranja |
| `andesti_platinum`   | `#6096ba` | `#274c77` | azul acero |
| `andesti_charcoal`   | `#595959` | `#3a3a3a` | monocromo |
| `andesti_almond`     | `#b08968` | `#7f5a3a` | cálido tierra |
| `andesti_red`        | `#f94144` | `#b3262a` | rojo |
| `andesti_dosportres` | `#f3a683` | `#2c3e50` | cliente Dos por Tres: acento coral, radio 8 px |

`--at-brand` se usa en la línea de acento de la barra superior, subrayado de pestañas y barra
de la fila seleccionada. `--at-strong` es un tono más oscuro del mismo color con contraste AA
sobre blanco: botones primarios, links y texto seleccionado.

## 2. Diseño (v2.0)

- Fuente **Inter** empaquetada en el jar (woff2, subsets latin y latin-ext). No depende de internet.
- Texto base **13 px** en todas las pantallas (14/15 px en monitores grandes), etiquetas 12 px
  en gris `#5b6b7b` (contraste ≥ 4,5:1).
- Barra superior **blanca y plana** con línea de acento de 3 px del color del tema; logo a color.
- Campos editables blancos con borde fino y radio 6 px; bloqueados en gris; obligatorios con
  tinte suave; foco con anillo del color del tema.
- Botones con jerarquía: **primario** (OK, Guardar, Nuevo, Acción del documento) en `--at-strong`;
  **secundario** (Cancelar, Ignorar, Ayuda, Reiniciar) blanco con borde; **destructivo** (Eliminar)
  en rojo.
- Grillas: cabecera gris claro, filas de 32 px, zebra suave, fila seleccionada con barra lateral.
- Login de pantalla partida (imagen a la izquierda, formulario con etiquetas sobre el campo).

## 3. Estructura

```
web/theme/
  andesti_base/                 <- compartido (NO es un tema seleccionable)
    css/base.css.dsp            tokens por defecto + variables --zk-* del core + includes
    css/andesti.css.dsp         capa de diseño AndesTI (solo usa tokens --at-*)
    css/fragment/*.css.dsp      fragments del core iDempiere 13 (iceblue_c), sin cambios de color
    fonts/Inter-*.woff2
    images/login-side.jpg       imagen lateral del login (una sola copia)
    zul/desktop/header.zul      cabecera con logo del tenant
    zul/login/*.zul             paneles del login; login-top.zul trae el logo/favicon del tenant
    zul/calendar/*              divtab, divarrow, calendar.css
  andesti_<paleta>/
    css/theme.css.dsp           include de la base + tokens --at-* de la paleta
    css/fragment/custom.css.dsp hook para ajustes del cliente (siempre incluido al final)
    css/theme{ie,moz,saf}.css.dsp
    preference.zul              registra el nombre del tema
    zul/desktop/desktop.zul     -> incluye header.zul de la base
    zul/login/login.zul         -> incluye los paneles de la base
    zul/calendar/*.zul          -> macros/css de la base
    zul/dashboard/*.zul         copias del core
    images/                     iconos del core + header-logo.png, login-logo.png, icon.png
```

Las carpetas `images/` de cada tema se mantienen porque iDempiere resuelve los iconos como
`~./theme/{ZK_THEME}/images/...`. Con `ZK_THEME_USE_FONT_ICON_FOR_IMAGE = Y` casi no se usan.

## 4. Generar el .jar

```bash
./build.sh            # -> dist/org.andesti.zk.themes_<version>.jar
```

En Windows (PowerShell), desde la raíz del repo:

```powershell
jar --create --file org.andesti.zk.themes_2.0.0.jar --manifest META-INF\MANIFEST.MF metainfo web
```

## 5. Instalar en Apache Felix Web Console

1. **Bundles → Install/Update** → subir el `.jar`.
2. Queda como **Fragment / Resolved** (los fragments no pasan a *Active*; es normal).
3. **Refresh Packages** sobre el host `org.adempiere.ui.zk`.
   > Desconecta a los usuarios conectados y fuerza recarga.

Alternativa como directorio explotado (imágenes reemplazables por FTP): copiar la carpeta del
repo a `plugins/` e instalar con `reference:file:/ruta/plugins/org.andesti.zk.themes`.

## 6. Activar un tema

System Configurator → `ZK_THEME` = nombre del tema, p. ej. `andesti_teal`.
- Nivel **System** → todos los clientes.
- Nivel **Cliente** → ese tenant usa ese tema; los demás siguen con el suyo o el default.

Luego cerrar sesión y recargar con Ctrl+F5. Si no toma, ejecutar **Reinicia Cache**.
Si `ZK_THEME` apunta a un tema inexistente, iDempiere cae a `iceblue_c`.

## 7. Imágenes y logos

| Imagen | Cómo se define | Notas |
|---|---|---|
| Logo del topbar | Logo de la Organización (AD_OrgInfo), si no Logo Web / Logo del Cliente; si no, `ZK_LOGO_SMALL`; si no, `images/header-logo.png` del tema | Ahora puede ser a color (barra blanca) |
| Logo del login | Logo / Logo Web del Grupo Empresarial System; si no, `ZK_LOGO_LARGE`; si no, `images/login-logo.png` | |
| Favicon | Logo Web / Logo del Grupo Empresarial System; si no, `ZK_BROWSER_ICON`; si no, `images/icon.png` | |
| Imagen lateral del login | SysConfig `ZK_LOGIN_SIDE_IMAGE` (URL o `data:`); si no, `andesti_base/images/login-side.jpg` | vertical, se recorta a `cover` |
| Fondo de la barra superior | SysConfig `ZK_DESKTOP_HEADER_BACKGROUND_COLOR` | default blanco |

## 8. Agregar una paleta nueva

1. Copiar `web/theme/andesti_teal` como `web/theme/andesti_<nuevo>`.
2. En `preference.zul` cambiar `"andesti_teal"` por `"andesti_<nuevo>"` (es la única referencia
   al nombre; los `.zul` apuntan a `andesti_base`).
3. En `css/theme.css.dsp` ajustar los 7 tokens. Regla: `--at-strong` debe tener contraste ≥ 4,5:1
   sobre blanco; `--at-soft` / `--at-hover` / `--at-tint` son el mismo tono a ~15 %, ~8 % y ~4 %.
4. Agregar el `javascript-module` en `metainfo/zk/lang-addon.xml`.
   ⚠️ El `lang-addon.xml` **no debe tener `<!DOCTYPE>`**: el parser de ZK v13 lo rechaza y
   `/webui` no arranca.
5. Activar con `ZK_THEME = andesti_<nuevo>`.

## 9. Personalizar

- Cambios de diseño para todos los temas: `andesti_base/css/andesti.css.dsp`.
- Cambios de un solo cliente: `andesti_<tema>/css/fragment/custom.css.dsp` (gana la cascada).
- Variables del core (`--zk-*`) se derivan de los tokens en `base.css.dsp`; si un componente del
  core sale con un color raro, buscar ahí la variable antes de agregar reglas con `!important`.
- iDempiere 13 también permite una hoja de estilo extra por tenant/rol/usuario desde la ventana
  **Theme Variation** (`AD_UserDefTheme`), útil para retoques sin redeploy.
