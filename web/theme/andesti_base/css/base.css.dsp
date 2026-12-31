<%@ page contentType="text/css;charset=UTF-8" %>
<%@ taglib uri="http://www.zkoss.org/dsp/web/core" prefix="c" %>
<%@ taglib uri="http://www.idempiere.org/dsp/web/util" prefix="u" %>
<%-- ============================================================
     AndesTI base theme (iDempiere 13 / ZK 10)
     Compartido por todas las paletas andesti_*. Cada paleta solo
     define sus tokens --at-* en su propio theme.css.dsp DESPUES de
     incluir este archivo; aqui van los valores por defecto (teal).
     ============================================================ --%>

@font-face {
	font-family: 'Inter';
	font-style: normal;
	font-weight: 100 900;
	font-display: swap;
	src: url(${c:encodeURL('~./theme/andesti_base/fonts/Inter-latin-ext.woff2')}) format('woff2');
	unicode-range: U+0100-02BA, U+02BD-02C5, U+02C7-02CC, U+02CE-02D7, U+02DD-02FF, U+0304, U+0308, U+0329, U+1D00-1DBF, U+1E00-1E9F, U+1EF2-1EFF, U+2020, U+20A0-20AB, U+20AD-20C0, U+2113, U+2C60-2C7F, U+A720-A7FF;
}
@font-face {
	font-family: 'Inter';
	font-style: normal;
	font-weight: 100 900;
	font-display: swap;
	src: url(${c:encodeURL('~./theme/andesti_base/fonts/Inter-latin.woff2')}) format('woff2');
	unicode-range: U+0000-00FF, U+0131, U+0152-0153, U+02BB-02BC, U+02C6, U+02DA, U+02DC, U+0304, U+0308, U+0329, U+2000-206F, U+20AC, U+2122, U+2191, U+2193, U+2212, U+2215, U+FEFF, U+FFFD;
}

