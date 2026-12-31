<%@ page contentType="text/css;charset=UTF-8" %>
<%@ taglib uri="http://www.zkoss.org/dsp/web/core" prefix="c" %>
<%@ taglib uri="http://www.idempiere.org/dsp/web/util" prefix="u" %>
<%-- Acento opcional: SysConfig ANDESTI_THEME_ACCENT_COLOR (nivel System, #RGB o #RRGGBB).
     Vacio o invalido = paleta del tema. Solo llega al CSS un hexadecimal validado caracter a caracter.
     Los demas tonos se derivan; la luminosidad de --at-strong se limita para mantener contraste AA
     con texto blanco aunque el acento sea claro. Tecnica de validacion adaptada de Soropeza Theme
     (Copyright (C) Sergio Oropeza, GPL-2.0-or-later). --%>
<c:set var="atAccent" value="${c:trim(u:sysConfig('ANDESTI_THEME_ACCENT_COLOR', ''))}"/>
<c:set var="atAccentOk" value="${c:startsWith(atAccent, '#') and (c:length(atAccent) == 7 or c:length(atAccent) == 4)}"/>
<c:if test="${atAccentOk}"><c:forEach var="i" begin="1" end="${c:length(atAccent) - 1}"><c:if test="${c:indexOf('0123456789abcdefABCDEF', c:substring(atAccent, i, i + 1)) < 0}"><c:set var="atAccentOk" value="${false}"/></c:if></c:forEach></c:if>
<c:if test="${atAccentOk}">
:root {
	--at-brand: ${atAccent};
	--at-strong: color-mix(in srgb, ${atAccent} 55%, #000000);
	--at-strong-hover: color-mix(in srgb, var(--at-strong) 82%, #000000);
	--at-soft: color-mix(in srgb, ${atAccent} 18%, #ffffff);
	--at-hover: color-mix(in srgb, ${atAccent} 8%, #ffffff);
	--at-tint: color-mix(in srgb, ${atAccent} 4%, #ffffff);
}
@supports (color: oklch(from red l c h)) {
	:root { --at-strong: oklch(from ${atAccent} min(l, 0.5) c h); }
}
</c:if>
