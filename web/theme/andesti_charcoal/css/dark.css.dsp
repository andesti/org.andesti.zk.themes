<%@ page contentType="text/css;charset=UTF-8" %>
<%@ taglib uri="http://www.zkoss.org/dsp/web/core" prefix="c" %>
<%@ taglib uri="http://www.idempiere.org/dsp/web/util" prefix="u" %>
<%-- Modo oscuro de andesti_charcoal: base comun + tonos de la paleta --%>
<c:include page="~./theme/andesti_base/css/dark-base.css.dsp" />

:root:root {
	--at-brand: #7a7a7a;
	--at-strong: #9f9f9f;  <%-- texto de acento y links (AA sobre superficies oscuras) --%>
	--at-strong-hover: #b7b7b7;
	--at-fill: #6b6b6b;  <%-- botones primarios (texto blanco AA) --%>
	--at-fill-hover: #5e5e5e;
	--at-soft: #2c2f34;  <%-- seleccion y anillo de foco --%>
	--at-hover: #21252a;
	--at-tint: #191d23;  <%-- zebra --%>
}

<c:include page="~./theme/andesti_base/css/accent-dark.css.dsp" />