:root {
	<%-- ---- Tokens AndesTI (defaults = paleta teal; cada tema los sobreescribe) ---- --%>
	--at-brand: #27b1ae;          <%-- color de marca: linea de acento, subrayados, barras --%>
	--at-strong: #137573;         <%-- color fuerte: botones primarios, links, texto seleccionado (AA sobre blanco) --%>
	--at-strong-hover: #0f5f5d;
	--at-fill: var(--at-strong);             <%-- relleno con texto blanco (botones, marcas); en oscuro difiere de --at-strong --%>
	--at-fill-hover: var(--at-strong-hover);
	--at-soft: #d5f0ef;           <%-- fondo de seleccion / anillo de foco --%>
	--at-hover: #ecf8f7;          <%-- hover de filas, menus, botones de barra --%>
	--at-tint: #f4fafa;           <%-- zebra --%>
	--at-radius: 6px;

	<%-- ---- Neutros comunes ---- --%>
	--at-bg: #f5f7f9;
	--at-surface: #ffffff;
	--at-surface-muted: #f1f4f7;
	--at-text: #1f2933;
	--at-text-2: #3e4c59;
	--at-muted: #5b6b7b;
	--at-faint: #9aa5b1;
	--at-disabled: #b8c2cc;
	--at-border: #dfe4ea;
	--at-border-strong: #cfd7df;
	--at-danger: #b3262a;
	--at-danger-soft: #fdd9da;
	--at-danger-border: #f0b9a9;
	--at-mandatory-bg: #fff7f5;
	--at-success: #067647;
	--at-success-soft: #ecfdf3;
	--at-warning: #b54708;
	--at-warning-soft: #fffaeb;
	--at-highlight: #fff3b0;
	--at-tooltip-bg: #1f2933;     <%-- globos: siempre oscuros con texto blanco --%>
	--at-font: 'Inter', -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;

	<%-- ---- Variables del core ZK / iDempiere 13, derivadas de los tokens ---- --%>
	--zk-base-font-size: 13px;
	--zk-base-title-font-family: var(--at-font);
	--zk-base-content-font-family: var(--at-font);
	--zk-scrollbar-background-color: transparent;
	--zk-scrollbar-bar-background-color: var(--at-border-strong);
	--zk-scrollbar-bar-hover-background: var(--at-faint);
	--zk-color-primary: var(--at-fill);

	--zk-mask-background-color: var(--at-surface);
	--zk-mesh-cell-focus-box-shadow-color: transparent;
	--zk-toolbar-button-background-color: transparent;
	--zk-toolbar-button-checked-color: var(--at-strong);
	--zk-toolbar-button-checked-background-color: var(--at-soft);

	--zk-body-background-color: var(--at-bg);
	--zk-body-text-color: var(--at-text);
	--zk-icon-font-family: FontAwesome;

	--zk-screen-font-size-x-large: 15px;
	--zk-screen-font-size-large: 14px;
	--zk-screen-font-size-medium: 13px;
	--zk-screen-font-size-small: 13px;
	--zk-mobile-font-size: 15px;

	--zk-attachment-drag-border-color: var(--at-brand);
	--zk-frozen-background-color: var(--at-surface);

	--zk-adwindow-status-background-color: var(--at-surface);
	--zk-adwindow-docstatus-error-color: var(--at-danger);
	--zk-adwindow-breadcrumb-background-color: var(--at-surface);
	--zk-adwindow-breadcrumb-border-color: var(--at-border);
	--zk-adwindow-detailpane-grid-south-background-color: var(--at-surface);
	--zk-adwindow-sub-tab-border-color: var(--at-muted);
	--zk-adwindow-activity-card-border-color: var(--at-border);
	--zk-adwindow-mobile-overflow-active-background-color: var(--at-hover);

	--zk-appmenu-link-color: var(--at-text);
	--zk-appmenu-link-hover-background-color: var(--at-hover);
	--zk-appmenu-link-hover-color: var(--at-text);
	--zk-appmenu-search-toggle-border-color: var(--at-border-strong);
	--zk-appmenu-highlight-background-color: var(--at-highlight);

	--zk-borderlayout-collapsed-hover-shadow-color: rgba(0,0,0,0.08);
	--zk-borderlayout-slide-shadow-color: rgba(0,0,0,0.12);
	--zk-borderlayout-collapsed-background-color: var(--at-surface-muted);
	--zk-borderlayout-splitter-button-color: var(--at-muted);
	--zk-borderlayout-splitter-background-color: var(--at-bg);

	--zk-button-os-hover-color: var(--at-strong);
	--zk-button-os-hover-background-color: var(--at-hover);
	--zk-button-focus-border-color-local: var(--at-brand);
	--zk-button-sorttab-shadow-color: transparent;
	--zk-button-sorttab-color: var(--at-text-2);
	--zk-button-sorttab-border-color: var(--at-border-strong);
	--zk-button-sorttab-text-shadow-color: transparent;
	--zk-button-cancel-background-color: var(--at-surface);
	--zk-button-cancel-color: var(--at-text-2);
	--zk-button-cancel-hover-background-color: var(--at-bg);
	--zk-button-cancel-hover-color: var(--at-text);
	--zk-button-disabled-icon-color: var(--at-disabled);
	--zk-button-ok-icon-color: #ffffff;

	--zk-desktop-header-background-color: var(--at-surface);
	--zk-desktop-header-border-color: var(--at-border);
	--zk-desktop-header-hover-background-color: var(--at-hover);
	--zk-desktop-header-hover-color: var(--at-text);
	--zk-desktop-tab-toolbar-hover-background-color: var(--at-hover);
	--zk-desktop-tab-toolbar-hover-shadow-color: transparent;
	--zk-desktop-column-border-color: var(--at-border);
	--zk-desktop-column-background-color: var(--at-bg);
	--zk-desktop-toolbar-icon-color: var(--at-text-2);

	--zk-drill-window-field-color: var(--at-muted);

	--zk-field-editor-button-icon-color: var(--at-muted);
	--zk-field-editor-button-hover-icon-color: var(--at-strong);
	--zk-field-editor-chosenbox-focus-background-color: var(--at-surface);
	--zk-field-editor-chosenbox-focus-border-color: var(--at-brand);
	--zk-field-editor-grid-combobox-focus-button-border-color: var(--at-brand);
	--zk-field-editor-image-border-color: var(--at-border);
	--zk-field-editor-html-border-color: var(--at-border-strong);
	--zk-field-editor-html-hover-border-color: var(--at-muted);
	--zk-field-editor-mandatory-border-color: var(--at-danger-border);
	--zk-field-editor-mandatory-label-color: var(--at-danger);
	--zk-field-editor-action-hover-background-color: var(--at-hover);
	--zk-field-editor-fullsize-image-border-color: var(--at-border);
	--zk-field-editor-fullsize-image-background-color: var(--at-surface);

	--zk-find-window-popup-background-color: var(--at-surface);
	--zk-find-window-popup-shadow-color: rgba(0,0,0,0.12);
	--zk-find-window-popup-mobile-shadow-color: rgba(0,0,0,0.15);
	--zk-find-window-menu-text-color: var(--at-text);
	--zk-find-window-transparent-color: transparent;
	--zk-find-window-item-hover-gradient-start-color: var(--at-hover);
	--zk-find-window-item-hover-gradient-end-color: var(--at-hover);
	--zk-find-window-delete-hover-gradient-start-color: var(--at-danger-soft);
	--zk-find-window-delete-hover-gradient-end-color: var(--at-danger-soft);
	--zk-find-window-item-active-background-color: var(--at-soft);
	--zk-find-window-item-separator-border-color: var(--at-surface-muted);
	--zk-find-window-delete-text-color: var(--at-danger);
	--zk-find-window-delete-hover-text-color: var(--at-danger);
	--zk-find-window-separator-gradient-mid-color: var(--at-border);
	--zk-find-window-checkbox-checked-color: var(--at-strong);

	--zk-font-icons-error-message-color: var(--at-danger);
	--zk-font-icons-exclamation-message-color: #c47a00;
	--zk-font-icons-info-message-color: var(--at-strong);
	--zk-font-icons-question-message-color: var(--at-strong);

	--zk-form-busy-dialog-background-color: transparent;
	--zk-form-busy-dialog-box-background-color: transparent;
	--zk-form-busy-dialog-image-background-color: transparent;
	--zk-form-busy-dialog-label-color: var(--at-text-2);
	--zk-form-status-border-color: var(--at-border);

	--zk-gadget-panel-header-border-color: var(--at-border);
	--zk-gadget-panel-icon-color: var(--at-muted);
	--zk-gadget-panel-icon-hover-color: var(--at-text);
	--zk-gadget-dashboard-widget-border-color: var(--at-border);
	--zk-gadget-recent-item-text-color: var(--at-text);
	--zk-gadget-recent-item-hover-background-color: var(--at-hover);
	--zk-gadget-views-button-hover-text-color: var(--at-text);
	--zk-gadget-mandatory-process-background-color: var(--at-danger);
	--zk-gadget-mandatory-process-text-color: white;
	--zk-gadget-performance-indicator-background-color: var(--at-surface-muted);
	--zk-gadget-performance-indicator-border-color: var(--at-border);
	--zk-gadget-performance-title-background-color: var(--at-surface-muted);
	--zk-gadget-favorite-button-border-color: var(--at-border-strong);
	--zk-gadget-help-popup-background-color: var(--at-tooltip-bg);
	--zk-gadget-help-popup-text-color: white;

	--zk-grid-header-background-color: var(--at-surface-muted);
	--zk-grid-header-border-color: var(--at-border);
	--zk-grid-row-indicator-color: var(--at-text-2);
	--zk-grid-highlight-background-color: var(--at-soft);
	--zk-grid-transparent-color: transparent;
	--zk-grid-body-background-color: var(--at-surface);
	--zk-grid-content-text-color: var(--at-text);
	--zk-grid-content-hover-text-color: var(--at-text);
	--zk-grid-sort-active-background-color: var(--at-soft);
	--zk-grid-row-cell-border-color: var(--at-border);

	--zk-group-row-background-color: var(--at-bg);
	--zk-group-header-text-color: var(--at-text);
	--zk-group-inner-background-color: var(--at-surface);
	--zk-group-list-header-border-color: var(--at-border);

	--zk-help-window-title-color: var(--at-text);
	--zk-help-window-tabs-color: var(--at-strong);
	--zk-help-window-content-border-color: var(--at-border);
	--zk-help-window-tab-header-background-color: var(--at-surface-muted);
	--zk-help-window-tab-name-color: var(--at-text);
	--zk-help-window-fields-color: var(--at-strong);
	--zk-help-window-content-link-color: var(--at-strong);
	--zk-help-window-left-link-color: var(--at-text);
	--zk-help-window-row-hover-background-color: var(--at-hover);

	--zk-info-window-panel-background-color: var(--at-bg);

	--zk-input-element-attachment-border-color: var(--at-border);
	--zk-input-element-attachment-background-color: var(--at-surface-muted);
	--zk-input-element-combobox-disabled-color: var(--at-text-2);
	--zk-input-element-combobox-text-disabled-background-color: var(--at-surface-muted);
	--zk-input-element-focus-background-color: var(--at-surface);
	--zk-input-element-readonly-background-color: var(--at-surface-muted);
	--zk-input-element-disabled-color: var(--at-text-2);
	--zk-input-element-border-color: var(--at-border-strong);
	--zk-input-element-datebox-button-color: var(--at-muted);
	--zk-input-element-hover-background-color: var(--at-hover);
	--zk-input-element-hover-icon-color: var(--at-strong);
	--zk-input-element-checkbox-focus-border-color: var(--at-brand);
	--zk-input-element-checkbox-focus-color: var(--at-strong);
	--zk-input-element-label-color: var(--at-text);

	--zk-login-window-background-color: var(--at-surface);
	--zk-login-box-background-color: var(--at-surface);
	--zk-login-header-text-color: var(--at-text);
	--zk-login-label-color: var(--at-text-2);
	--zk-login-side-panel-background-color: var(--at-surface);

	--zk-menu-tree-disabled-color: var(--at-disabled);
	--zk-menu-tree-disabled-border-color: var(--at-border);

	--zk-parameter-process-bottom-border-color: var(--at-border);
	--zk-parameter-process-placeholder-color: var(--at-surface);

	--zk-setup-wizard-finished-background-color: #cdeedc;
	--zk-setup-wizard-skipped-background-color: #e6f4ea;
	--zk-setup-wizard-delayed-background-color: #d6e6f5;
	--zk-setup-wizard-in-progress-background-color: #fff1c2;
	--zk-setup-wizard-pending-background-color: #fff8dc;
	--zk-setup-wizard-progress-border-color: var(--at-border);

	--zk-toolbar-popup-window-border-color: var(--at-border);
	--zk-toolbar-popup-arrow-shadow-color: rgba(0,0,0,0.15);
	--zk-toolbar-popup-arrow-background-color: var(--at-surface);
	--zk-toolbar-popup-arrow-side-border-color: transparent;

	--zk-toolbar-depressed-border-color: var(--at-soft);
	--zk-toolbar-depressed-background-color: var(--at-soft);
	--zk-toolbar-button-text-color: var(--at-text-2);
	--zk-toolbar-button-focus-text-color: var(--at-strong);
	--zk-toolbar-button-focus-background-color: var(--at-soft);

	--zk-tree-cell-text-color: var(--at-text);
	--zk-tree-moveitem-inset-border-shadow-color: var(--at-surface-muted);
	--zk-tree-moveitem-inset-shadow-color: var(--at-faint);

	--zk-window-modal-background-color: var(--at-surface);
	--zk-window-transparent-color: transparent;
	--zk-window-header-color: var(--at-text);
	--zk-window-embedded-header-color: var(--at-text);
	--zk-window-dialog-footer-background-color: var(--at-bg);
	--zk-window-dialog-footer-shadow-color: transparent;
	--zk-window-quickform-readonly-color: var(--at-text-2);
	--zk-window-quickform-current-row-border-color: var(--at-brand);
}

