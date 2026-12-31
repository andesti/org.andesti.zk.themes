<%@ page contentType="text/css;charset=UTF-8" %>
<%@ taglib uri="http://www.zkoss.org/dsp/web/core" prefix="c" %>
<%@ taglib uri="http://www.idempiere.org/dsp/web/util" prefix="u" %>
<%-- ============================================================
     Capa AndesTI - diseño moderno sobre los fragments del core.
     Solo usa tokens --at-*; no contiene colores de paleta.
     Secciones: 1 base · 2 topbar · 3 pestañas · 4 columnas/gadgets
     5 toolbar · 6 ventana AD · 7 formularios y campos · 8 grillas
     9 botones · 10 ventanas/dialogos · 11 menu y buscador · 12 login
     ============================================================ --%>

<%-- ===== 1. BASE ===== --%>
::selection { background: var(--at-soft); color: var(--at-text); }
*::-webkit-scrollbar { width: 10px; height: 10px; }
*::-webkit-scrollbar-track { background: transparent; }
*::-webkit-scrollbar-thumb { background: var(--at-border-strong); border-radius: 10px; border: 2px solid transparent; background-clip: padding-box; }
*::-webkit-scrollbar-thumb:hover { background: var(--at-faint); background-clip: padding-box; border: 2px solid transparent; }

.z-a, .z-a:visited, a.z-a, .idempiere-zoomable-label { color: var(--at-strong); }
.z-a:hover { color: var(--at-strong-hover); }
.z-label { color: var(--at-text); line-height: 1.4; }

<%-- ===== 2. BARRA SUPERIOR (blanca, plana, linea de acento) ===== --%>
.desktop-north {
	background: var(--at-surface);
	border-top: 3px solid var(--at-brand);
	border-bottom: 1px solid var(--at-border) !important;
	box-shadow: none;
}
.desktop-header {
	background-color: ${u:sysConfig("ZK_DESKTOP_HEADER_BACKGROUND_COLOR", "#ffffff")};
	height: 48px;
	padding-left: 12px;
	padding-right: 8px;
	box-sizing: border-box;
}
.desktop-header-popup, .desktop-header-popup > .z-window-content { background-color: var(--at-surface); }
.desktop-header-left .desktop-header-logo, .desktop-header-left #logo, .desktop-header-left img {
	max-height: 32px; max-width: 180px; width: auto; height: auto; object-fit: contain; margin-right: 10px; cursor: pointer;
}
.desktop-header .systemStatus { color: var(--at-muted); font-size: 12px; margin-left: 12px; }

