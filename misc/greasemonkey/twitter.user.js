// ==UserScript==
// @name         Twitter Cleaner
// @namespace    http://tampermonkey.net/
// @version      2026-11-14
// @description  try to take over the world!
// @author       You
// @match        https://x.com/*
// @icon         https://www.google.com/s2/favicons?sz=64&domain=x.com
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
        div:has(> div > button[data-testid="dismiss-button"]),
        div:has(> aside[aria-label="推荐关注"]),
        div:has(> div > button[aria-label="Grok"]),
        div:has(> div > button[aria-label="聊天"]),
        div:has(> aside[aria-label="订阅 Premium"]) {
            display: none !important;
        }
    `);
})();
