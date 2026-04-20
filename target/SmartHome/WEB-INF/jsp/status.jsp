<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    request.setAttribute("pageTitle",    "Device Status");
    request.setAttribute("pageSubtitle", "Real-time status of all devices");
    request.setAttribute("activePage",   "status");
%>
<%@ include file="header.jsp" %>

<!-- ── Summary Bar ─────────────────────────────────────────── -->
<div class="stats-grid" style="grid-template-columns: repeat(3, 1fr); max-width: 540px; margin-bottom:28px;">
    <div class="stat-card">
        <div class="stat-icon blue">🔌</div>
        <div class="stat-val">${totalDevices}</div>
        <div class="stat-label">Total</div>
    </div>
    <div class="stat-card">
        <div class="stat-icon green">✅</div>
        <div class="stat-val">${activeDevices}</div>
        <div class="stat-label">Active</div>
    </div>
    <div class="stat-card">
        <div class="stat-icon red">⭕</div>
        <div class="stat-val">${inactiveDevices}</div>
        <div class="stat-label">Inactive</div>
    </div>
</div>

<!-- ── Status Grid ─────────────────────────────────────────── -->
<div class="section-header">
    <span class="section-title">All Device Statuses</span>
    <button class="btn btn-outline btn-sm" onclick="location.reload()">🔄 Refresh</button>
</div>

<c:choose>
    <c:when test="${empty devices}">
        <div class="card">
            <div class="empty-state">
                <div class="icon">📡</div>
                <h3>No devices to monitor</h3>
                <p>Add devices first to see their status here.</p>
            </div>
        </div>
    </c:when>
    <c:otherwise>
        <div class="device-grid">
            <c:forEach var="device" items="${devices}">
                <div class="device-card ${device.status == 'ON' ? 'on' : ''}"
                     style="display:flex; flex-direction:column; gap:0;">

                    <div class="device-top">
                        <!-- Icon -->
                        <div class="device-icon-wrap">
                            <c:choose>
                                <c:when test="${device.deviceType == 'Light'}">💡</c:when>
                                <c:when test="${device.deviceType == 'Fan'}">🌀</c:when>
                                <c:when test="${device.deviceType == 'AC'}">❄️</c:when>
                                <c:when test="${device.deviceType == 'TV'}">📺</c:when>
                                <c:when test="${device.deviceType == 'Lock'}">🔒</c:when>
                                <c:otherwise>🔌</c:otherwise>
                            </c:choose>
                        </div>

                        <!-- Status indicator -->
                        <div style="display:flex; flex-direction:column; align-items:flex-end; gap:4px;">
                            <span class="badge ${device.status == 'ON' ? 'badge-on' : 'badge-off'}">
                                ${device.status == 'ON' ? '● ON' : '○ OFF'}
                            </span>
                        </div>
                    </div>

                    <div class="device-name" style="margin-top:12px;">${device.deviceName}</div>
                    <div class="device-type">${device.deviceType}</div>
                    <c:if test="${not empty device.roomName}">
                        <div class="device-room">📍 ${device.roomName}</div>
                    </c:if>

                    <!-- Pulse indicator if ON -->
                    <c:if test="${device.status == 'ON'}">
                        <div style="margin-top:10px; font-size:11px; color:var(--accent);
                                    display:flex; align-items:center; gap:5px;">
                            <span class="dot"></span> Running
                        </div>
                    </c:if>

                    <div class="device-actions">
                        <label class="toggle-switch" style="margin-right:4px;">
                            <input type="checkbox"
                                   ${device.status == 'ON' ? 'checked' : ''}
                                   onchange="toggleDevice(${device.id}, '${device.status}')">
                            <span class="toggle-slider"></span>
                        </label>
                        <span style="font-size:12px; color:var(--text-muted); align-self:center;">
                            ${device.status == 'ON' ? 'Turn Off' : 'Turn On'}
                        </span>
                    </div>
                </div>
            </c:forEach>
        </div>

        <!-- Auto-refresh note -->
        <div style="margin-top:20px; font-size:12px; color:var(--text-light); text-align:center;">
            📡 Status last refreshed at: <strong id="refreshTime"></strong>
            &nbsp;·&nbsp;
            <a href="#" onclick="location.reload()" style="color:var(--primary);">Refresh now</a>
        </div>
        <script>
            document.getElementById('refreshTime').textContent = new Date().toLocaleTimeString();
        </script>
    </c:otherwise>
</c:choose>

<%@ include file="footer.jsp" %>
