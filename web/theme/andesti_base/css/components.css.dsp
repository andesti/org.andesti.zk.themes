<%@ page contentType="text/css;charset=UTF-8" %>
<%@ taglib uri="http://www.zkoss.org/dsp/web/core" prefix="c" %>
<%@ taglib uri="http://www.idempiere.org/dsp/web/util" prefix="u" %>
<%-- ============================================================
     Componentes AndesTI: formularios, grillas, barra de ventana, login,
     dashboard, densidad compacta. Solo usa tokens --at-*.

     Adaptado de Soropeza Theme for iDempiere
     (https://github.com/sergioropeza/com.soropeza.theme)
     Copyright (C) Sergio Oropeza - GPL-2.0-or-later.
     Modificado por AndesTI: tokens, selectores y valores.
     ============================================================ --%>
:root {
	--at-radius-lg: 10px;
	--at-shadow-md: 0 4px 12px rgba(16,24,40,0.10), 0 1px 3px rgba(16,24,40,0.06);
}

<%-- ===== 0. FONDOS Y DEGRADADOS QUE EL CSS DE ZK TRAE FIJOS: todos a tokens ===== --%>
.desktop-layout.z-borderlayout, .z-borderlayout, .z-center, .z-south, .z-north, .z-east, .z-west { background-color: var(--at-surface); }
.desktop-left-column.z-west, .desktop-right-column.z-east, .desktop-layout > .z-borderlayout-body, .desktop-layout.z-borderlayout { background-color: var(--at-bg); }
.login-window.z-borderlayout, .login-window .z-center { background-color: var(--at-surface); }
.z-west-splitter, .z-east-splitter, .z-north-splitter, .z-south-splitter { background: var(--at-bg) !important; background-image: none !important; border-color: var(--at-border); }
.z-panel-head { background: transparent !important; background-image: none !important; border-bottom: 1px solid var(--at-border); }
.z-panel-head .z-panel-header { border-bottom: none !important; }
.z-panel .z-panel-body, .z-panel-noframe .z-panel-body, .z-panelchildren { background: transparent; }
.z-panel-icon { background: transparent !important; background-image: none !important; border: none !important; box-shadow: none !important; color: var(--at-muted); border-radius: 6px; }
.z-panel-icon:hover { background: var(--at-hover) !important; color: var(--at-strong); }
.adtab-grid .z-grid-body .z-row > .z-cell, .z-toolbarbutton, .z-toolbarbutton:hover, .z-toolbarbutton:active { background-image: none; }
.z-treerow .z-treecell, .z-row > .z-row-inner, .z-row > .z-cell, .z-grid-body, .z-tree-body, .z-listbox-body { background-color: transparent; }
.z-treecell { background-image: none !important; }
.window-container-toolbar, .z-toolbar-tabs { background: transparent !important; }
.desktop-layout .z-label, .desktop-layout .z-toolbarbutton-content, .desktop-layout [class*="z-icon-"], .desktop-layout .z-treecell-text { text-shadow: none; }
.calendar-toolbar .cm, .calendar-toolbar .cnt { background: transparent !important; }
.z-toolbarbutton .z-toolbarbutton-content { color: inherit; }
.calendar-toolbar [class*="z-icon-"], .z-calendars [class*="z-icon-"] { color: var(--at-text-2); }
.z-south-splitter [class*="z-icon-"], .z-north-splitter [class*="z-icon-"], .adwindow-gridview-detail > .z-south-header [class*="z-icon-"] { color: var(--at-muted); }
.z-row:hover > .z-cell, .z-row:hover > .z-row-inner, .z-listitem:hover > .z-listcell, .z-treerow:hover > .z-treecell { background-image: none !important; }
.z-west-splitter-button, .z-east-splitter-button, .z-north-splitter-button, .z-south-splitter-button,
.z-tabs-content, .window-container-toolbar.z-toolbar, .z-tabbox-icon, .calendar-toolbar .cnt, .z-calendars .z-row-inner, .dashboard-widget .z-row-inner { border-color: var(--at-border) !important; }
.z-popup-content { background: var(--at-surface) !important; background-image: none !important; border-color: var(--at-border) !important; }
.z-panel-head, .z-tab, .z-tab-selected, .z-tab-disabled { box-shadow: none !important; }
.z-listbox { background: var(--at-surface); }
.z-listitem, .z-listitem.z-listitem-odd, .z-listitem.z-listbox-odd { background: transparent !important; }
.z-listitem > .z-listcell { border-color: var(--at-border) !important; }
.z-listitem.z-listitem-selected > .z-listcell:first-child { border-left-color: var(--at-brand) !important; }
.z-paging .z-paging-text, .z-paging .z-paging-info { color: var(--at-muted); }
.z-south-header .z-borderlayout-icon, .z-north-header .z-borderlayout-icon, .z-east-header .z-borderlayout-icon, .z-west-header .z-borderlayout-icon { color: var(--at-muted); }
.z-listitem .z-listcell { background-color: transparent; background-image: none !important; }
.z-listcell-content { color: inherit; }
.z-listitem-checkable { background: var(--at-surface); border-color: var(--at-border-strong); }
.z-listitem-selected > .z-listcell > .z-listcell-content > .z-listitem-checkable { border-color: var(--at-fill); }
.z-listitem-selected .z-listitem-icon.z-icon-radio { color: var(--at-fill); }
.z-south-header, .z-north-header, .z-east-header, .z-west-header { background: var(--at-surface-muted) !important; background-image: none !important; border-color: var(--at-border) !important; color: var(--at-text); }
.z-paging { background: var(--at-surface); border-color: var(--at-border); color: var(--at-text-2); }
.z-paging-input { background: var(--at-surface); color: var(--at-text); border-color: var(--at-border-strong); }
.z-bandbox-popup, .z-combobox-popup { background: var(--at-surface); border-color: var(--at-border); color: var(--at-text); }
.z-listcell .z-label, .z-listcell [class*="z-icon-"]:not(.z-listitem-icon) { color: inherit; }
.z-frozen { background: var(--at-bg) !important; }
.z-tabbox-icon { background: var(--at-surface); color: var(--at-text-2); }
.z-tabbox-icon:hover { background: var(--at-hover); color: var(--at-strong); }
.z-tabbox-icon [class*="z-icon-"] { color: inherit; }
.z-listheader, .z-column, .z-auxheader, .z-footer, .z-foot { background-image: none; }
.help-content a { color: var(--at-strong); }

<%-- ===== 1. FORMULARIOS: etiqueta sobre el campo (SysConfig ZK_FIELD_LABEL_ABOVE_INPUT=Y) ===== --%>
.adwindow-form.form-label-above-input {
	--zk-input-height: 32px;
	--zk-combo-input-height: 32px;
	--zk-input-line-height: 20px;
	--zk-input-padding: 5px 10px;
}
.adwindow-form.form-label-above-input .z-row > .z-cell { padding: 6px 10px 8px !important; }
.adwindow-form.form-label-above-input td.form-label-above-input div.form-label { margin-bottom: 4px; }
.adwindow-form.form-label-above-input td.form-label-above-input div.form-label > span.z-label { font-weight: 500; }
.adwindow-form.form-label-above-input .editor-button, .adwindow-form.form-label-above-input .z-combobox-button,
.adwindow-form.form-label-above-input .z-datebox-button, .adwindow-form.form-label-above-input .z-bandbox-button { height: 32px; min-height: 32px; }

<%-- casillas: texto alineado con la marca, area de clic del alto del campo --%>
.adwindow-form .z-checkbox { display: inline-flex; align-items: flex-start; gap: 6px; }
.adwindow-form .z-checkbox > input[type="checkbox"] { flex-shrink: 0; margin-top: 2px; }
.adwindow-form .z-checkbox-content { line-height: 1.35; }
.adwindow-form.form-label-above-input .z-checkbox {
	align-items: center; min-height: 32px; padding: 0 8px; margin-left: -8px;
	border-radius: var(--at-radius); box-sizing: border-box;
}
.adwindow-form.form-label-above-input .z-checkbox:hover { background: var(--at-hover); }
.adwindow-form.form-label-above-input .z-checkbox > input[type="checkbox"] { margin-top: 0; }

<%-- tamaño de etiqueta configurable: SysConfig ANDESTI_THEME_LABEL_FONT_SIZE (11 a 16, nivel System) --%>
<c:set var="atLabelSize" value="${c:trim(u:sysConfig('ANDESTI_THEME_LABEL_FONT_SIZE', ''))}"/>
<c:if test="${atLabelSize == '11' or atLabelSize == '12' or atLabelSize == '13' or atLabelSize == '14' or atLabelSize == '15' or atLabelSize == '16'}">
.adwindow-form .field-label.z-label, .adwindow-form .form-label .z-label,
.adwindow-form.form-label-above-input td.form-label-above-input div.form-label > span.z-label,
.adwindow-form .z-checkbox-content { font-size: ${atLabelSize}px !important; }
</c:if>

<%-- grupos de campos (AD_FieldGroup) como tarjetas --%>
.adwindow-form tr:has(+ tr.z-group) > td { padding-bottom: 14px !important; }
.adwindow-form tr.z-group > td.z-group-inner { padding: 4px 0 !important; border: none !important; background: transparent !important; }
.adwindow-form tr.z-group .z-group-header-body {
	display: flex; align-items: center; gap: 8px; padding: 8px 12px;
	border: 1px solid var(--at-border); border-radius: var(--at-radius-lg); background: var(--at-bg);
}
.adwindow-form tr.z-group:hover .z-group-header-body { border-color: var(--at-border-strong); }

<%-- autocompletado de Chrome: sin fondo celeste --%>
input:-webkit-autofill, input:-webkit-autofill:hover {
	-webkit-text-fill-color: var(--at-text); box-shadow: 0 0 0 1000px var(--at-surface) inset !important;
}
input:-webkit-autofill:focus {
	-webkit-text-fill-color: var(--at-text); box-shadow: 0 0 0 1000px var(--at-surface) inset, 0 0 0 3px var(--at-soft) !important;
}

<%-- ===== 2. BARRA DE VENTANA: Guardar resaltado cuando hay cambios ===== --%>
.adwindow-toolbar .toolbar-button:has(.z-icon-Save):not([disabled]),
.adwindow-toolbar .toolbar-button:has(.z-icon-Save):not([disabled]) [class*="z-icon-"] { color: #fff; }
.adwindow-toolbar .toolbar-button:has(.z-icon-Save):not([disabled]) { background-color: var(--at-fill); }
.adwindow-toolbar .toolbar-button:has(.z-icon-Save):not([disabled]):hover { background-color: var(--at-fill-hover); }
.adwindow-breadcrumb .breadcrumb-record-info { font-variant-numeric: tabular-nums; }

<%-- ===== 3. GRILLAS ===== --%>
.adtab-grid .z-grid-body .z-cell, .z-listbox-body .z-listcell { font-variant-numeric: tabular-nums; }
.adtab-grid .z-grid-body tr.highlight > td.z-cell:first-child { box-shadow: inset 3px 0 0 var(--at-brand); }

<%-- ===== 4. LOGIN: SSO, MFA, cambio de clave y etiqueta sobre el campo ===== --%>
<%-- con ZK_FIELD_LABEL_ABOVE_INPUT=Y el core pone la etiqueta en su propia fila --%>
.login-box-body:has(td.login-label.form-label-above-input), .login-box-body:has(td.login-label.form-label-above-input) > tbody,
.login-box-body:has(td.login-label.form-label-above-input) > tbody > tr,
.login-box-body:has(td.login-label.form-label-above-input) > tbody > tr > td { display: block; width: 100% !important; box-sizing: border-box; }
.login-box-body:has(td.login-label.form-label-above-input) td.login-label { text-align: left; padding: 6px 0 4px !important; }
.login-box-body:has(td.login-label.form-label-above-input) td.login-label:has(> .z-label:empty) { display: none; }
<%-- filas cuyos campos estan todos ocultos: sin huecos (ZK las muestra de nuevo al hacerlos visibles) --%>
.login-box-body > tbody > tr:has(> td.login-field):not(:has(> td.login-field > :not([style*="display:none"]):not([style*="display: none"]))) { display: none; }
<%-- SSO: boton ancho, secundario, con separador sobre el primero --%>
.login-box-body > tbody > tr:has(.sso-login-btn) { display: block; }
.login-box-body > tbody > tr:has(.sso-login-btn) > td:not(:has(.sso-login-btn)) { display: none; }
.login-box-body td:has(> .sso-login-btn) { display: block !important; width: 100% !important; padding: 0 !important; }
.login-box-body .sso-login-btn.z-button {
	display: flex !important; align-items: center; justify-content: center; gap: 8px;
	width: 100% !important; max-width: none !important; height: 40px; box-sizing: border-box;
	font-size: 14px; font-weight: 600; border-radius: var(--at-radius) !important; padding: 0 16px !important;
}
.login-box-body .sso-login-btn.z-button:hover { background: var(--at-hover) !important; border-color: var(--at-brand) !important; }
.login-box-body .sso-login-btn img { position: static; height: 18px; width: auto; }

<%-- ===== 5. DASHBOARD: gadgets propios (zul/andesti/*.zul) ===== --%>
.at-link {
	cursor: pointer;
}
.at-empty.z-label {
	display: block;
	padding: 12px 4px;
	color: var(--at-muted);
}
.at-num {
	text-align: right;
	font-variant-numeric: tabular-nums;
}

<%-- indicators: four stat cards --%>
.at-kpi {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(190px, 1fr));
	gap: 12px;
	padding: 4px 2px;
}
.at-kpi-card {
	display: flex;
	flex-direction: column;
	gap: 6px;
	padding: 14px 16px;
	border: 1px solid var(--at-border);
	border-radius: var(--at-radius-lg);
	background: var(--at-surface);
	transition: border-color .12s ease, box-shadow .12s ease;
}
.at-kpi-link:hover {
	border-color: var(--at-border-strong);
	box-shadow: var(--at-shadow-md);
}
.at-kpi-head {
	display: flex;
	align-items: flex-start;
	justify-content: space-between;
	gap: 8px;
}
.at-kpi .at-kpi-label.z-label {
	color: var(--at-muted);
	font-size: 11px;
	font-weight: 600;
	letter-spacing: .05em;
	text-transform: uppercase;
}
.at-kpi-icon {
	display: inline-flex;
	align-items: center;
	justify-content: center;
	flex-shrink: 0;
	width: 32px;
	height: 32px;
	border-radius: 8px;
	font-size: 15px;
	color: var(--at-strong);
	background: var(--at-hover);
}
.at-kpi-icon-invoiced { color: var(--at-success); background: var(--at-success-soft); }
.at-kpi-icon-deliver { color: var(--at-warning); background: var(--at-warning-soft); }
.at-kpi-icon-workflow { color: var(--at-danger); background: var(--at-danger-soft); }
.at-kpi .at-kpi-value.z-label {
	color: var(--at-text);
	font-size: 26px;
	font-weight: 700;
	line-height: 1.15;
	letter-spacing: -0.02em;
	font-variant-numeric: tabular-nums;
	white-space: nowrap;
	overflow: hidden;
	text-overflow: ellipsis;
}
.at-kpi-foot {
	display: flex;
	flex-wrap: wrap;
	align-items: center;
	gap: 6px;
	min-height: 20px;
}
.at-kpi .at-kpi-trend.z-label {
	padding: 1px 6px;
	border-radius: 4px;
	font-size: 11.5px;
	font-weight: 600;
}
.at-kpi .at-kpi-trend-up.z-label { color: var(--at-success); background: var(--at-success-soft); }
.at-kpi .at-kpi-trend-down.z-label { color: var(--at-danger); background: var(--at-danger-soft); }
.at-kpi .at-kpi-trend-flat.z-label { color: var(--at-muted); background: var(--at-surface-muted); }
.at-kpi .at-kpi-note.z-label {
	color: var(--at-muted);
	font-size: 12px;
}

<%-- pending documents --%>
.at-pending-table {
	display: flex;
	flex-direction: column;
}
.at-pending-row {
	display: grid;
	grid-template-columns: minmax(120px, 1.3fr) minmax(100px, 1.4fr) minmax(90px, 1fr) minmax(90px, auto);
	align-items: center;
	gap: 12px;
	padding: 8px 6px;
	border-bottom: 1px solid var(--at-border);
}
.at-pending-row.at-link:hover {
	background: var(--at-hover);
}
.at-pending-row:last-child {
	border-bottom: none;
}
.at-pending-header {
	padding-top: 2px;
	padding-bottom: 6px;
}
.at-pending .at-pending-header .z-label {
	color: var(--at-muted);
	font-size: 11px;
	font-weight: 600;
	letter-spacing: .05em;
	text-transform: uppercase;
}
.at-pending-doc {
	display: flex;
	flex-direction: column;
	min-width: 0;
}
.at-pending .at-pending-no.z-label {
	color: var(--at-strong);
	font-weight: 600;
}
.at-pending .at-pending-sub.z-label, .at-pending .at-pending-partner.z-label {
	color: var(--at-muted);
	font-size: 12px;
	overflow: hidden;
	text-overflow: ellipsis;
	white-space: nowrap;
}
.at-pending .at-pending-partner.z-label {
	color: var(--at-text);
	font-size: 13px;
}
.at-chip.z-label {
	display: inline-block;
	padding: 2px 8px;
	border-radius: 999px;
	font-size: 11.5px;
	font-weight: 600;
	white-space: nowrap;
	color: var(--at-muted);
	background: var(--at-surface-muted);
	border: 1px solid var(--at-border);
}
.at-chip-ip.z-label { color: var(--at-strong); background: var(--at-hover); border-color: transparent; }
.at-chip-in.z-label { color: var(--at-danger); background: var(--at-danger-soft); border-color: transparent; }
.at-chip-wp.z-label, .at-chip-wc.z-label { color: var(--at-warning); background: var(--at-warning-soft); border-color: transparent; }
.at-chip-ap.z-label { color: var(--at-success); background: var(--at-success-soft); border-color: transparent; }

<%-- performance bars --%>
.at-perf {
	display: flex;
	flex-direction: column;
	gap: 10px;
	padding: 4px 2px;
}
.at-perf-item {
	padding: 10px 12px;
	border: 1px solid var(--at-border);
	border-radius: var(--at-radius-lg);
	transition: border-color .12s ease, background-color .12s ease;
}
.at-perf-item:hover {
	border-color: var(--at-border-strong);
	background: var(--at-bg);
}
.at-perf-head, .at-perf-foot {
	display: flex;
	justify-content: space-between;
	gap: 8px;
}
.at-perf .at-perf-name.z-label {
	color: var(--at-text);
	font-weight: 600;
}
.at-perf .at-perf-pct.z-label {
	color: var(--at-strong);
	font-weight: 700;
	font-variant-numeric: tabular-nums;
}
.at-perf-track {
	height: 6px;
	margin: 8px 0 6px;
	border-radius: 999px;
	background: var(--at-surface-muted);
	overflow: hidden;
}
.at-perf-bar {
	height: 100%;
	border-radius: 999px;
	background-color: var(--at-brand);
}
.at-perf .at-perf-foot .z-label {
	color: var(--at-muted);
	font-size: 12px;
	font-variant-numeric: tabular-nums;
}

<%-- ===== 6. DASHBOARD: calendario, lineas de estado, detalle de desempeño y graficos ===== --%>
.z-calendars, .z-calendars-t1, .z-calendars-t2, .z-calendars-t3, .z-calendars-b1, .z-calendars-b2, .z-calendars-b3,
.z-calendars-body, .z-calendars-inner, .z-calendars-month-header, .z-calendars-month-body {
	background: var(--at-surface) !important;
	border-color: var(--at-border) !important;
}
.z-calendars-month-header, .z-calendars-month-header * {
	color: var(--at-muted) !important;
	font-weight: 600;
	border-color: var(--at-border) !important;
	background: transparent !important;
}
.z-calendars-month-body td, .z-calendars-month-body th, .z-calendars-month-body div {
	border-color: var(--at-border) !important;
}
.z-calendars-month-body td {
	color: var(--at-text);
}
.z-calendars-day-of-month-bg td {
	background-color: var(--at-surface) !important;
	border-color: var(--at-border) !important;
}
.z-calendars-day-of-month-bg td.z-calendars-week-weekend, .z-calendars-week-weekend {
	background-color: var(--at-bg) !important;
}
.z-calendars-day-of-month-bg td.z-calendars-week-today, .z-calendars-week-today {
	background-color: var(--at-hover) !important;
}

.statusline-gadget {
	justify-content: flex-start;
	align-items: stretch;
	gap: 4px;
	padding: 8px 6px;
	color: var(--at-text);
	font-size: 14px;
	font-weight: 500;
}
.statusline-gadget .z-html, .statusline-gadget .z-html * {
	text-align: left !important;
}
.statusline-gadget h1, .statusline-gadget h2, .statusline-gadget h3 {
	margin: 0 0 4px;
	color: var(--at-text);
	font-size: 28px;
	font-weight: 700;
	line-height: 1.15;
	letter-spacing: -0.02em;
	font-variant-numeric: tabular-nums;
}
.statusline-gadget h1 *, .statusline-gadget h2 *, .statusline-gadget h3 * {
	font-size: inherit;
}
.statusline-gadget div, .statusline-gadget p, .statusline-gadget span {
	margin-top: 2px !important;
	line-height: 1.4;
}
.statusline-gadget [style*="font-size: small"], .statusline-gadget [style*="font-size:small"] {
	font-size: 12px !important;
}
<%-- hard-coded colors in messages, mapped to the theme so they also read well in dark mode --%>
.statusline-gadget [style*="color: gray"], .statusline-gadget [style*="color:gray"],
.statusline-gadget [style*="color: grey"], .statusline-gadget [style*="color:grey"] {
	color: var(--at-muted) !important;
}
.statusline-gadget [style*="color: red"], .statusline-gadget [style*="color:red"] {
	color: var(--at-danger) !important;
}
.statusline-gadget [style*="color: green"], .statusline-gadget [style*="color:green"] {
	color: var(--at-success) !important;
}

body .pa-content {
	background-color: transparent;
}
body .pa-dataGrid {
	width: 100%;
	border: 1px solid var(--at-border);
	border-radius: var(--at-radius);
	background-color: var(--at-surface);
	color: var(--at-text);
}
body .pa-dataGrid th, body .pa-dataGrid td {
	border-color: var(--at-border);
	padding: 6px 8px;
}
body .pa-label, body .pa-dataGrid th {
	background-color: var(--at-bg);
	color: var(--at-muted);
	font-weight: 600;
}
body .pa-tdlabel {
	background-color: var(--at-bg);
	color: var(--at-text);
}
body .pa-tdcontent, body .pa-tdvalue {
	background-color: var(--at-surface);
	color: var(--at-text);
	font-variant-numeric: tabular-nums;
}
body .pa-hrefNode {
	color: var(--at-strong);
}
<%-- billboard.js charts: axis text, grid and title follow the theme --%>
.bb text, .bb-axis text, .bb-legend-item text {
	fill: var(--at-muted);
}
.bb-title {
	fill: var(--at-text);
	font-weight: 600;
}
.bb-axis .domain, .bb-axis .tick line {
	stroke: var(--at-border-strong);
}
.bb-grid line {
	stroke: var(--at-border);
}
.bb-tooltip, .bb-tooltip th, .bb-tooltip td {
	background-color: var(--at-surface);
	color: var(--at-text);
	border-color: var(--at-border);
}

<%-- ===== 7. CABECERA: botones de tema y densidad (js/andesti/theme-switch.js) ===== --%>
.desktop-user-panel .at-header-tool { padding: 0 !important; }
.desktop-user-panel a.at-theme-toggle .z-toolbarbutton-content::before,
.desktop-user-panel a.at-density-toggle .z-toolbarbutton-content::before { font-family: ZK85Icons, FontAwesome; font-weight: 900; font-size: 13px; }
.desktop-user-panel a.at-theme-toggle[data-mode="light"] .z-toolbarbutton-content::before { content: "\f185"; }
.desktop-user-panel a.at-theme-toggle[data-mode="dark"] .z-toolbarbutton-content::before { content: "\f186"; }
.desktop-user-panel a.at-theme-toggle[data-mode="auto"] .z-toolbarbutton-content::before { content: "\f042"; }
.desktop-user-panel a.at-density-toggle[data-mode="normal"] .z-toolbarbutton-content::before { content: "\f0c9"; }
.desktop-user-panel a.at-density-toggle[data-mode="compact"] .z-toolbarbutton-content::before { content: "\f039"; }
.desktop-user-panel a.at-theme-toggle:focus-visible, .desktop-user-panel a.at-density-toggle:focus-visible { outline: 2px solid var(--at-brand); outline-offset: 1px; }

<%-- ===== 8. DENSIDAD COMPACTA ===== --%>
html.at-compact { --zk-input-height: 24px; --zk-combo-input-height: 24px; --zk-input-line-height: 16px; --zk-input-padding: 2px 6px; }
html.at-compact .adwindow-form.form-label-above-input {
	--zk-input-height: 26px; --zk-combo-input-height: 26px; --zk-input-line-height: 18px; --zk-input-padding: 3px 8px;
}
html.at-compact .adwindow-form .z-cell { padding: 1px 4px; }
html.at-compact .adwindow-form .editor-input, html.at-compact .adwindow-form .z-textbox, html.at-compact .adwindow-form .z-decimalbox,
html.at-compact .adwindow-form .z-combobox-input, html.at-compact .adwindow-form .z-datebox-input, html.at-compact .adwindow-form .z-bandbox-input { padding: 1px 6px; line-height: 18px; }
html.at-compact .adwindow-form.form-label-above-input .z-row > .z-cell { padding: 3px 8px 4px !important; }
html.at-compact .adwindow-form.form-label-above-input .editor-button, html.at-compact .adwindow-form.form-label-above-input .z-combobox-button,
html.at-compact .adwindow-form.form-label-above-input .z-datebox-button, html.at-compact .adwindow-form.form-label-above-input .z-bandbox-button { height: 26px; min-height: 26px; }
html.at-compact .adwindow-form.form-label-above-input .z-checkbox { min-height: 26px; }
html.at-compact .adwindow-form tr.z-group .z-group-header-body { padding: 4px 10px; }
html.at-compact .z-grid-body .z-cell, html.at-compact div.z-listbox-body .z-listcell { padding-top: 1px; padding-bottom: 1px; line-height: 18px; }
html.at-compact .dashboard-widget .z-panel-head .z-panel-header { padding: 5px 10px; }
