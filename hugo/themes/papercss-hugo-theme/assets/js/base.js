(function () {
    var KEY = 'color-scheme';
    var mql = window.matchMedia('(prefers-color-scheme: dark)');

    function getStored() {
        try {
            var v = localStorage.getItem(KEY);
            return (v === 'light' || v === 'dark') ? v : null;
        } catch (e) {
            return null;
        }
    }
    function setStored(v) {
        try {
            localStorage.setItem(KEY, v);
        } catch (e) { /* ignore */ }
    }
    function apply(theme) {
        document.documentElement.className = theme;
    }

    var theme = getStored() || (mql.matches ? 'dark' : 'light');
    apply(theme);

    // Follow the OS setting while the user has no stored preference.
    if (!getStored()) {
        var onChange = function (e) {
            if (getStored()) { return; }
            theme = e.matches ? 'dark' : 'light';
            apply(theme);
            var t = document.getElementById('color-scheme-toggle');
            if (t) { t.checked = (theme === 'dark'); }
        };
        if (mql.addEventListener) {
            mql.addEventListener('change', onChange);
        } else if (mql.addListener) {
            mql.addListener(onChange);
        }
    }

    document.addEventListener('DOMContentLoaded', function () {
        var toggle = document.getElementById('color-scheme-toggle');
        if (!toggle) { return; }
        toggle.checked = (theme === 'dark');
        toggle.addEventListener('change', function () {
            theme = toggle.checked ? 'dark' : 'light';
            apply(theme);
            setStored(theme);
        });
    });
})();
