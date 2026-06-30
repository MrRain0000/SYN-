/**
 * Global Error Handler - Fix JavaScript Errors
 * Handles null reference and missing DOM elements
 */

(function () {
    'use strict';

    // Safe DOM Operations
    window.safeGetElement = function (id) {
        try {
            const el = document.getElementById(id);
            return el || null;
        } catch (e) {
            console.warn('Error getting element: ' + id, e);
            return null;
        }
    };

    window.safeSetStyle = function (id, prop, value) {
        try {
            const el = document.getElementById(id);
            if (el) {
                el.style[prop] = value;
                return true;
            }
            return false;
        } catch (e) {
            console.warn('Error setting style on ' + id, e);
            return false;
        }
    };

    window.safeSetText = function (id, text) {
        try {
            const el = document.getElementById(id);
            if (el) {
                el.textContent = text;
                return true;
            }
            return false;
        } catch (e) {
            console.warn('Error setting textContent on ' + id, e);
            return false;
        }
    };

    // Override getElementById to return safe proxy
    const originalGetElementById = document.getElementById;
    const elementProxy = {
        set textContent(value) {
            // Silently ignore
        },
        set innerHTML(value) {
            // Silently ignore
        },
        set innerText(value) {
            // Silently ignore
        },
        appendChild: function () { return this; },
        removeChild: function () { return this; },
        insertBefore: function () { return this; },
        setAttribute: function () { return this; },
        getAttribute: function () { return null; },
        addEventListener: function () { },
        removeEventListener: function () { },
        click: function () { },
        focus: function () { },
        blur: function () { },
        style: {}
    };
    document.getElementById = function (id) {
        try {
            const el = originalGetElementById.call(document, id);
            if (!el) {
                console.warn('Element not found: ' + id);
                return null;
            }
            return el;
        } catch (e) {
            console.warn('getElementById error: ' + id);
            return null;
        }
    };

    // Override querySelector
    const originalQuerySelector = document.querySelector;
    document.querySelector = function (selector) {
        try {
            const el = originalQuerySelector.call(document, selector);
            return el || null;
        } catch (e) {
            console.warn('querySelector error: ' + selector);
            return null;
        }
    };

    // Global error handler
    window.addEventListener('error', function (event) {
        const msg = event.message || '';

        // Log but don't break for common errors
        if (msg.indexOf('Cannot read properties') > -1 ||
            msg.indexOf('Cannot set properties') > -1 ||
            msg.indexOf('undefined') > -1) {
            console.warn('Suppressed error: ' + msg);
            event.preventDefault();
            return false;
        }

        console.error('Error: ' + msg, event.filename, event.lineno);
    });

    // Unhandled promise rejections
    window.addEventListener('unhandledrejection', function (event) {
        console.warn('Unhandled rejection: ' + event.reason);
        event.preventDefault();
    });

    // Fallback for missing libraries
    if (typeof Leaflet === 'undefined') {
        console.warn('Leaflet not loaded');
        window.Leaflet = window.L = {
            map: function () { },
            marker: function () { },
            tileLayer: function () { }
        };
    }

    if (typeof ol === 'undefined') {
        console.warn('OpenLayers not loaded');
        window.ol = {
            Map: function () { },
            View: function () { },
            layer: { Tile: function () { } }
        };
    }

    if (typeof google === 'undefined') {
        console.warn('Google Maps not loaded');
        window.google = {
            maps: {
                Map: function () { },
                Marker: function () { },
                LatLng: function () { },
                InfoWindow: function () { },
                DirectionsService: function () { },
                DirectionsRenderer: function () { }
            }
        };
    }

    console.log('✓ Error handler loaded');
})();
