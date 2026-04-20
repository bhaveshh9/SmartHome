<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    request.setAttribute("pageTitle",    "Add Device");
    request.setAttribute("pageSubtitle", "Register a new smart device");
    request.setAttribute("activePage",   "addDevice");
%>
<%@ include file="header.jsp" %>

<div class="card form-card">
    <div class="card-header">
        <span class="card-title">➕ New Device</span>
        <a href="${pageContext.request.contextPath}/devices" class="btn btn-outline btn-sm">← Back</a>
    </div>

    <div style="padding: 24px;">

        <!-- Error Alert -->
        <c:if test="${not empty error}">
            <div class="alert alert-danger">${error}</div>
        </c:if>

        <form action="${pageContext.request.contextPath}/devices" method="post">
            <input type="hidden" name="action" value="add">

            <!-- Device Name -->
            <div class="form-group">
                <label class="form-label" for="deviceName">Device Name <span style="color:var(--danger)">*</span></label>
                <input type="text"
                       id="deviceName"
                       name="deviceName"
                       class="form-control"
                       placeholder="e.g. Living Room Light"
                       required
                       maxlength="100">
                <div class="form-hint">Give your device a descriptive name.</div>
            </div>

            <!-- Device Type -->
            <div class="form-group">
                <label class="form-label" for="deviceType">Device Type <span style="color:var(--danger)">*</span></label>
                <select id="deviceType" name="deviceType" class="form-control" required onchange="updatePreview(this.value)">
                    <option value="" disabled selected>Select a type...</option>
                    <option value="Light">💡 Light</option>
                    <option value="Fan">🌀 Fan</option>
                    <option value="AC">❄️ AC / Air Conditioner</option>
                    <option value="TV">📺 Television</option>
                    <option value="Lock">🔒 Smart Lock</option>
                    <option value="Other">🔌 Other</option>
                </select>
            </div>

            <!-- Room -->
            <div class="form-group">
                <label class="form-label" for="roomId">Room <span style="color:var(--danger)">*</span></label>
                <select id="roomId" name="roomId" class="form-control" required>
                    <option value="" disabled selected>Select a room...</option>
                    <c:forEach var="room" items="${rooms}">
                        <option value="${room.id}">${room.roomName} (${room.roomType})</option>
                    </c:forEach>
                </select>
            </div>

            <!-- Preview -->
            <div id="previewBox" style="display:none; margin-bottom:20px;">
                <div class="form-label">Preview</div>
                <div style="display:flex; align-items:center; gap:12px;
                            background:var(--surface-2); border-radius:var(--radius-sm);
                            padding:12px 16px; border:1px solid var(--border);">
                    <span id="previewIcon" style="font-size:28px;"></span>
                    <div>
                        <div style="font-weight:600; font-size:14px;" id="previewName">Your Device</div>
                        <div style="font-size:12px; color:var(--text-muted);" id="previewType"></div>
                        <span class="badge badge-off" style="margin-top:4px;">○ OFF</span>
                    </div>
                </div>
            </div>

            <!-- Submit -->
            <div style="display:flex; gap:10px; margin-top:8px;">
                <button type="submit" class="btn btn-primary">✅ Add Device</button>
                <a href="${pageContext.request.contextPath}/devices" class="btn btn-outline">Cancel</a>
            </div>
        </form>
    </div>
</div>

<script>
const icons = { Light:'💡', Fan:'🌀', AC:'❄️', TV:'📺', Lock:'🔒', Other:'🔌' };

function updatePreview(type) {
    const icon     = icons[type] || '🔌';
    const nameEl   = document.getElementById('deviceName');
    const preview  = document.getElementById('previewBox');
    preview.style.display      = 'flex';
    document.getElementById('previewIcon').textContent = icon;
    document.getElementById('previewType').textContent = type;
    document.getElementById('previewName').textContent = nameEl.value || 'Your Device';
}

document.getElementById('deviceName').addEventListener('input', function() {
    const nameEl = document.getElementById('previewName');
    if (nameEl) nameEl.textContent = this.value || 'Your Device';
});
</script>

<%@ include file="footer.jsp" %>
