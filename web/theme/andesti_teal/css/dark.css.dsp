<%@ page contentType="text/css;charset=UTF-8" %>
<%@ taglib uri="http://www.zkoss.org/dsp/web/core" prefix="c" %>
<%@ taglib uri="http://www.idempiere.org/dsp/web/util" prefix="u" %>
<%-- Modo oscuro de andesti_teal: base comun + tonos de la paleta --%>
<c:include page="~./theme/andesti_base/css/dark-base.css.dsp" />

:root:root {
	--at-brand: #27b1ae;
	--at-strong: #3db9b6;  <%-- texto de acento y links (AA sobre superficies oscuras) --%>
	--at-strong-hover: #6ecac8;
	--at-fill: #137573;  <%-- botones primarios (texto blanco AA) --%>
	--at-fill-hover: #116765;
	--at-soft: #1a3b3f;  <%-- seleccion y anillo de foco --%>
	--at-hover: #182b30;
	--at-tint: #171f24;  <%-- zebra --%>
}

<c:include page="~./theme/andesti_base/css/accent-dark.css.dsp" />
