<%@ page contentType="text/css;charset=UTF-8" %>
<%@ taglib uri="http://www.zkoss.org/dsp/web/core" prefix="c" %>
<%@ taglib uri="http://www.idempiere.org/dsp/web/util" prefix="u" %>
<%-- Tema andesti_dosportres (Dos por Tres). Toda la estructura vive en andesti_base;
     aqui solo la paleta. Los tokens van DESPUES de la base para ganar la cascada. --%>
<c:include page="~./theme/andesti_base/css/base.css.dsp" />

:root {
	--at-brand: #f3a683;          <%-- marca: linea de acento, subrayados, barras --%>
	--at-strong: #2c3e50;         <%-- botones primarios, links, seleccion (AA sobre blanco) --%>
	--at-strong-hover: #1d2b38;
	--at-soft: #e4e8f6;           <%-- fondo de seleccion y anillo de foco --%>
	--at-hover: #f1f3fb;          <%-- hover de filas, menus y botones --%>
	--at-tint: #f6f7fc;           <%-- zebra --%>
	--at-radius: 8px;
}

<%-- Acento por SysConfig ANDESTI_THEME_ACCENT_COLOR (opcional) --%>
<c:include page="~./theme/andesti_base/css/accent.css.dsp" />

<%-- Ajustes propios del cliente (hook oficial v13, siempre incluido) --%>
<c:include page="fragment/custom.css.dsp" />
