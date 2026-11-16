<%@ page contentType="text/css;charset=UTF-8" %>
<%@ taglib uri="http://www.zkoss.org/dsp/web/core" prefix="c" %>
<%@ taglib uri="http://www.idempiere.org/dsp/web/util" prefix="u" %>
<%-- andesti_dosportres: ajustes puntuales del cliente. Se incluye al final de theme.css.dsp
     (gana la cascada). Usar tokens --at-* en vez de colores fijos cuando sea posible. --%>

<%-- Dos por Tres: acento coral en pestañas y seleccion, botones mas redondeados --%>
.z-button:not(.editor-button):not(.btn-negate):not(.z-toolbarbutton), .login-btn.z-button { border-radius: 8px !important; }
.z-tab-selected, .z-tab.z-tab-selected, .desktop-tabbox .z-tab-selected { border-bottom-color: var(--at-brand) !important; }
