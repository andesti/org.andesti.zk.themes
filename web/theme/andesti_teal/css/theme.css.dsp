<%@ page contentType="text/css;charset=UTF-8" %>
<%@ taglib uri="http://www.zkoss.org/dsp/web/core" prefix="c" %>
<%@ taglib uri="http://www.idempiere.org/dsp/web/util" prefix="u" %>
<%-- Tema andesti_teal (turquesa Atlas). Toda la estructura vive en andesti_base;
     aqui solo la paleta. Los tokens van DESPUES de la base para ganar la cascada. --%>
<c:include page="~./theme/andesti_base/css/base.css.dsp" />

:root {
	--at-brand: #27b1ae;          <%-- marca: linea de acento, subrayados, barras --%>
	--at-strong: #137573;         <%-- botones primarios, links, seleccion (AA sobre blanco) --%>
	--at-strong-hover: #0f5f5d;
	--at-soft: #d5f0ef;           <%-- fondo de seleccion y anillo de foco --%>
	--at-hover: #ecf8f7;          <%-- hover de filas, menus y botones --%>
	--at-tint: #f4fafa;           <%-- zebra --%>
	--at-radius: 6px;
}

<%-- Acento por SysConfig ANDESTI_THEME_ACCENT_COLOR (opcional) --%>
<c:include page="~./theme/andesti_base/css/accent.css.dsp" />

<%-- Ajustes propios del cliente (hook oficial v13, siempre incluido) --%>
<c:include page="fragment/custom.css.dsp" />
