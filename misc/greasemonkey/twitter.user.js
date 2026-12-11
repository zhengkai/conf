// ==UserScript==
// @name         Twitter Cleaner
// @namespace    http://tampermonkey.net/
// @version      2026-12-11
// @description  try to take over the world!
// @author       You
// @match        https://x.com/*
// @icon         https://www.google.com/s2/favicons?sz=64&domain=x.com
// @run-at       document-start
// @grant        GM_addStyle
// ==/UserScript==

(() => {
	'use strict';

	GM_addStyle(`
        a[href="/explore"],
        a[href="/i/calls"],
        a[href="/i/chat"],
        a[href="/i/premium_sign_up"],
        a[href="/i/connect_people"],
        aside[aria-label="Get Grok Bot with X Premium"],
        div[data-testid="analytics-preview"],
        div:has(> div > div > div > a[href="/i/premium_sign_up"]),
        div:has(> div > div > div[aria-label="todo"]),
        div:has(> div > button[data-testid="dismiss-button"]),
        div:has(> aside[aria-label="推荐关注"]),
        div:has(> div > button[aria-label="Grok"]),
        div:has(> div > button[aria-label="聊天"]),
        div:has(> aside[aria-label="订阅 Premium"]) {
            display: none !important;
        }
    `);

	const loop = () => {
		let i = 0;
		document.querySelectorAll('article a[rel="noopener noreferrer nofollow"][target="_blank"]:not([data-marked])').forEach((a) => {
			i++;
			a.setAttribute("data-marked", "1");
			const s = a.innerText.trim();
			if (s.endsWith("广告") || s.endsWith("付费合作")) {
				a.closest("article").closest("div").style.display = 'none';
				console.log('mark one', a.innerText);
			}
		});
		if (i) {
			console.log('i = ', i);
		}
	};
	window.setInterval(loop, 500);
})();
