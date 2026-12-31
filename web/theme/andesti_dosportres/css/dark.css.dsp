<%@ page contentType="text/css;charset=UTF-8" %>
<%@ taglib uri="http://www.zkoss.org/dsp/web/core" prefix="c" %>
<%@ taglib uri="http://www.idempiere.org/dsp/web/util" prefix="u" %>
<%-- Modo oscuro de andesti_dosportres: base comun + tonos de la paleta --%>
<c:include page="~./theme/andesti_base/css/dark-base.css.dsp" />

:root:root {
	--at-brand: #f3a683;
	--at-strong: #f3a683;  <%-- texto de acento y links (AA sobre superficies oscuras) --%>
	--at-strong-hover: #f6bca2;
	--at-fill: #5f6c7a;  <%-- botones primarios (texto blanco AA) --%>
	--at-fill-hover: #545f6b;
	--at-soft: #473936;  <%-- seleccion y anillo de foco --%>
	--at-hover: #2e292b;
	--at-tint: #1d1e23;  <%-- zebra --%>
}

<c:include page="~./theme/andesti_base/css/accent-dark.css.dsp" />
