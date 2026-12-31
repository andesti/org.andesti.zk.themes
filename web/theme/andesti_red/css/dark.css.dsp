<%@ page contentType="text/css;charset=UTF-8" %>
<%@ taglib uri="http://www.zkoss.org/dsp/web/core" prefix="c" %>
<%@ taglib uri="http://www.idempiere.org/dsp/web/util" prefix="u" %>
<%-- Modo oscuro de andesti_red: base comun + tonos de la paleta --%>
<c:include page="~./theme/andesti_base/css/dark-base.css.dsp" />

:root:root {
	--at-brand: #f94144;
	--at-strong: #fb7275;  <%-- texto de acento y links (AA sobre superficies oscuras) --%>
	--at-strong-hover: #fc9598;
	--at-fill: #bb3e41;  <%-- botones primarios (texto blanco AA) --%>
	--at-fill-hover: #a53739;
	--at-soft: #482328;  <%-- seleccion y anillo de foco --%>
	--at-hover: #2f1e24;
	--at-tint: #1d1b21;  <%-- zebra --%>
}

<c:include page="~./theme/andesti_base/css/accent-dark.css.dsp" />