html,body {
	margin: 0;
	padding: 0;
	height: 100%;
	width: 100%;
	background-color: var(--zk-body-background-color);
	color: var(--zk-body-text-color);
	font-family: var(--zk-base-content-font-family);
	-webkit-font-smoothing: antialiased;
	-moz-osx-font-smoothing: grayscale;
	overflow: hidden;
}

.z-html p{
	margin:0px;
}

.z-initing {
	background-image: url(../images/zssosepowered.png) !important;
}

[class*="z-"]:not([class*="z-icon-"]):not([class*="z-group-icon-"]) {
	font-family: var(--zk-base-content-font-family);
}
@media screen and (min-device-width: 2500px) {
	[class*="z-"]:not([class*="z-icon-"]):not([class*="z-group-icon-"]) {
		font-size: var(--zk-screen-font-size-x-large);
	}
}
@media screen and (max-device-width: 2499px) {
	[class*="z-"]:not([class*="z-icon-"]):not([class*="z-group-icon-"]) {
		font-size: var(--zk-screen-font-size-large);
	}
}
@media screen and (max-device-width: 1899px) {
	[class*="z-"]:not([class*="z-icon-"]):not([class*="z-group-icon-"]) {
		font-size: var(--zk-screen-font-size-medium);
	}
}
@media screen and (max-device-width: 1399px) {
	[class*="z-"]:not([class*="z-icon-"]):not([class*="z-group-icon-"]) {
		font-size: var(--zk-screen-font-size-small);
	}
}

