/* TrustCart - small front-end helpers */

/* Show a short message in the bottom-right toast */
function showToast(message, style) {
    var toastEl = document.getElementById('demoToast');
    if (!toastEl) { alert(message); return; }
    toastEl.className = 'toast align-items-center border-0 text-bg-' + (style || 'primary');
    document.getElementById('demoToastBody').textContent = message;
    bootstrap.Toast.getOrCreateInstance(toastEl, { delay: 3500 }).show();
}

document.addEventListener('DOMContentLoaded', function () {

    /* Bootstrap form validation for forms with class .needs-validation */
    document.querySelectorAll('form.needs-validation').forEach(function (form) {
        form.addEventListener('submit', function (e) {
            if (!form.checkValidity()) {
                e.preventDefault();
                e.stopPropagation();
            }
            form.classList.add('was-validated');
        });
    });

    /* Register page: password confirmation must match */
    var pw = document.getElementById('password');
    var pw2 = document.getElementById('confirm_password');
    if (pw && pw2) {
        var check = function () {
            pw2.setCustomValidity(pw.value === pw2.value ? '' : 'Passwords do not match');
        };
        pw.addEventListener('input', check);
        pw2.addEventListener('input', check);
    }

    /* Register page: show store fields only for sellers */
    var roleSelect = document.getElementById('role');
    var sellerFields = document.getElementById('sellerFields');
    if (roleSelect && sellerFields) {
        var toggle = function () {
            var isSeller = roleSelect.value === 'seller';
            sellerFields.classList.toggle('d-none', !isSeller);
            sellerFields.querySelectorAll('input, textarea').forEach(function (f) { f.required = isSeller; });
        };
        roleSelect.addEventListener('change', toggle);
        toggle();
    }

    /* Compare checkboxes on the products page: max 3 */
    var compareBoxes = document.querySelectorAll('.compare-check');
    var compareBtn = document.getElementById('compareBtn');
    if (compareBoxes.length && compareBtn) {
        var update = function () {
            var checked = document.querySelectorAll('.compare-check:checked');
            compareBtn.disabled = checked.length < 2;
            document.getElementById('compareCount').textContent = checked.length;
            compareBoxes.forEach(function (b) { b.disabled = !b.checked && checked.length >= 3; });
        };
        compareBoxes.forEach(function (b) { b.addEventListener('change', update); });
        update();
    }

    /* Home page: count-up numbers (<div class="counter" data-count="21">) */
    var animateCounter = function (el) {
        var target = parseInt(el.getAttribute('data-count'), 10) || 0;
        var suffix = el.getAttribute('data-suffix') || '';
        var start = null;
        var step = function (ts) {
            if (!start) { start = ts; }
            var progress = Math.min((ts - start) / 1200, 1);
            el.textContent = Math.round(target * (1 - Math.pow(1 - progress, 3))) + suffix;
            if (progress < 1) { requestAnimationFrame(step); }
        };
        requestAnimationFrame(step);
    };

    /* Fade-in sections and start counters when they scroll into view */
    var watched = document.querySelectorAll('.reveal, .counter');
    if ('IntersectionObserver' in window) {
        var observer = new IntersectionObserver(function (entries) {
            entries.forEach(function (entry) {
                if (!entry.isIntersecting) { return; }
                if (entry.target.classList.contains('counter')) {
                    animateCounter(entry.target);
                } else {
                    entry.target.classList.add('visible');
                }
                observer.unobserve(entry.target);
            });
        }, { threshold: 0.15 });
        watched.forEach(function (el) { observer.observe(el); });
    } else {
        watched.forEach(function (el) {
            el.classList.add('visible');
            if (el.classList.contains('counter')) { el.textContent = el.getAttribute('data-count') + (el.getAttribute('data-suffix') || ''); }
        });
    }

    /* Simple client-side table filter: <input data-table-filter="#tableId"> */
    document.querySelectorAll('[data-table-filter]').forEach(function (input) {
        var table = document.querySelector(input.getAttribute('data-table-filter'));
        input.addEventListener('input', function () {
            var term = input.value.toLowerCase();
            table.querySelectorAll('tbody tr').forEach(function (row) {
                row.style.display = row.textContent.toLowerCase().indexOf(term) > -1 ? '' : 'none';
            });
        });
    });
});
