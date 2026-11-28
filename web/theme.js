/**
 * ElevateWorkforce - Platform Theme Engine
 * Provides persistent Light/Dark mode toggling with instant pre-render hydration,
 * cross-tab synchronization, and seamless UI state updates.
 */

(function() {
    'use strict';

    var STORAGE_KEY = 'elevate_theme';

    /**
     * Determines user's theme preference
     */
    function getPreferredTheme() {
        var savedTheme = localStorage.getItem(STORAGE_KEY);
        if (savedTheme === 'dark' || savedTheme === 'light') {
            return savedTheme;
        }
        // Fallback to legacy key if present
        var legacy = localStorage.getItem('theme');
        if (legacy === 'dark' || legacy === 'light') {
            return legacy;
        }
        // System preference
        if (window.matchMedia && window.matchMedia('(prefers-color-scheme: dark)').matches) {
            return 'dark';
        }
        return 'light';
    }

    /**
     * Applies theme to DOM
     */
    function applyTheme(theme, transition) {
        var doc = document.documentElement;
        
        if (transition) {
            doc.classList.add('theme-transitioning');
            window.clearTimeout(window.__themeTransitionTimeout);
            window.__themeTransitionTimeout = window.setTimeout(function() {
                doc.classList.remove('theme-transitioning');
            }, 300);
        }

        doc.setAttribute('data-theme', theme);
        if (theme === 'dark') {
            doc.classList.add('dark-mode');
            doc.classList.remove('light-mode');
            if (document.body) {
                document.body.classList.add('dark-mode');
                document.body.classList.remove('light-mode');
            }
        } else {
            doc.classList.add('light-mode');
            doc.classList.remove('dark-mode');
            if (document.body) {
                document.body.classList.add('light-mode');
                document.body.classList.remove('dark-mode');
            }
        }

        updateAllToggleButtons(theme);

        // Dispatch custom event for widgets/charts
        try {
            window.dispatchEvent(new CustomEvent('portalThemeChanged', { detail: { theme: theme } }));
        } catch (e) {}
    }

    /**
     * Updates label and state on all theme buttons on the current page
     */
    function updateAllToggleButtons(theme) {
        var isDark = (theme === 'dark');
        var buttons = document.querySelectorAll('.btn-theme-toggle, .btn-header-theme-toggle, .sidebar-theme-toggle, [data-theme-toggle]');
        
        buttons.forEach(function(btn) {
            // Update aria attribute
            btn.setAttribute('aria-checked', isDark ? 'true' : 'false');
            btn.setAttribute('title', isDark ? 'Switch to Light Mode' : 'Switch to Dark Mode');

            // Update text elements if present
            var textElem = btn.querySelector('.theme-toggle-text, .theme-label-text, .sidebar-theme-label');
            if (textElem) {
                if (btn.classList.contains('sidebar-theme-toggle')) {
                    textElem.textContent = isDark ? 'Dark Mode' : 'Light Mode';
                } else if (btn.classList.contains('btn-header-theme-toggle')) {
                    textElem.textContent = isDark ? 'Light' : 'Dark';
                } else {
                    textElem.textContent = isDark ? 'Light Mode' : 'Dark Mode';
                }
            }

            // If button has active class for slider
            if (isDark) {
                btn.classList.add('is-dark');
                btn.classList.remove('is-light');
            } else {
                btn.classList.add('is-light');
                btn.classList.remove('is-dark');
            }
        });
    }

    /**
     * Toggles between light and dark
     */
    window.togglePortalTheme = function() {
        var current = document.documentElement.getAttribute('data-theme') || getPreferredTheme();
        var nextTheme = (current === 'dark') ? 'light' : 'dark';
        try {
            localStorage.setItem(STORAGE_KEY, nextTheme);
            localStorage.setItem('theme', nextTheme); // back-compat
        } catch (e) {}
        applyTheme(nextTheme, true);
    };

    /**
     * Explicit theme setter
     */
    window.setPortalTheme = function(theme) {
        if (theme !== 'dark' && theme !== 'light') return;
        try {
            localStorage.setItem(STORAGE_KEY, theme);
            localStorage.setItem('theme', theme);
        } catch (e) {}
        applyTheme(theme, true);
    };

    window.getPortalTheme = function() {
        return document.documentElement.getAttribute('data-theme') || getPreferredTheme();
    };

    // Immediate initial execution to set attributes before first paint
    var initialTheme = getPreferredTheme();
    applyTheme(initialTheme, false);

    // Sync UI buttons once DOM is loaded
    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', function() {
            applyTheme(getPreferredTheme(), false);
        });
    } else {
        applyTheme(getPreferredTheme(), false);
    }

    // Sync across browser tabs
    window.addEventListener('storage', function(e) {
        if (e.key === STORAGE_KEY || e.key === 'theme') {
            if (e.newValue === 'dark' || e.newValue === 'light') {
                applyTheme(e.newValue, true);
            }
        }
    });

    // Listen to OS system color scheme changes if user hasn't explicitly set one
    if (window.matchMedia) {
        window.matchMedia('(prefers-color-scheme: dark)').addEventListener('change', function(e) {
            if (!localStorage.getItem(STORAGE_KEY) && !localStorage.getItem('theme')) {
                applyTheme(e.matches ? 'dark' : 'light', true);
            }
        });
    }
})();
