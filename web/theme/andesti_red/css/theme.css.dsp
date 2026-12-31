<%@ page contentType="text/css;charset=UTF-8" %>
<%@ taglib uri="http://www.zkoss.org/dsp/web/core" prefix="c" %>
<%@ taglib uri="http://www.idempiere.org/dsp/web/util" prefix="u" %>
<%-- Tema andesti_red (rojo). Toda la estructura vive en andesti_base;
     aqui solo la paleta. Los tokens van DESPUES de la base para ganar la cascada. --%>
<c:include page="~./theme/andesti_base/css/base.css.dsp" />

:root {
	--at-brand: #f94144;          <%-- marca: linea de acento, subrayados, barras --%>
	--at-strong: #b3262a;         <%-- botones primarios, links, seleccion (AA sobre blanco) --%>
	--at-strong-hover: #8f1e22;
	--at-soft: #fdd9da;           <%-- fondo de seleccion y anillo de foco --%>
	--at-hover: #fef0f0;          <%-- hover de filas, menus y botones --%>
	--at-tint: #fff6f6;           <%-- zebra --%>
	--at-radius: 6px;
}

<%-- Acento por SysConfig ANDESTI_THEME_ACCENT_COLOR (opcional) --%>
<c:include page="~./theme/andesti_base/css/accent.css.dsp" />

<%-- Ajustes propios del cliente (hook oficial v13, siempre incluido) --%>
<c:include page="fragment/custom.css.dsp" />
