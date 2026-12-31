/*
 * Temas AndesTI - boton claro/oscuro/automatico y densidad normal/compacta en la cabecera.
 * Solo navegador: la eleccion queda en localStorage (por navegador, no por usuario de iDempiere).
 * Al cambiar este archivo, subir ?v= en metainfo/zk/lang-addon.xml (ZK lo cachea un año).
 *
 * Adaptado de Soropeza Theme for iDempiere (https://github.com/sergioropeza/com.soropeza.theme)
 * Copyright (C) Sergio Oropeza - GPL-2.0-or-later. Modificado por AndesTI.
 */
(function () {
	var KEY_THEME = 'andesti.theme.mode';
	var KEY_DENSITY = 'andesti.theme.density';
	var DARK_HREF = 'dark.css.dsp';
	var TEXT_ES = {
		light: 'Tema: claro (clic para oscuro)',
		dark: 'Tema: oscuro (clic para automático)',
		auto: 'Tema: automático, según el sistema (clic para claro)',
		normal: 'Densidad: normal (clic para compacta)',
		compact: 'Densidad: compacta (clic para normal)'
	};
	var TEXT_EN = {
		light: 'Theme: light (click for dark)',
		dark: 'Theme: dark (click for automatic)',
		auto: 'Theme: automatic, follows the OS (click for light)',
		normal: 'Density: normal (click for compact)',
		compact: 'Density: compact (click for normal)'
	};
	// idioma de la sesion iDempiere (ZK lo deja en zk.LAN_TAG); si no, el del navegador
	function text(key) {
		var lang = (window.zk && zk.LAN_TAG) || navigator.language || '';
		return (lang.toLowerCase().indexOf('es') === 0 ? TEXT_ES : TEXT_EN)[key];
	}

	function read(key) {
		try { return window.localStorage.getItem(key); } catch (e) { return null; }
	}
	function write(key, value) {
		try { window.localStorage.setItem(key, value); } catch (e) { /* navegacion privada */ }
	}
	function osDark() {
		return !!(window.matchMedia && window.matchMedia('(prefers-color-scheme: dark)').matches);
	}
	// el script se carga con cualquier tema del servidor: solo actua en los andesti_*
	function themeLink() {
		return document.querySelector('link[href*="/theme/andesti_"][href*="/theme.css.dsp"]');
	}
	function isDesktop() {
		return !!themeLink() && !!document.querySelector('.desktop-layout');
	}
	// hojas oscuras puestas por el servidor (Theme Customization), no por este script
	function serverDarkLinks() {
		var all = document.querySelectorAll('link[href*="' + DARK_HREF + '"]');
		var list = [];
		for (var i = 0; i < all.length; i++)
			if (!all[i].classList.contains('at-dark-link'))
				list.push(all[i]);
		return list;
	}
	function darkHref() {
		var theme = themeLink();
		return theme ? theme.href.replace(/theme\.css\.dsp.*$/, DARK_HREF) : null;
	}

	// link.disabled no es fiable antes de cargar la hoja: se conmuta con el atributo media
	function setActive(link, active) {
		link.media = active ? 'all' : 'not all';
	}

	function currentTheme() {
		var pref = read(KEY_THEME);
		if (pref === 'light' || pref === 'dark' || pref === 'auto')
			return pref;
		// sin eleccion del usuario: lo que configuro el administrador
		return serverDarkLinks().length > 0 ? 'dark' : 'light';
	}

	function applyTheme() {
		if (!isDesktop())
			return;   // el login queda siempre claro
		var pref = currentTheme();
		var dark = pref === 'dark' || (pref === 'auto' && osDark());
		var server = serverDarkLinks();
		for (var i = 0; i < server.length; i++)
			setActive(server[i], dark);
		var own = document.querySelector('link.at-dark-link');
		if (dark && server.length === 0 && !own) {
			var href = darkHref();
			if (href) {
				own = document.createElement('link');
				own.rel = 'stylesheet';
				own.className = 'at-dark-link';
				own.href = href;
				document.head.appendChild(own);
			}
		} else if (own) {
			setActive(own, dark && server.length === 0);
		}
		document.documentElement.classList.toggle('at-dark', dark);
	}

	function applyDensity() {
		document.documentElement.classList.toggle('at-compact', read(KEY_DENSITY) === 'compact');
	}

	function updateButtons() {
		var t = document.querySelector('.at-theme-toggle');
		if (t) {
			var pref = currentTheme();
			t.setAttribute('data-mode', pref);
			t.title = text(pref);
		}
		var d = document.querySelector('.at-density-toggle');
		if (d) {
			var density = read(KEY_DENSITY) === 'compact' ? 'compact' : 'normal';
			d.setAttribute('data-mode', density);
			d.title = text(density);
		}
	}

	function button(cls, onClick) {
		var wrap = document.createElement('div');
		wrap.className = 'z-hlayout-inner at-header-tool';
		var a = document.createElement('a');
		a.className = 'desktop-header-font link z-toolbarbutton ' + cls;
		a.setAttribute('role', 'button');
		a.setAttribute('tabindex', '0');
		a.innerHTML = '<span class="z-toolbarbutton-content"></span>';
		a.addEventListener('click', onClick);
		a.addEventListener('keydown', function (e) {
			if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); onClick(); }
		});
		wrap.appendChild(a);
		return wrap;
	}

	function installButtons() {
		var links = document.querySelector('.desktop-user-panel .z-hlayout');
		if (!links || links.querySelector('.at-theme-toggle'))
			return;
		links.appendChild(button('at-theme-toggle', function () {
			var next = { light: 'dark', dark: 'auto', auto: 'light' }[currentTheme()];
			write(KEY_THEME, next);
			applyTheme();
			updateButtons();
		}));
		links.appendChild(button('at-density-toggle', function () {
			write(KEY_DENSITY, read(KEY_DENSITY) === 'compact' ? 'normal' : 'compact');
			applyDensity();
			updateButtons();
		}));
		updateButtons();
	}

	function refresh() {
		if (!isDesktop())
			return;
		applyDensity();
		applyTheme();
		installButtons();
	}

	// ZK arma el escritorio despues de cargar la pagina y puede rehacer la cabecera
	var pending = false;
	var observer = new MutationObserver(function () {
		if (pending) return;
		pending = true;
		window.requestAnimationFrame(function () {
			pending = false;
			refresh();
		});
	});
	function start() {
		refresh();
		observer.observe(document.body, { childList: true, subtree: true });
		if (window.matchMedia) {
			var mq = window.matchMedia('(prefers-color-scheme: dark)');
			if (mq.addEventListener)
				mq.addEventListener('change', applyTheme);
		}
	}
	if (document.readyState === 'loading')
		document.addEventListener('DOMContentLoaded', start);
	else
		start();
})();
