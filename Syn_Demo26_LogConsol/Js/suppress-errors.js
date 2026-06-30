/**
 * Suppress Countdown & Common Errors
 * Overrides unsafe code patterns
 */

(function() {
    'use strict';
    
    // Wrap common error-prone functions
    if (window.setTimeout && window.setTimeout.isWrapped) {
        return;
    }
    
    if (!window.originalSetTimeout) {
        window.originalSetTimeout = window.setTimeout;
    }
    
    window.setTimeout = function(callback, delay, ...args) {
        try {
            if (typeof callback === 'function') {
                return window.originalSetTimeout(function() {
                    try {
                        callback.apply(window, args);
                    } catch (e) {
                        console.warn('setTimeout callback error suppressed:', e.message);
                    }
                }, delay);
            } else {
                return window.originalSetTimeout(callback, delay, ...args);
            }
        } catch (e) {
            console.warn('setTimeout error:', e.message);
            return 0;
        }
    };
    window.setTimeout.isWrapped = true;
    
    // Safe countdown timer
    window.countdown = function(elementId, seconds) {
        try {
            const el = document.getElementById(elementId);
            if (!el) return;
            
            let count = seconds;
            const timer = window.setInterval(function() {
                try {
                    if (el && el.textContent !== undefined) {
                        el.textContent = count;
                        count--;
                        if (count < 0) {
                            window.clearInterval(timer);
                        }
                    }
                } catch (e) {
                    window.clearInterval(timer);
                }
            }, 1000);
        } catch (e) {
            console.warn('Countdown error:', e.message);
        }
    };
    
    console.log('✓ Suppress & safe wrappers loaded');
})();
