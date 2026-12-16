// ==UserScript==
// @name         System Font Replacer
// @namespace    http://tampermonkey.net/
// @version      0.4.4
// @description  Replaces target fonts with system fonts using the @font-face redirection hack
// @updateURL    https://raw.githubusercontent.com/pkrayzy/Krayzylist/main/Fonts.user.js
// @match        *://*.google.com/*
// @match        *://*.youtube.com/*
// @match        *://*.bing.com/*
// @match        *://*.msn.com/*
// @match        *://*.duckduckgo.com/*
// @match        *://*.search.brave.com/*
// @match        *://*/*
// @grant        GM_addStyle
// @run-at       document-start
// ==/UserScript==

(function() {
    'use strict';

    const systemFonts = [
        'app-sans',
        'Costco Sans',
        'Costco Sans Web',
        'Google Sans',
        'Google Sans Flex',
        'Montserrat',
        'Montserrat Thin',
        'Noto Sans',
        'Open Sans',
        'Proxima Nova',
        'sans',
        'Segoe UI',
        'Syne',
        'VCNudge',
        'Yahoo Sans',
        'YahooSans VF',
        'YahooSans',
        'YTSans',
        'YouTube Sans'
    ];

    const sansFonts = [
        'Roboto',
        'YouTube Marquee'
    ];

    const system = "local('SF Pro Display'),local('-apple-system'),local('sans-serif')";
    const sans = "local('SF Pro Display'),local('-apple-system'),local('sans-serif')";

    // Optimization: Use a loop to build the string to avoid intermediate array allocation
    let css = '';
    for (const f of systemFonts) {
        css += `@font-face{font-family:'${f}';src:${system};font-weight:400 800;font-style:normal}` +
               `@font-face{font-family:'${f}';src:${system};font-weight:400 800;font-style:italic}`;
    }
    for (const f of sansFonts) {
        css += `@font-face{font-family:'${f}';src:${sans};font-weight:400 800;font-style:normal}` +
               `@font-face{font-family:'${f}';src:${sans};font-weight:400 800;font-style:italic}`;
    }

    if (typeof GM_addStyle !== 'undefined') {
        GM_addStyle(css);
    } else {
        const style = document.createElement('style');
        style.textContent = css;
        // document.head is often null at document-start; document.documentElement is always available
        (document.head || document.documentElement).appendChild(style);
    }
})();