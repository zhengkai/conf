// ==UserScript==
// @name         Twitter Cleaner
// @namespace    http://tampermonkey.net/
// @version      2026-12-28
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
        div[data-input-modality="pointer"] div[data-slot="xds-callout"],
        div[aria-live="polite"],
        a[href="/i/jf/creators/studio"],
        aside[aria-label="Get Grok Bot with X Premium"],
        div[data-testid="analytics-preview"],
        div:has(> div > div > div[aria-label="todo"]),
        div:has(> div > button[data-testid="dismiss-button"]),
        div:has(> aside[aria-label="推荐关注"]),
        button[aria-label="Grok"]
        div[data-slot="xds-callout"],
        div:has(> div > button[aria-label="聊天"]),
        div:has(> aside[aria-label="订阅 Premium"]) {
            display: none !important;
        }
    `);

	const loop = () => {
		let i = 0;

		document.querySelectorAll(
			'article a[rel~="noopener"][target="_blank"]:not([data-marked]), article a[id$="-social"]:not([data-marked])'
		).forEach((a) => {
			i++;
			a.setAttribute("data-marked", "1");

			const s = a.innerText.trim();
			let reason = '';

			if (s.endsWith("广告") || s.endsWith("付费合作")) {
				reason = '广告标记';
			} else {
				const attachments = a.closest('[id$="-attachments"]');

				if (attachments) {
					const links = attachments.querySelectorAll('a[href]');
					let hasImage = false;
					let hasCTA = false;

					for (const link of links) {
						if (link.href !== a.href) {
							continue;
						}

						if (link.querySelector('img')) {
							hasImage = true;
						}

						const text = link.innerText.trim();

						if (
							text === '现在订购' ||
							text === '了解更多'
						) {
							hasCTA = true;
						}
					}

					if (hasImage && hasCTA) {
						reason = '商业 CTA';
					}
				}
			}

			if (reason) {
				a.closest('article').style.display = 'none';
				console.log('mark one', reason, s);
			}
		});

		if (i) {
			console.log('i = ', i);
		}
	};
	window.setInterval(loop, 500);
})();
