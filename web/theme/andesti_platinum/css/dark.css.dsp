<%@ page contentType="text/css;charset=UTF-8" %>
<%@ taglib uri="http://www.zkoss.org/dsp/web/core" prefix="c" %>
<%@ taglib uri="http://www.idempiere.org/dsp/web/util" prefix="u" %>
<%-- Modo oscuro de andesti_platinum: base comun + tonos de la paleta --%>
<c:include page="~./theme/andesti_base/css/dark-base.css.dsp" />

:root:root {
	--at-brand: #6096ba;
	--at-strong: #7da9c6;  <%-- texto de acento y links (AA sobre superficies oscuras) --%>
	--at-strong-hover: #9ebed4;
	--at-fill: #4e6c8f;  <%-- botones primarios (texto blanco AA) --%>
	--at-fill-hover: #455f7e;
	--at-soft: #263542;  <%-- seleccion y anillo de foco --%>
	--at-hover: #1e2831;
	--at-tint: #181e25;  <%-- zebra --%>
}

<c:include page="~./theme/andesti_base/css/accent-dark.css.dsp" />
