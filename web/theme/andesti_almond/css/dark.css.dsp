<%@ page contentType="text/css;charset=UTF-8" %>
<%@ taglib uri="http://www.zkoss.org/dsp/web/core" prefix="c" %>
<%@ taglib uri="http://www.idempiere.org/dsp/web/util" prefix="u" %>
<%-- Modo oscuro de andesti_almond: base comun + tonos de la paleta --%>
<c:include page="~./theme/andesti_base/css/dark-base.css.dsp" />

:root:root {
	--at-brand: #b08968;
	--at-strong: #be9e83;  <%-- texto de acento y links (AA sobre superficies oscuras) --%>
	--at-strong-hover: #ceb6a2;
	--at-fill: #876446;  <%-- botones primarios (texto blanco AA) --%>
	--at-fill-hover: #77583e;
	--at-soft: #383230;  <%-- seleccion y anillo de foco --%>
	--at-hover: #272628;
	--at-tint: #1b1d22;  <%-- zebra --%>
}

<c:include page="~./theme/andesti_base/css/accent-dark.css.dsp" />
