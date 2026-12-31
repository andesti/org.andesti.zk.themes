<%@ page contentType="text/css;charset=UTF-8" %>
<%@ taglib uri="http://www.zkoss.org/dsp/web/core" prefix="c" %>
<%@ taglib uri="http://www.idempiere.org/dsp/web/util" prefix="u" %>
<%-- ============================================================
     Modo oscuro AndesTI, comun a todas las paletas. No se carga por defecto:
       - cada usuario lo activa con el boton de la cabecera (js/andesti/theme-switch.js), o
       - el administrador en Theme Customization (AD_UserDef_Theme): Theme = andesti_<paleta>,
         Stylesheet = /css/dark.css.dsp
     Cada tema tiene su css/dark.css.dsp, que incluye este archivo y define los tonos de su paleta.
     Se usa :root:root para ganar a los tokens claros sin depender del orden de carga.

     Adaptado de Soropeza Theme for iDempiere (https://github.com/sergioropeza/com.soropeza.theme)
     Copyright (C) Sergio Oropeza - GPL-2.0-or-later. Modificado por AndesTI.
     ============================================================ --%>
:root:root {
	color-scheme: dark;

	--at-bg: #0f1216;
	--at-surface: #161a20;
	--at-surface-muted: #212732;
	--at-text: #e4e7ec;
	--at-text-2: #c5ccd6;
	--at-muted: #a2abb8;
	--at-faint: #8a94a3;
	--at-disabled: #596270;
	--at-border: #2a313c;
	--at-border-strong: #3a4350;
	--at-danger: #f97066;
	--at-danger-soft: #3a2024;
	--at-danger-border: #7a3a3a;
	--at-mandatory-bg: #261c20;
	--at-success: #47cd89;
	--at-success-soft: #18302a;
	--at-warning: #fdb022;
	--at-warning-soft: #352b1e;
	--at-highlight: #5a4a1a;
	--at-tooltip-bg: #2a313c;
	--at-shadow-md: 0 6px 16px rgba(0,0,0,0.40), 0 1px 3px rgba(0,0,0,0.30);

	<%-- variables de ZK que en modo claro conservan el valor del core --%>
	--zk-color-background1: var(--at-bg);
	--zk-color-background3: var(--at-surface);
	--zk-color-primary-dark: var(--at-fill-hover);
	--zk-color-primary-light: var(--at-strong);
	--zk-color-primary-lighter: var(--at-hover);
	--zk-color-accent: var(--at-brand);
	--zk-color-accent3: var(--at-tooltip-bg);
	--zk-color-grey-dark: var(--at-border-strong);
	--zk-color-grey-light: var(--at-border);
	--zk-color-grey-lighter: var(--at-surface-muted);
	--zk-text-color-default: var(--at-text);
	--zk-text-color-light: var(--at-muted);
	--zk-text-color-lighter: var(--at-muted);
	--zk-text-color-active: var(--at-strong);
	--zk-hover-background-color: var(--at-hover);
	--zk-selected-background-color: var(--at-soft);
	--zk-selected-hover-background-color: var(--at-soft);
	--zk-selected-focus-background-color: var(--at-soft);
	--zk-checked-background-color: var(--at-surface);
	--zk-errorbox-background-color: var(--at-danger-soft);
	--zk-inputgroup-text-background-color: var(--at-surface-muted);
	--zk-searchbox-popup-background-color: var(--at-surface);
	--zk-mesh-title-color: var(--at-text-2);
	--zk-mesh-title-background-color: var(--at-surface-muted);
	--zk-mesh-title-hover-color: var(--at-text);
	--zk-mesh-title-hover-background-color: var(--at-surface-muted);
	--zk-mesh-title-active-color: var(--at-text);
	--zk-mesh-title-active-background-color: var(--at-soft);
	--zk-mesh-title-border-color: var(--at-border);
	--zk-mesh-content-border-color: var(--at-border);
	--zk-mesh-stripe-background-color: var(--at-tint);
	--zk-mesh-foot-background-color: var(--at-bg);
	--zk-input-border-color: var(--at-border-strong);
	--zk-input-background-color: var(--at-surface);
	--zk-input-readonly-background-color: var(--at-surface-muted);
	--zk-input-disable-background-color: var(--at-surface-muted);
	--zk-button-disable-background-color: var(--at-surface-muted);
	--zk-container-background: var(--at-surface);
	--zk-container-border-color: var(--at-border);
	--zk-splitter-background-color: var(--at-bg);
	--zk-paging-background-color: var(--at-surface);
	--zk-scrollbar-background-color: transparent;
	--zk-scrollbar-bar-background-color: var(--at-border-strong);
	--zk-scrollbar-bar-hover-background: var(--at-faint);
	--zk-setup-wizard-finished-background-color: #18302a;
	--zk-setup-wizard-skipped-background-color: #1b2b25;
	--zk-setup-wizard-delayed-background-color: #1d2a3a;
	--zk-setup-wizard-in-progress-background-color: #3a3118;
	--zk-setup-wizard-pending-background-color: #2e2a1b;
}

<%-- cabecera: ignora ZK_DESKTOP_HEADER_BACKGROUND_COLOR; los logos se diseñan para fondo blanco --%>
.desktop-header { background-color: var(--at-surface) !important; }
.desktop-header-left .desktop-header-logo, .desktop-header-left #logo { background: #ffffff; border-radius: 6px; padding: 3px 6px; box-sizing: border-box; }
.z-frozen { background: var(--at-bg); }

<%-- fondos claros fijados en linea desde Java (DateRangeEditor, LinkWindow, WChat, find window, Mask...) --%>
[style*="background: white"], [style*="background-color: white"],
[style*="background-color: #fff"], [style*="background-color:#fff"],
[style*="background-color: #FFF"], [style*="background-color: #e4e4e4"],
<%-- el navegador normaliza a rgb() los colores fijados por JavaScript --%>
[style*="background-color: rgb(255, 255, 255)"], [style*="background: rgb(255, 255, 255)"],
[style*="background-color: rgb(228, 228, 228)"] {
	background: var(--at-surface) !important;
}
[style*="color:black"], [style*="color: black"],
[style*="color: #000000"], [style*="color:#000000"], [style*="color: #000;"], [style*="color:#000;"],
[style*=" color: rgb(0, 0, 0)"], [style^="color: rgb(0, 0, 0)"] {
	color: var(--at-text) !important;
}

<%-- los logs de procesos usan <font color="#0000FF"> --%>
font[color="#0000FF" i], font[color="#00F" i], font[color="blue" i], font[color="#000080" i], font[color="navy" i] {
	color: var(--at-strong) !important;
}
font[color="#FF0000" i], font[color="#F00" i],
[style*="color: red"], [style*="color:red"], font[color="red"] {
	color: var(--at-danger) !important;
}

input::placeholder, textarea::placeholder { color: var(--at-faint); }

<%-- iconos PNG dibujados para fondo claro --%>
.toolbar-button img, .menu-href img, .z-tab-image, .z-treecell img {
	filter: brightness(1.15) contrast(.95);
}

<%-- gadgets HTML y ayuda suelen traer texto negro propio --%>
.help-content, .help-content p, .z-html {
	color: var(--at-text);
}