<%-- Mobile/Tablet --%>
.tablet-scrolling {
	-webkit-overflow-scrolling: touch;
}
.mobile [class*="z-"]:not([class*="z-icon-"]):not([class*="z-group-icon-"]) {
	font-size: var(--zk-mobile-font-size);
}
.mobile [class*="z-icon-"]:not([class*="xyz"]), .mobile [class*="z-group-icon-"] {
	font-size: var(--zk-mobile-font-size);
}

<%-- vbox fix for firefox --%>
table.z-vbox > tbody > tr > td > table {
	width: 100%;
}

<%-- decorate file drop area --%>
.attachment-drag-entered {
	border: 5px dashed var(--zk-attachment-drag-border-color) !important;
}

<%-- Fragments del core iDempiere 13 (copias con variables, sin colores quemados) --%>
<c:include page="~./theme/andesti_base/css/fragment/login.css.dsp" />
<c:include page="~./theme/andesti_base/css/fragment/desktop.css.dsp" />
<c:include page="~./theme/andesti_base/css/fragment/application-menu.css.dsp" />
<c:include page="~./theme/andesti_base/css/fragment/gadget.css.dsp" />
<c:include page="~./theme/andesti_base/css/fragment/toolbar.css.dsp" />
<c:include page="~./theme/andesti_base/css/fragment/button.css.dsp" />
<c:include page="~./theme/andesti_base/css/fragment/adwindow.css.dsp" />
<c:include page="~./theme/andesti_base/css/fragment/grid.css.dsp" />
<c:include page="~./theme/andesti_base/css/fragment/input-element.css.dsp" />
<c:include page="~./theme/andesti_base/css/fragment/tree.css.dsp" />
<c:include page="~./theme/andesti_base/css/fragment/field-editor.css.dsp" />
<c:include page="~./theme/andesti_base/css/fragment/group.css.dsp" />
<c:include page="~./theme/andesti_base/css/fragment/tab.css.dsp" />
<c:include page="~./theme/andesti_base/css/fragment/menu-tree.css.dsp" />
<c:include page="~./theme/andesti_base/css/fragment/info-window.css.dsp" />
<c:include page="~./theme/andesti_base/css/fragment/window.css.dsp" />
<c:include page="~./theme/andesti_base/css/fragment/form.css.dsp" />
<c:include page="~./theme/andesti_base/css/fragment/toolbar-popup.css.dsp" />
<c:include page="~./theme/andesti_base/css/fragment/setup-wizard.css.dsp" />
<c:include page="~./theme/andesti_base/css/fragment/about.css.dsp" />
<c:include page="~./theme/andesti_base/css/fragment/tab-editor.css.dsp" />
<c:include page="~./theme/andesti_base/css/fragment/find-window.css.dsp" />
<c:include page="~./theme/andesti_base/css/fragment/help-window.css.dsp" />
<c:include page="~./theme/andesti_base/css/fragment/drill-window.css.dsp" />
<c:include page="~./theme/andesti_base/css/fragment/borderlayout.css.dsp" />
<c:include page="~./theme/andesti_base/css/fragment/parameter-process.css.dsp" />
<c:include page="~./theme/andesti_base/css/fragment/window-size.css.dsp" />
<c:include page="~./theme/andesti_base/css/fragment/font-icons.css.dsp" />
<c:include page="~./theme/andesti_base/css/fragment/keikai.css.dsp" />

<%-- Capa AndesTI: diseño moderno (estructura, tipografia, componentes) --%>
<c:include page="~./theme/andesti_base/css/andesti.css.dsp" />

<%-- Componentes: formularios, grillas, login, gadgets y densidad --%>
<c:include page="~./theme/andesti_base/css/components.css.dsp" />
