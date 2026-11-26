// ==UserScript==
// @name         steamdb
// @namespace    https://soulogic.com/
// @version      2026-11-26
// @description  hide countries
// @author       Zheng Kai
// @match        https://steamdb.info/*
// @icon         https://www.google.com/s2/favicons?sz=64&domain=steamdb.info
// @grant        GM_addStyle
// ==/UserScript==

(() => {
	'use strict';

	const countries = [
		'ua', 'in', 'az', 'ar', 'tr', 'za', 'kw', 'sa', 'kz', 'qa',
		'pe', 'cl', 'jp', 'id', 'ae', 'uy', 'ph', 'nz', 'hk', 'pk',
		'tw', 'co', 'kr', 'th', 'sg', 'br', 'ca', 'cr', 'au', 'my',
		'uk', 'eu', 'il', 'mx', 'pl', 'no', 'ch', 'ru', 'vn'
	];

	GM_addStyle(
		countries.map(cc => `tr:has(td.price-line[data-cc="${cc}"]) { display: none !important; }`).join('\n')
	);
})();