<%-- boton Menu --%>
.desktop-header .z-button.btn-small, .desktop-header .z-button.btn-small:focus {
	background: var(--at-fill) !important; background-image: none !important;
	color: #fff !important; border: 1px solid transparent !important;
	height: 32px; padding: 0 14px; border-radius: var(--at-radius); font-weight: 500;
}
.desktop-header .z-button.btn-small:hover { background: var(--at-fill-hover) !important; }
.desktop-header .z-button.btn-small [class^="z-icon-"], .desktop-header .z-button.btn-small [class^="z-icon-"]:before { color: #fff !important; }

<%-- buscador global --%>
.desktop-header .global-search-box.z-bandbox { margin: 0 8px; }
.desktop-header .global-search-box .z-bandbox-input {
	height: 32px; box-sizing: border-box; padding: 0 10px;
	border: 1px solid var(--at-border-strong) !important; border-radius: var(--at-radius) !important;
	background: var(--at-surface) !important; color: var(--at-text) !important; box-shadow: none !important;
}
.desktop-header .global-search-box .z-bandbox-input:focus { border-color: var(--at-brand) !important; box-shadow: 0 0 0 3px var(--at-soft) !important; }
.desktop-header .global-search-box .z-bandbox-button { border: none !important; background: transparent !important; }
.desktop-header .global-search-box .z-bandbox-button [class*="z-icon-"] { color: var(--at-muted) !important; }
.desktop-header .global-search-box .z-bandbox-button:hover [class*="z-icon-"] { color: var(--at-strong) !important; }

<%-- panel de usuario: texto oscuro, compacto --%>
.desktop-user-panel { height: auto; padding: 0; }
.desktop-user-panel td { padding-top: 0; padding-bottom: 0; }
.desktop-user-panel .z-vlayout-inner, .desktop-user-panel .z-hlayout-inner { padding: 0 !important; }
.desktop-header .desktop-user-panel .desktop-header-font,
.desktop-header .desktop-user-panel .desktop-header-username,
.desktop-header .desktop-user-panel .link,
.desktop-header .desktop-user-panel .link .z-toolbarbutton-content {
	font-size: 12px; line-height: 18px; color: var(--at-text-2); font-weight: 400; text-shadow: none;
}
.desktop-header .desktop-user-panel .desktop-header-username { font-weight: 600; color: var(--at-text); padding: 1px 6px; border-radius: 4px; white-space: nowrap; }
.desktop-header .desktop-user-panel .desktop-header-username:hover { background: var(--at-hover); color: var(--at-text); }
.desktop-header .desktop-user-panel .link { padding: 1px 6px; border-radius: 4px; height: auto; min-height: 0; border: none; }
.desktop-header .desktop-user-panel .link:hover, .desktop-header .desktop-user-panel .z-toolbarbutton:hover {
	background: var(--at-hover); color: var(--at-strong); text-decoration: none;
}
.desktop-header .desktop-user-panel .link:hover .z-toolbarbutton-content { color: var(--at-strong); }
.desktop-header .desktop-user-panel .z-separator-vertical-bar { height: 12px; border-color: var(--at-border); }
.desktop-header .desktop-user-panel [class*="z-icon-"] { color: var(--at-muted); }

<%-- ===== 3. PESTAÑAS (escritorio y detalle) ===== --%>
.desktop-tabbox > .z-tabs, .z-tabbox > .z-tabs { background: var(--at-bg); border-bottom: 1px solid var(--at-border); }
.z-tabs-content { background: transparent; }
.z-tab { background: transparent; border: none; }
.z-tab-content, .z-tab .z-tab-text { color: var(--at-text-2); font-size: 13px; }
.z-tab:hover .z-tab-text, .z-tab-hover .z-tab-text { color: var(--at-text); }
.z-tab-selected, .z-tab.z-tab-selected {
	background: var(--at-surface) !important; background-image: none !important;
	border-bottom: 2px solid var(--at-brand) !important; margin-bottom: -1px;
}
.z-tab-selected .z-tab-text, .z-tab-selected .z-tab-content { color: var(--at-strong) !important; font-weight: 600; }
.desktop-tabbox .z-tab .z-tab-content { padding: 0 14px; line-height: 36px; }
.desktop-tabbox .z-tab-button [class*="z-icon-"] { color: var(--at-muted); }
.desktop-tabbox .z-tab-button:hover [class*="z-icon-"] { color: var(--at-danger); }
.z-tabpanels, .z-tabpanel { background: var(--at-surface); border: none; }

<%-- ===== 4. COLUMNAS LATERALES Y GADGETS ===== --%>
.desktop-left-column, .desktop-right-column { background-color: var(--at-bg); padding-top: 6px; }
.z-panel-head .z-panel-header, .z-panel-header, .z-caption {
	background: transparent !important; background-image: none !important;
	color: var(--at-text) !important; border: none; border-bottom: 1px solid var(--at-border);
}
.z-panel-header .z-label, .z-panel-header, .z-caption .z-label, .z-caption-content {
	color: var(--at-text) !important; font-size: 12px; font-weight: 600; letter-spacing: 0.3px; text-transform: uppercase;
}
.dashboard-widget.z-panel { border: 1px solid var(--at-border); border-radius: 10px; background: var(--at-surface); overflow: hidden; }
.dashboard-widget .z-panel-head .z-panel-header { padding: 8px 12px; }
.desktop-left-column .dashboard-widget.z-panel, .desktop-right-column .dashboard-widget.z-panel { border: none; border-radius: 0; background: transparent; }
.z-panelchildren { background: transparent; }

.menu-href, .recentitems-box A, .views-box .z-toolbarbutton {
	font-size: 13px; color: var(--at-text) !important; border-radius: 6px; line-height: 28px;
}
.menu-href:hover, .menu-href:active, .menu-href-selected, .recentitems-box A.menu-href:hover,
.views-box .z-toolbarbutton:hover, .favourite-item:hover, .recentitems-box .z-toolbarbutton:hover {
	background: var(--at-hover) !important; color: var(--at-text) !important; text-decoration: none !important;
}
.menu-href [class^="z-icon-"], .recentitems-box .menu-href [class^="z-icon-"], .views-box .z-toolbarbutton [class^="z-icon"] { color: var(--at-strong); }
.fav-new-btn [class*="z-icon-"], .fav-new-btn [class*="z-icon-"]:before,
.new-toolbarbutton [class*="z-icon-"], .new-toolbarbutton [class*="z-icon-"]:before,
.menu-search-list-toolbar-cell [class*="z-icon-"], .global-search-box .z-toolbarbutton [class*="z-icon-"] { color: var(--at-strong) !important; }
.fav-tree-panel .z-treerow .z-treecell { line-height: 26px; }
.performance-indicator-box { border-radius: 8px; }
.activities-box .z-button { width: 100%; justify-content: flex-start; }

<%-- ===== 5. TOOLBAR DE VENTANA ===== --%>
.adwindow-toolbar.z-toolbar, .z-toolbar { background: var(--at-surface); border: none; }
.toolbar-button, .toolbar-button .z-toolbarbutton-content { width: 32px; height: 32px; border-radius: 6px; }
.z-toolbarbutton { color: var(--at-text-2); border-radius: 6px; transition: background-color .12s ease, color .12s ease; }
.z-toolbarbutton:hover, .font-icon-toolbar-button.toolbar-button:hover { color: var(--at-strong); background-color: var(--at-hover); }
.z-toolbarbutton-checked, .z-toolbarbutton.z-toolbarbutton-checked:hover { color: var(--at-strong) !important; background-color: var(--at-soft) !important; }
.z-toolbarbutton[disabled], .z-toolbarbutton[disabled]:hover { background-color: transparent; opacity: 1; cursor: default; }
.z-toolbarbutton[disabled] [class^="z-icon-"], .z-button[disabled] [class^="z-icon-"], .disableFilter [class^="z-icon-"] { color: var(--at-disabled) !important; opacity: 1 !important; }
.disableFilter img { opacity: 0.35; }
.depressed img { border-color: var(--at-soft); background-color: var(--at-soft); }
.toolbar-searchbox .z-bandbox-input, .toolbar-searchbox .z-textbox { height: 30px; box-sizing: border-box; }

<%-- ===== 6. VENTANA AD: breadcrumb, estado, detalle ===== --%>
.adwindow-status { background: var(--at-surface); border-bottom: 1px solid var(--at-surface-muted); }
.adwindow-status .z-label { color: var(--at-muted); font-size: 12px; }
.adwindow-status-docstatus .z-label { color: var(--at-text); font-weight: 600; }
.adwindow-breadcrumb { min-height: 34px; padding-left: 12px; background: var(--at-surface); border-bottom: 1px solid var(--at-border) !important; }
.adwindow-breadcrumb .z-label, .adwindow-breadcrumb .z-toolbarbutton-content { font-size: 13px; }
.adwindow-breadcrumb .breadcrumb-toolbar-button, .adwindow-breadcrumb .z-a { color: var(--at-strong); font-weight: 600; }
.adwindow-breadcrumb .breadcrumb-record-info.link, .adwindow-breadcrumb .z-label { color: var(--at-text); }
.adwindow-breadcrumb-toolbar .z-toolbarbutton { width: 28px; height: 28px; border-radius: 6px; }
.docstatus-error .z-label { color: var(--at-danger); }

.adtab-form-borderlayout .z-center-body, .adtab-form-borderlayout .z-grid-body, .adwindow-detailpane-tabpanel { background-color: var(--at-surface); }
.adwindow-detailpane-tabbox { width: 100%; }
.adwindow-detailpane-tabbox > .z-tabs { padding-left: 8px; }
.adwindow-detailpane-toolbar .z-toolbarbutton { width: 28px; height: 28px; border-radius: 6px; }
.adwindow-detailpane-adtab-grid-south .z-paging, .adtab-grid-south .z-paging { background: var(--at-surface); color: var(--at-muted); }
.z-paging .z-paging-button { border: 1px solid var(--at-border); background: var(--at-surface); border-radius: 6px; color: var(--at-text-2); }
.z-paging .z-paging-button:hover { background: var(--at-hover); color: var(--at-strong); }
.z-paging .z-paging-button[disabled] { color: var(--at-disabled); }
.z-paging-input, .z-paging .z-paging-inp { border: 1px solid var(--at-border-strong); border-radius: 4px; }
.activity-card { border: 1px solid var(--at-border); border-radius: 8px; }
.z-south-collapsed, .z-west-collapsed, .z-east-collapsed, .z-north-collapsed { background: var(--at-surface-muted); border-color: var(--at-border); }
.z-splitter { background: var(--at-bg); }

<%-- ===== 7. FORMULARIOS Y CAMPOS ===== --%>
.adwindow-form, .adwindow-form .z-row, .adwindow-form .z-cell, .adwindow-form .z-row-inner { background-color: var(--at-surface) !important; }
.adwindow-form.z-row > .z-cell, .adwindow-form.z-row > .z-row-inner { border-top: none !important; }
.adwindow-form .z-separator-vertical { width: 8px !important; min-width: 8px !important; }
.adwindow-form .z-cell { padding: 3px 4px; }

.form-label .z-label, .form-label .idempiere-label, .z-row .z-label.idempiere-label, .login-label .z-label {
	color: var(--at-muted) !important; font-size: 12px; font-weight: 400;
}
.form-label-above-input .z-label, td.form-label-above-input div.form-label > span.z-label { font-size: 12px !important; }
.idempiere-mandatory-label, .mandatory-decorator-text { color: var(--at-danger) !important; }

<%-- grupos de campos --%>
tr.z-group { background: var(--at-surface); }
.z-group td.z-group-inner {
	border-bottom: 1px solid var(--at-border) !important; border-top: none !important;
	padding: 12px 2px 6px 2px !important; background: var(--at-surface) !important;
}
.z-group-header .z-label, .z-group-inner .z-label { color: var(--at-text) !important; font-weight: 600; font-size: 13px; }
.z-group-icon, .z-listgroup-icon { color: var(--at-strong); }

<%-- campos: editables blancos con borde fino; bloqueados grises --%>
.z-textbox, .z-decimalbox, .z-intbox, .z-longbox, .z-doublebox, .z-chosenbox,
.z-combobox-input, .z-datebox-input, .z-timebox-input, .z-bandbox-input,
.z-spinner-input, .z-doublespinner-input, .editor-input, .z-textbox.z-textbox-multiline {
	background-color: var(--at-surface) !important;
	color: var(--at-text) !important;
	border: 1px solid var(--at-border-strong) !important;
	border-radius: var(--at-radius) !important;
	box-shadow: none !important;
	padding: 4px 8px;
	line-height: 20px;
	transition: border-color .12s ease, box-shadow .12s ease;
}
.z-combobox, .z-datebox, .z-timebox, .z-bandbox, .z-spinner, .z-doublespinner {
	border: none !important; box-shadow: none !important; background: transparent !important;
}
.z-combobox-button, .z-datebox-button, .z-timebox-button, .z-bandbox-button, .z-spinner-button, .z-doublespinner-button {
	border: none !important; background: transparent !important; color: var(--at-muted) !important; box-shadow: none !important;
}
.z-combobox-button:hover, .z-datebox-button:hover, .z-timebox-button:hover, .z-bandbox-button:hover { color: var(--at-strong) !important; }
.z-combobox-button [class*="z-icon-"], .z-bandbox-button [class*="z-icon-"], .z-datebox-button [class*="z-icon-"] { color: inherit; font-size: 14px; }
.z-datebox-button:hover { background-color: var(--at-hover) !important; }
.z-datebox-button:hover > i { color: var(--at-strong); }

.z-textbox-readonly, .z-intbox-readonly, .z-longbox-readonly, .z-doublebox-readonly,
.z-decimalbox-readonly, .z-datebox-readonly, .z-timebox-readonly,
.z-textbox[readonly], .z-intbox[readonly], .z-longbox[readonly], .z-doublebox[readonly],
.z-decimalbox[readonly], .z-datebox[readonly], .z-timebox[readonly],
.z-textbox[disabled], .z-intbox[disabled], .z-longbox[disabled], .z-doublebox[disabled],
.z-decimalbox[disabled], .z-datebox[disabled], .z-timebox[disabled],
.z-combobox-disabled .z-combobox-input, .z-combobox-input[disabled], .z-combobox-text-disabled, .editor-input-disd {
	background-color: var(--at-surface-muted) !important;
	color: var(--at-text-2) !important;
	border: 1px solid var(--at-border) !important;
	box-shadow: none !important;
	opacity: 1 !important;
}
<%-- foco: borde de marca + anillo suave (excluye checkbox/radio) --%>
input:not([type="checkbox"]):not([type="radio"]):focus, textarea:focus, select:focus,
.z-textbox:focus, .z-decimalbox:focus, .z-intbox:focus, .z-longbox:focus, .z-doublebox:focus,
.z-combobox-input:focus, .z-datebox-input:focus, .z-timebox-input:focus, .z-bandbox-input:focus,
.z-spinner-input:focus, .z-doublespinner-input:focus, .editor-input:focus,
.z-textbox-focus, .z-combobox-focus .z-combobox-input, .z-chosenbox:has(> input:focus) {
	border-color: var(--at-brand) !important;
	box-shadow: 0 0 0 3px var(--at-soft) !important;
	background-color: var(--at-surface) !important;
	outline: none !important;
}
<%-- obligatorios: tinte suave --%>
.idempiere-mandatory, .idempiere-mandatory input,
.idempiere-mandatory.z-textbox, .idempiere-mandatory.z-decimalbox, .idempiere-mandatory.z-intbox,
.idempiere-mandatory.z-longbox, .idempiere-mandatory.z-doublebox,
.idempiere-mandatory .z-combobox-input, .idempiere-mandatory .z-datebox-input, .idempiere-mandatory .z-bandbox-input {
	background-color: var(--at-mandatory-bg) !important; border-color: var(--at-danger-border) !important;
}
.idempiere-mandatory a { border-color: transparent; }

<%-- checkbox / radio --%>
input[type="checkbox"], input[type="radio"] { accent-color: var(--at-fill); width: 15px; height: 15px; }
input[type="checkbox"]:checked, input[type="checkbox"]:indeterminate { background-color: var(--at-fill); border-color: var(--at-fill); }
input[type="checkbox"]:focus { border-color: var(--at-brand); color: var(--at-strong); box-shadow: 0 0 0 3px var(--at-soft); }
input[type="radio"]:checked { border-color: var(--at-strong); }
input[type="radio"]:checked:before { background-color: var(--at-fill); }
.z-checkbox-content, .z-radio-content { color: var(--at-text); }

<%-- botones de campo (lupa, zoom, calendario) --%>
.z-button.editor-button, .z-button-os.editor-button, .z-button.editor-button:hover, .z-button.editor-button:focus {
	background: transparent !important; background-image: none !important; border: none !important; box-shadow: none !important;
	width: 26px; min-width: 26px; height: 26px; min-height: 26px; border-radius: 5px; padding: 0;
}
.z-button.editor-button > i, .z-button-os.editor-button > i, .z-button.editor-button [class^="z-icon-"] { color: var(--at-muted) !important; }
.z-button.editor-button:hover { background: var(--at-hover) !important; }
.z-button.editor-button:hover > i, .z-button-os.editor-button:hover > i, .z-button.editor-button:hover [class^="z-icon-"] { color: var(--at-strong) !important; }
.editor-button :hover { filter: none; }
.recordid-editor .z-toolbarbutton:hover, .z-toolbarbutton:has(> span > i.z-icon-History):hover { background-color: var(--at-hover) !important; }
.editor-box + .btn-negate.z-button { background: transparent !important; border: none !important; }
.editor-box + .btn-negate.z-button > .z-icon-ExcludeSelected::before, .editor-box + .btn-negate.z-button > .z-icon-IncludeSelected::before { color: var(--at-muted); }
.html-field, .image-field { border-radius: var(--at-radius); border-color: var(--at-border-strong); }
.html-field:focus { border-color: var(--at-brand); }
.z-attachment-item { border-radius: 6px; }
.z-comboitem, .z-comboitem-text { color: var(--at-text); }
.z-comboitem:hover, .z-comboitem-hover { background: var(--at-hover); }
.z-comboitem-selected, .z-comboitem.z-comboitem-selected { background: var(--at-soft); color: var(--at-text); }
.z-combobox-popup, .z-bandbox-popup, .z-datebox-popup, .z-popup, .z-menupopup { border: 1px solid var(--at-border); border-radius: 8px; box-shadow: 0 8px 24px rgba(31,41,51,0.12); }

<%-- calendario --%>
.z-calendar-selected, .z-calendar-cell-selected, .z-calendar-selected:hover { background: var(--at-fill) !important; color: #fff !important; border-radius: 4px; }
.z-calendar-today { color: var(--at-strong) !important; font-weight: 600; }
.z-calendar-cell:hover { background: var(--at-hover); }
.calendar-box .z-button, [class*="calendar"] .z-button.btn-small, .z-cal-time .z-button { background: var(--at-fill) !important; background-image: none !important; color: #fff !important; border-color: transparent !important; }

<%-- ===== 8. GRILLAS, LISTAS Y ARBOLES ===== --%>
.z-grid, .z-listbox, .z-tree { border-color: var(--at-border); }
.z-grid-header, .z-grid-header:hover, .z-columns, .z-columns-bar, .z-column, .z-column:hover,
.z-listhead, .z-listheader, .z-listbox-header, .z-treecols, .z-treecol,
.z-column-content, .z-listheader-content, .z-treecol-content, .z-auxheader-cnt {
	background: var(--at-surface-muted) !important; background-image: none !important;
	border-color: var(--at-border) !important; color: var(--at-text-2) !important;
}
.z-column-content, .z-listheader-content, .z-treecol-content, .z-column .z-label, .z-listheader .z-label {
	color: var(--at-text-2) !important; font-weight: 600; font-size: 12px; padding: 7px 8px 6px;
}
.z-column-sort .z-column-sorticon, .z-listheader-sort .z-listheader-sorticon { color: var(--at-strong); }
.z-listheader-sort .z-listheader-content:active, .z-column-sort .z-column-content:active { background: var(--at-soft); }

.z-grid-body .z-cell, div.z-listbox-body .z-listcell { padding: 5px 8px; }
.z-row .z-cell, .z-listitem .z-listcell, .z-listitem.z-listitem-selected > .z-listcell { border-left: none; border-top: 1px solid var(--at-surface-muted); }
.z-cell > span.z-label, .z-listcell-content { line-height: 20px; }
.z-column-content, .z-listheader-content, .z-listcell-content { color: var(--at-text); }

<%-- zebra solo en grillas y listas (los formularios quedan blancos) --%>
.z-row.z-row-odd > .z-cell, .z-row.z-row-odd > .z-row-inner,
.z-listitem.z-listbox-odd > .z-listcell, .z-listitem.z-listitem-odd > .z-listcell,
.z-grid-odd > .z-cell, .z-grid-odd > .z-row-inner { background-color: var(--at-tint) !important; }
.adwindow-form .z-row > .z-cell, .adwindow-form .z-row > .z-row-inner, .grid-layout .z-cell, .grid-layout .z-row-inner { background-color: var(--at-surface) !important; }

<%-- hover y seleccion --%>
.z-row:hover > .z-row-inner, .z-row:hover > .z-cell, .z-row.z-row-over > .z-cell,
.z-listitem:hover > .z-listcell, .z-listitem.z-listitem-hover > .z-listcell,
.z-treerow:hover > .z-treecell, .z-treerow.z-treerow-over > .z-treecell,
.z-tree .z-treerow:hover > .z-treecell > .z-treecell-content { background-color: var(--at-hover) !important; }
.z-listitem.z-listitem-selected > .z-listcell, .z-listitem.z-listitem-selected:hover > .z-listcell,
.z-listitem.z-listitem-selected.z-listitem-focus > .z-listcell,
.z-row.z-row-selected > .z-cell, .z-row.z-row-selected:hover > .z-cell,
.z-treerow.z-treerow-selected > .z-treecell, .z-treerow.z-treerow-selected:hover > .z-treecell,
.z-treerow.z-treerow-selected > .z-treecell > .z-treecell-content {
	background-color: var(--at-soft) !important; color: var(--at-text) !important;
}
.z-listitem.z-listitem-selected > .z-listcell:first-child, .z-row.z-row-selected > .z-cell:first-child,
.z-treerow.z-treerow-selected > .z-treecell:first-child { box-shadow: inset 3px 0 0 var(--at-brand); }
.z-listitem.z-listitem-selected .z-listcell-content, .z-listitem.z-listitem-selected .z-label,
.z-row.z-row-selected .z-label, .z-treerow.z-treerow-selected .z-treecell-content { color: var(--at-text) !important; }
.z-listitem-selected .z-listitem-checkbox, .z-listitem .z-listitem-checkbox { accent-color: var(--at-fill); }

<%-- fila en edicion / resaltada --%>
.z-grid tbody tr.highlight td.z-cell { background-color: var(--at-soft) !important; }
.z-grid tbody tr.highlight td.row-indicator-selected { background-color: var(--at-soft) !important; }
.z-grid tbody tr.grid-inactive-row span.row-indicator-selected.z-icon-Edit, .z-grid tbody tr.highlight span.row-indicator-selected.z-icon-Edit { color: var(--at-strong); }
.z-treecell-content, .z-treerow .z-label { color: var(--at-text); line-height: 24px; }
.z-tree-icon, .z-treecell-icon { color: var(--at-muted); }

<%-- ===== 9. BOTONES ===== --%>
<%-- secundario (defecto): blanco con borde --%>
.z-button:not(.editor-button):not(.btn-negate):not(.z-toolbarbutton) {
	background: var(--at-surface); background-image: none;
	color: var(--at-text); border: 1px solid var(--at-border-strong);
	border-radius: var(--at-radius); font-weight: 500; font-size: 13px;
	padding: 5px 14px; line-height: 18px; min-height: 30px; box-sizing: border-box;
	box-shadow: none; text-shadow: none; transition: background-color .12s ease, border-color .12s ease;
}
.z-button:not(.editor-button):not(.btn-negate):not(.z-toolbarbutton):hover { background: var(--at-bg); border-color: var(--at-faint); color: var(--at-text); }
.z-button:not(.editor-button):not(.btn-negate):not(.z-toolbarbutton):focus { border-color: var(--at-brand); box-shadow: 0 0 0 3px var(--at-soft); outline: none; }
.z-button:not(.editor-button):not(.btn-negate):not(.z-toolbarbutton):active { background: var(--at-surface-muted); }
.z-button:not(.editor-button) [class^="z-icon-"], .z-button:not(.editor-button) [class^="z-icon-"]:before { color: inherit; }
.z-button[disabled], .z-button[disabled]:hover { opacity: .55; cursor: default; }
.z-button.btn-small { padding: 2px 8px; min-height: 24px; }
.z-button.btn-medium { padding: 3px 10px; min-height: 26px; }
.z-icon-Help, .z-icon-Cancel { color: inherit !important; }

<%-- primario: OK, Guardar, Nuevo, Accion de documento, "+" de formulario, procesos --%>
.z-button.btn-ok, .z-button.btn-save, .z-button.btn-new, .z-button.btn-process, .z-button.btn-refresh,
.form-button.z-button, .quick-create-button, .image-field-new-btn, .z-button.btn-small.btn-ok,
.z-button:has(.z-icon-Ok):not(.login-btn), .z-button:has(.z-icon-New):not(.login-btn):not(.z-toolbarbutton) {
	background: var(--at-fill) !important; background-image: none !important;
	color: #fff !important; border: 1px solid transparent !important;
}
.z-button.btn-ok:hover, .z-button.btn-save:hover, .z-button.btn-new:hover, .z-button.btn-process:hover, .z-button.btn-refresh:hover,
.form-button.z-button:hover, .quick-create-button:hover, .z-button:has(.z-icon-Ok):not(.login-btn):hover,
.z-button:has(.z-icon-New):not(.login-btn):not(.z-toolbarbutton):hover { background: var(--at-fill-hover) !important; color: #fff !important; }
.z-button.btn-ok [class^="z-icon-"]:before, .z-button.btn-save [class^="z-icon-"]:before, .z-button.btn-new [class^="z-icon-"]:before,
.z-button.btn-process [class^="z-icon-"]:before, .z-button.btn-refresh [class^="z-icon-"]:before,
.form-button.z-button [class^="z-icon-"]:before, .form-button [class^="z-icon-"],
.z-button:has(.z-icon-Ok):not(.login-btn) [class^="z-icon-"]:before,
.z-button:has(.z-icon-New):not(.login-btn):not(.z-toolbarbutton) [class^="z-icon-"]:before { color: #fff !important; }

<%-- secundario explicito: Cancelar, Ignorar, Ayuda, Reiniciar, txt-btn --%>
.z-button.btn-cancel, .z-button.btn-ignore, .z-button.btn-help, .z-button.btn-reset, .txt-btn.z-button,
.z-button:has(.z-icon-Cancel):not(.login-btn), .z-button:has(.z-icon-Ignore):not(.login-btn), .z-button:has(.z-icon-Help):not(.login-btn) {
	background: var(--at-surface) !important; background-image: none !important;
	color: var(--at-text-2) !important; border: 1px solid var(--at-border-strong) !important;
}
.z-button.btn-cancel:hover, .z-button.btn-ignore:hover, .z-button.btn-help:hover, .z-button.btn-reset:hover, .txt-btn.z-button:hover,
.z-button:has(.z-icon-Cancel):not(.login-btn):hover, .z-button:has(.z-icon-Ignore):not(.login-btn):hover, .z-button:has(.z-icon-Help):not(.login-btn):hover {
	background: var(--at-bg) !important; color: var(--at-text) !important; border-color: var(--at-faint) !important;
}
.z-button.btn-cancel [class^="z-icon-"]:before, .z-button.btn-ignore [class^="z-icon-"]:before, .z-button.btn-help [class^="z-icon-"]:before,
.z-button.btn-reset [class^="z-icon-"]:before, .txt-btn.z-button [class^="z-icon-"]:before,
.z-button:has(.z-icon-Cancel):not(.login-btn) [class^="z-icon-"]:before, .z-button:has(.z-icon-Help):not(.login-btn) [class^="z-icon-"]:before { color: var(--at-text-2) !important; }

<%-- destructivo: Eliminar --%>
.z-button.btn-delete, .z-button:has(.z-icon-Delete):not(.login-btn):not(.z-toolbarbutton) {
	background: var(--at-surface) !important; background-image: none !important;
	color: var(--at-danger) !important; border: 1px solid var(--at-danger-border) !important;
}
.z-button.btn-delete:hover, .z-button:has(.z-icon-Delete):not(.login-btn):not(.z-toolbarbutton):hover { background: var(--at-mandatory-bg) !important; }
.z-button.btn-delete [class^="z-icon-"]:before, .z-button:has(.z-icon-Delete):not(.login-btn):not(.z-toolbarbutton) [class^="z-icon-"]:before { color: var(--at-danger) !important; }

<%-- botones de formularios de parametros (Seleccion) y barras de Anexos: siempre neutros;
     icono oscuro si activo, gris si desactivado (portado de v1.0.2) --%>
.z-groupbox .grid-layout .z-button, .z-groupbox .grid-layout .z-button:focus, .z-groupbox .grid-layout .z-datebox-button,
.z-toolbar .z-toolbar-content .z-button, .z-toolbar .z-toolbar-content .z-button:focus,
.z-toolbar .z-toolbar-popup .z-button, .z-toolbar .z-toolbar-popup .z-button:focus {
	background: var(--at-surface) !important; background-image: none !important; border-color: var(--at-border-strong) !important;
	color: var(--at-text) !important; opacity: 1 !important; box-shadow: none !important;
}
.z-groupbox .grid-layout .z-toolbarbutton { border-color: transparent !important; background: transparent !important; }
.z-groupbox .grid-layout .z-button:not([disabled]):hover, .z-groupbox .grid-layout .z-toolbarbutton:not([disabled]):hover, .z-groupbox .grid-layout .z-datebox-button:hover,
.z-toolbar .z-toolbar-content .z-button:not([disabled]):hover, .z-toolbar .z-toolbar-popup .z-button:not([disabled]):hover { background: var(--at-hover) !important; color: var(--at-strong) !important; }
.z-groupbox .grid-layout .z-button [class*="z-icon-"], .z-groupbox .grid-layout .z-button [class*="z-icon-"]:before,
.z-groupbox .grid-layout .z-toolbarbutton [class*="z-icon-"], .z-groupbox .grid-layout .z-toolbarbutton [class*="z-icon-"]:before,
.z-groupbox .grid-layout .z-datebox-button [class*="z-icon-"], .z-groupbox .grid-layout .z-datebox-button [class*="z-icon-"]:before,
.z-toolbar .z-toolbar-content .z-button [class*="z-icon-"], .z-toolbar .z-toolbar-content .z-button [class*="z-icon-"]:before,
.z-toolbar .z-toolbar-popup .z-button [class*="z-icon-"], .z-toolbar .z-toolbar-popup .z-button [class*="z-icon-"]:before { color: var(--at-text) !important; }
.z-groupbox .grid-layout .z-button[disabled], .z-groupbox .grid-layout .z-toolbarbutton[disabled], .z-groupbox .grid-layout .z-datebox-disabled .z-datebox-button,
.z-toolbar .z-toolbar-content .z-button[disabled], .z-toolbar .z-toolbar-popup .z-button[disabled] {
	background: var(--at-surface-muted) !important; background-image: none !important; border-color: var(--at-border) !important;
	color: var(--at-disabled) !important; opacity: 1 !important; cursor: default !important;
}
.z-groupbox .grid-layout .z-button[disabled] [class*="z-icon-"], .z-groupbox .grid-layout .z-button[disabled] [class*="z-icon-"]:before,
.z-groupbox .grid-layout .z-toolbarbutton[disabled] [class*="z-icon-"], .z-groupbox .grid-layout .z-toolbarbutton[disabled] [class*="z-icon-"]:before,
.z-groupbox .grid-layout .z-datebox-disabled .z-datebox-button [class*="z-icon-"], .z-groupbox .grid-layout .z-datebox-disabled .z-datebox-button [class*="z-icon-"]:before,
.z-toolbar .z-toolbar-content .z-button[disabled] [class*="z-icon-"], .z-toolbar .z-toolbar-content .z-button[disabled] [class*="z-icon-"]:before,
.z-toolbar .z-toolbar-popup .z-button[disabled] [class*="z-icon-"], .z-toolbar .z-toolbar-popup .z-button[disabled] [class*="z-icon-"]:before { color: var(--at-disabled) !important; }

.z-button-os, .z-button-os:hover { background: transparent; border: none; box-shadow: none; }
.btn-sorttab { box-shadow: none; text-shadow: none; border-radius: var(--at-radius); }
.confirm-panel .z-button { margin: 0 3px; }

<%-- ===== 10. VENTANAS, DIALOGOS Y MENSAJES ===== --%>
.z-window, .z-window-content, .z-panel, .z-panel-children, div.wc-modal, div.wc-highlighted { background-color: var(--at-surface); }
.z-window-overlapped, .z-window-popup, .z-window-modal, .z-window-highlighted {
	border: 1px solid var(--at-border); border-radius: 10px; overflow: hidden;
	box-shadow: 0 16px 48px rgba(31,41,51,0.18);
}
.z-window-modal-shadow, .z-window-overlapped-shadow, .z-window-popup-shadow, .z-window-highlighted-shadow { display: none; }
.z-window-header, .z-window-overlapped .z-window-header, .z-window-popup .z-window-header,
.z-window-modal .z-window-header, .z-window-highlighted .z-window-header {
	background: var(--at-surface); background-image: none; color: var(--at-text);
	font-size: 14px; font-weight: 600; padding: 10px 14px; border-bottom: 1px solid var(--at-border);
}
.z-window-embedded > .z-window-header { background: transparent; border: none; }
.embedded-dialog .z-window-embedded-header { color: var(--at-text); }
.z-window-icon, .z-window-close { color: var(--at-muted); }
.z-window-icon:hover, .z-window-close:hover { color: var(--at-text); background: var(--at-hover); border-radius: 6px; }
.dialog-footer, .popup-dialog .dialog-footer { background-color: var(--at-bg); border-top: 1px solid var(--at-border); box-shadow: none; }
.z-modal-mask { background: rgba(31,41,51,0.35) !important; opacity: 1 !important; }
.z-messagebox-window .z-window-content, .z-messagebox { font-size: 13px; }
.z-notification .z-notification-content { border-radius: 8px; font-size: 13px; }
.quick-form.z-window .adtab-grid.z-row.current-row .z-cell { border-top: 2px solid var(--at-brand) !important; border-bottom: 2px solid var(--at-brand) !important; }
.status-db, .status-info, .status-selected, .status-border { border-color: var(--at-border); }
.z-separator-horizontal-bar { border-color: var(--at-border); }
.z-groupbox { border-color: var(--at-border); border-radius: 8px; }
.z-groupbox-title, .z-caption-label { color: var(--at-text); font-weight: 600; }
.z-progressmeter { border-radius: 6px; border-color: var(--at-border); }
.z-progressmeter-image { background: var(--at-brand); }

<%-- ===== 11. MENU Y BUSCADOR GLOBAL ===== --%>
.z-tree .z-treerow:hover > .z-treecell, .z-tree .z-treerow-over > .z-treecell { background-color: var(--at-hover) !important; }
.menu-tree-cell, .menu-treecell-cnt, .menu-tree-cell-cnt { line-height: 26px; }
.global-search-tabpanel .highlight { background-color: var(--at-highlight); }
.global-search-tabpanel .window-name.z-label { color: var(--at-text); }
.z-menuitem-content, .z-menu-content { color: var(--at-text); }
.z-menuitem:hover > .z-menuitem-content, .z-menuitem-hover > .z-menuitem-content, .z-menu:hover > .z-menu-content { background: var(--at-hover); color: var(--at-text); }
.z-menupopup-separator { border-color: var(--at-border); }
.desktop-menu-toolbar { border-top: 1px solid var(--at-border); background: var(--at-bg); }

<%-- ===== 12. LOGIN (pantalla partida) ===== --%>
.login-window, .login-window .z-window-content, .login-north-panel, .login-south-panel { background: var(--at-surface) !important; }
.login-east-panel, .login-north-panel, .login-south-panel { display: none !important; }
.login-west-panel {
	width: 46% !important; max-width: 620px; min-width: 320px;
	border: none !important; padding: 0 !important; overflow: hidden;
	<%-- SysConfig ZK_LOGIN_SIDE_IMAGE (URL o data:) o la imagen compartida del tema --%>
	background: var(--at-text) url("${u:sysConfig('ZK_LOGIN_SIDE_IMAGE', c:encodeURL('~./theme/andesti_base/images/login-side.jpg'))}") center center / cover no-repeat !important;
}
.login-brand-panel { width: 100%; height: 100%; min-height: 100vh; display: flex; align-items: flex-end; }
.login-brand-content { width: 100%; padding: 28px 32px; box-sizing: border-box; background: rgba(31,41,51,0.72); color: #fff; }
.login-brand-content .login-brand-tagline.z-label { color: #fff; font-size: 20px; font-weight: 600; letter-spacing: -0.2px; }
.login-brand-content .login-brand-sub.z-label { display: inline-block; font-size: 13px; color: #cbd2d9; margin-top: 4px; }
.login-window .z-center { border-top: 3px solid var(--at-brand); }
<%-- sin agarraderas ni colapsado del panel de imagen --%>
.login-window > div > .z-west-splitter, .login-window .z-west-splitter, .login-window .z-west-splitter-button,
.login-west-panel > .z-west-header, .login-west-panel .z-west-collapse { display: none !important; }
.login-west-panel.z-west { border: none !important; }
<%-- formulario centrado vertical y horizontalmente en el panel derecho --%>
.login-window .z-center > .z-center-body { display: flex !important; align-items: center; justify-content: center; }
.login-window .z-center > .z-center-body > div {
	display: flex !important; flex-direction: column; justify-content: center; align-items: center;
	width: 100% !important; height: auto !important; min-height: 100%; padding: 32px 24px; box-sizing: border-box;
}
.login-window .z-window.z-window-embedded { background: transparent !important; border: none !important; box-shadow: none !important; overflow: visible; }
.login-window .z-window.z-window-embedded > .z-window-content { background: transparent !important; }
.login-box-body, .login-box-header, .login-box-footer { background: transparent !important; width: 420px; max-width: 100%; padding-left: 0; padding-right: 0; }
.login-box-header { padding-top: 0; }
.login-box-header-txt { display: none !important; }
.login-box-header-logo { text-align: center; padding-bottom: 18px !important; }
.login-box-header-logo img { max-height: 90px; max-width: 260px; width: auto; height: auto; object-fit: contain; }
<%-- etiqueta a la izquierda del campo, en la misma fila (layout del core) --%>
.login-box-body { width: 100%; border-collapse: separate; border-spacing: 0 6px; }
.login-box-body td.login-label { width: 38%; text-align: right; padding: 0 12px 0 0 !important; vertical-align: middle; white-space: nowrap; }
.login-box-body td.login-field { width: 62%; text-align: left; padding: 0 !important; vertical-align: middle; }
.login-label .z-label { color: var(--at-text-2) !important; font-weight: 500; font-size: 13px; }
.login-box-body td.login-field .z-datebox, .login-box-body td.login-field .z-combobox, .login-box-body td.login-field .z-bandbox { width: 100% !important; box-sizing: border-box; display: inline-flex; align-items: center; }
.login-box-body td.login-field .z-combobox-input, .login-box-body td.login-field .z-datebox-input, .login-box-body td.login-field .z-bandbox-input { flex: 1; min-width: 0; }
.login-box-body td.login-field .z-combobox-button, .login-box-body td.login-field .z-datebox-button { width: 30px; margin-left: -30px; height: 36px; display: inline-flex; align-items: center; justify-content: center; position: relative; }
.login-field input:not([type="checkbox"]), .login-field .z-combobox-input, .login-field .z-textbox, .login-field .z-combobox {
	width: 100% !important; box-sizing: border-box;
}
.login-field input:not([type="checkbox"]), .login-field .z-combobox-input, .login-field .z-textbox, .login-field .z-datebox-input {
	height: 36px; padding: 0 12px; font-size: 14px; border: 1px solid var(--at-border-strong) !important; border-radius: var(--at-radius) !important;
}
.login-field input[type="checkbox"] { accent-color: var(--at-fill); width: 16px; height: 16px; margin: 0; vertical-align: middle; }
.login-field input[type="checkbox"]:focus { box-shadow: 0 0 0 3px var(--at-soft); border-radius: 3px; }
.login-field .z-checkbox { display: inline-flex; align-items: center; gap: 8px; }
.login-field .z-checkbox-content, .login-field .z-checkbox-content .z-label { font-size: 13px; color: var(--at-text); }
.login-box-body td.login-field:has(.z-checkbox) { padding-top: 4px !important; }
.login-box-body td.login-field:has(.z-a) { padding-top: 6px !important; }
.login-box-body .z-a { font-size: 13px; font-weight: 500; text-decoration: none; }
.login-box-body .z-a:hover { text-decoration: underline; }
.login-box-footer { height: auto; }
.login-box-footer .confirm-panel, .login-box-footer-pnl { width: 100% !important; margin: 0; padding-top: 22px !important; }
.login-box-footer .confirm-panel { display: flex; align-items: center; gap: 10px; width: 100% !important; box-sizing: border-box; }
.login-box-footer .confirm-panel-right, .login-box-footer .confirm-panel-left { float: none; display: flex; align-items: center; gap: 10px; flex: 1; min-width: 0; }
.login-box-footer .confirm-panel-left:empty, .login-box-footer .confirm-panel-center:empty { display: none; }
<%-- botones centrados bajo el formulario, alineados con el logo --%>
.login-box-footer .confirm-panel, .login-box-footer .confirm-panel-right { justify-content: center; padding-left: 0 !important; padding-right: 0 !important; }
.login-box-footer .confirm-panel-right > .z-hlayout-inner { padding-right: 0 !important; }
.login-btn, .login-btn.z-button { height: 40px; min-height: 40px; padding: 0 20px !important; border-radius: var(--at-radius) !important; font-size: 14px; font-weight: 600; }
<%-- el boton OK va ancho y con el texto de su tooltip (idioma del usuario) junto al icono --%>
.login-btn.btn-ok.z-button, .login-btn.z-button:has(.z-icon-Ok) { flex: 1 1 auto; min-width: 140px; justify-content: center; }
.login-btn.btn-cancel.z-button, .login-btn.z-button:has(.z-icon-Cancel) { flex: 0 0 auto; white-space: nowrap; }
<%-- si el boton OK viene solo con icono, se agrega el texto de su tooltip (vacio si no lo tiene) --%>
.login-btn.btn-ok.z-button::after, .login-btn.z-button:has(.z-icon-Ok)::after { content: attr(title); margin-left: 8px; font-size: 14px; font-weight: 600; color: #fff; }
.login-btn.z-button:has(.z-icon-Help), .login-btn.btn-help.z-button { width: auto; min-width: 40px; padding: 0 12px !important; justify-content: center; white-space: nowrap; }
.login-box-footer .login-btn.btn-ok.z-button, .login-btn.z-button:has(.z-icon-Ok) {
	background: var(--at-fill) !important; background-image: none !important; color: #fff !important; border: 1px solid transparent !important;
}
.login-box-footer .login-btn.btn-ok.z-button:hover, .login-btn.z-button:has(.z-icon-Ok):hover { background: var(--at-fill-hover) !important; }
.login-btn.btn-ok.z-button .z-icon-Ok:before, .login-btn.z-button:has(.z-icon-Ok) [class^="z-icon-"]:before { color: #fff !important; }
.login-btn.btn-cancel.z-button, .login-btn.z-button:has(.z-icon-Cancel) {
	background: var(--at-surface) !important; background-image: none !important; color: var(--at-text-2) !important; border: 1px solid var(--at-border-strong) !important;
}
.login-btn.z-button:has(.z-icon-Help), .login-btn.btn-help.z-button {
	background: transparent !important; background-image: none !important; color: var(--at-muted) !important; border: 1px solid transparent !important;
}
.login-btn.btn-cancel.z-button:hover, .login-btn.z-button:has(.z-icon-Cancel):hover,
.login-btn.z-button:has(.z-icon-Help):hover, .login-btn.btn-help.z-button:hover { background: var(--at-bg) !important; color: var(--at-text) !important; }
.login-btn.btn-cancel.z-button .z-icon-Cancel:before, .login-btn.z-button:has(.z-icon-Cancel) [class^="z-icon-"]:before,
.login-btn.z-button:has(.z-icon-Help) [class^="z-icon-"]:before, .login-btn.btn-help.z-button [class^="z-icon-"]:before { color: var(--at-text-2) !important; }
.sso-login-btn { border: 1px solid var(--at-border-strong) !important; background: var(--at-surface) !important; color: var(--at-text) !important; }
.password-reset-message { color: var(--at-muted); font-size: 12px; }

@media screen and (max-width: 900px) {
	.login-west-panel { display: none !important; }
	.login-box-body, .login-box-header, .login-box-footer { width: 92%; }
}
