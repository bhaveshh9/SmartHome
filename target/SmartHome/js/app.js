/* SmartHome IoT System — Main JavaScript */

// ── Device Toggle ─────────────────────────────────────────────
function toggleDevice(deviceId, currentStatus) {
    const url = contextPath + '/devices?action=toggle&id=' + deviceId + '&currentStatus=' + currentStatus;
    window.location.href = url;
}

// ── Confirm Delete ─────────────────────────────────────────────
function confirmDelete(deviceId) {
    if (confirm('Are you sure you want to delete this device?\nThis action cannot be undone.')) {
        window.location.href = contextPath + '/devices?action=delete&id=' + deviceId;
    }
}

// ── Auto-dismiss alerts ───────────────────────────────────────
document.addEventListener('DOMContentLoaded', function () {
    const alert = document.querySelector('.alert');
    if (alert) {
        setTimeout(function () {
            alert.style.transition = 'opacity .4s';
            alert.style.opacity    = '0';
            setTimeout(() => alert.remove(), 400);
        }, 3000);
    }
});

// ── Device type → icon map ─────────────────────────────────────
const DEVICE_ICONS = {
    Light:  '💡',
    Fan:    '🌀',
    AC:     '❄️',
    TV:     '📺',
    Lock:   '🔒',
    Other:  '🔌'
};

function getIcon(type) {
    return DEVICE_ICONS[type] || DEVICE_ICONS['Other'];
}
