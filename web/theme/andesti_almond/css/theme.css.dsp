<%@ page contentType="text/css;charset=UTF-8" %>
<%@ taglib uri="http://www.zkoss.org/dsp/web/core" prefix="c" %>
<%@ taglib uri="http://www.idempiere.org/dsp/web/util" prefix="u" %>
<%-- Tema andesti_almond (calido tierra). Toda la estructura vive en andesti_base;
     aqui solo la paleta. Los tokens van DESPUES de la base para ganar la cascada. --%>
<c:include page="~./theme/andesti_base/css/base.css.dsp" />

:root {
	--at-brand: #b08968;          <%-- marca: linea de acento, subrayados, barras --%>
	--at-strong: #7f5a3a;         <%-- botones primarios, links, seleccion (AA sobre blanco) --%>
	--at-strong-hover: #65482e;
	--at-soft: #ecdfd2;           <%-- fondo de seleccion y anillo de foco --%>
	--at-hover: #f7f1ea;          <%-- hover de filas, menus y botones --%>
	--at-tint: #faf6f2;           <%-- zebra --%>
	--at-radius: 6px;
}

<%-- Acento por SysConfig ANDESTI_THEME_ACCENT_COLOR (opcional) --%>
<c:include page="~./theme/andesti_base/css/accent.css.dsp" />

<%-- Ajustes propios del cliente (hook oficial v13, siempre incluido) --%>
<c:include page="fragment/custom.css.dsp" />
