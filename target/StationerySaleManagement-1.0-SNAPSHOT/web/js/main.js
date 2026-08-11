// Main JS for StationerySale Management

// Confirm cancellation of an order
function confirmCancelOrder(event) {
    if (!confirm("Bạn có chắc chắn muốn hủy đơn hàng này không?")) {
        event.preventDefault();
    }
}

// Confirm deletion of product or category
function confirmDelete(event, itemName) {
    if (!confirm("Bạn có chắc chắn muốn xóa " + itemName + " này không?")) {
        event.preventDefault();
    }
}

// Light / dark mode toggle (theme itself is applied early in header.jsp to avoid a flash)
function updateThemeIcon(theme) {
    var icon = document.getElementById('themeToggleIcon');
    if (!icon) return;
    icon.className = theme === 'dark' ? 'bi bi-sun fs-5' : 'bi bi-moon-stars fs-5';
}

function toggleTheme() {
    var html = document.documentElement;
    var next = html.getAttribute('data-bs-theme') === 'dark' ? 'light' : 'dark';
    html.setAttribute('data-bs-theme', next);
    localStorage.setItem('theme', next);
    updateThemeIcon(next);
}

document.addEventListener('DOMContentLoaded', function () {
    updateThemeIcon(document.documentElement.getAttribute('data-bs-theme') || 'light');
});
