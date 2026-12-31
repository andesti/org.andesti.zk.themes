<%@ page contentType="text/css;charset=UTF-8" %>
<%@ taglib uri="http://www.zkoss.org/dsp/web/core" prefix="c" %>
<%@ taglib uri="http://www.idempiere.org/dsp/web/util" prefix="u" %>
<%-- Modo oscuro de andesti_orange: base comun + tonos de la paleta --%>
<c:include page="~./theme/andesti_base/css/dark-base.css.dsp" />

:root:root {
	--at-brand: #ed7132;
	--at-strong: #f08853;  <%-- texto de acento y links (AA sobre superficies oscuras) --%>
	--at-strong-hover: #f4a67e;
	--at-fill: #b4511c;  <%-- botones primarios (texto blanco AA) --%>
	--at-fill-hover: #9e4719;
	--at-soft: #452d24;  <%-- seleccion y anillo de foco --%>
	--at-hover: #2e2422;
	--at-tint: #1c1d21;  <%-- zebra --%>
}

<c:include page="~./theme/andesti_base/css/accent-dark.css.dsp" />
