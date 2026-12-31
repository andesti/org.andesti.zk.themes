<%@ page contentType="text/css;charset=UTF-8" %>
<%@ taglib uri="http://www.zkoss.org/dsp/web/core" prefix="c" %>
<%@ taglib uri="http://www.idempiere.org/dsp/web/util" prefix="u" %>
<%-- Variante oscura de accent.css.dsp (mismo SysConfig y misma validacion).
     Tecnica de validacion adaptada de Soropeza Theme (Copyright (C) Sergio Oropeza, GPL-2.0-or-later). --%>
<c:set var="atAccent" value="${c:trim(u:sysConfig('ANDESTI_THEME_ACCENT_COLOR', ''))}"/>
<c:set var="atAccentOk" value="${c:startsWith(atAccent, '#') and (c:length(atAccent) == 7 or c:length(atAccent) == 4)}"/>
<c:if test="${atAccentOk}"><c:forEach var="i" begin="1" end="${c:length(atAccent) - 1}"><c:if test="${c:indexOf('0123456789abcdefABCDEF', c:substring(atAccent, i, i + 1)) < 0}"><c:set var="atAccentOk" value="${false}"/></c:if></c:forEach></c:if>
<c:if test="${atAccentOk}">
:root:root {
	--at-brand: color-mix(in srgb, ${atAccent} 80%, #ffffff);
	--at-strong: color-mix(in srgb, ${atAccent} 50%, #ffffff);
	--at-strong-hover: color-mix(in srgb, ${atAccent} 35%, #ffffff);
	--at-fill: color-mix(in srgb, ${atAccent} 60%, #000000);
	--at-fill-hover: color-mix(in srgb, var(--at-fill) 86%, #000000);
	--at-soft: color-mix(in srgb, ${atAccent} 22%, #161a20);
	--at-hover: color-mix(in srgb, ${atAccent} 11%, #161a20);
	--at-tint: color-mix(in srgb, ${atAccent} 3%, #161a20);
}
@supports (color: oklch(from red l c h)) {
	:root:root {
		--at-strong: oklch(from ${atAccent} max(l, 0.74) c h);
		--at-fill: oklch(from ${atAccent} clamp(0.46, l, 0.5) c h);
	}
}
</c:if>
