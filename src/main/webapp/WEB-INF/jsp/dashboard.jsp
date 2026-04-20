<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    request.setAttribute("pageTitle",    "Dashboard");
    request.setAttribute("pageSubtitle", "Overview of your smart home");
    request.setAttribute("activePage",   "dashboard");
%>
<%@ include file="header.jsp" %>

<!-- ── Stats Row ──────────────────────────────────────────── -->
<div class="stats-grid">

    <div class="stat-card">
        <div class="stat-icon blue">🔌</div>
        <div class="stat-val">${totalDevices}</div>
        <div class="stat-label">Total Devices</div>
    </div>

    <div class="stat-card">
        <div class="stat-icon green">✅</div>
        <div class="stat-val">${activeDevices}</div>
        <div class="stat-label">Active Devices</div>
    </div>

    <div class="stat-card">
        <div class="stat-icon amber">🏠</div>
        <div class="stat-val">${totalRooms}</div>
        <div class="stat-label">Rooms</div>
    </div>

    <div class="stat-card">
        <div class="stat-icon red">⚡</div>
        <div class="stat-val">${totalDevices - activeDevices}</div>
        <div class="stat-label">Inactive Devices</div>
    </div>

</div>

<!-- ── Quick Device Controls ────────────────────────────────── -->
<div class="section-header">
    <span class="section-title">Quick Controls</span>
    <a href="${pageContext.request.contextPath}/devices" class="btn btn-outline btn-sm">View All →</a>
</div>

<c:choose>
    <c:when test="${empty devices}">
        <div class="empty-state">
            <div class="icon">🔌</div>
            <h3>No devices yet</h3>
            <p>Add your first device to get started.</p>
            <br>
            <a href="${pageContext.request.contextPath}/devices?action=add" class="btn btn-primary">+ Add Device</a>
        </div>
    </c:when>
    <c:otherwise>
        <div class="device-grid">
            <c:forEach var="device" items="${devices}" end="7">
                <div class="device-card ${device.status == 'ON' ? 'on' : ''}">
                    <div class="device-top">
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

                        <!-- Toggle Switch -->
                        <label class="toggle-switch" title="Toggle ${device.deviceName}">
                            <input type="checkbox"
                                   ${device.status == 'ON' ? 'checked' : ''}
                                   onchange="toggleDevice(${device.id}, '${device.status}')">
                            <span class="toggle-slider"></span>
                        </label>
                    </div>

                    <div class="device-name">${device.deviceName}</div>
                    <div class="device-type">${device.deviceType}</div>
                    <c:if test="${not empty device.roomName}">
                        <div class="device-room">📍 ${device.roomName}</div>
                    </c:if>
                    <span class="device-status">${device.status}</span>
                </div>
            </c:forEach>
        </div>
    </c:otherwise>
</c:choose>

<!-- ── Quick Actions ────────────────────────────────────────── -->
<div style="margin-top: 32px;">
    <div class="section-header">
        <span class="section-title">Quick Actions</span>
    </div>
    <div style="display:flex; gap:12px; flex-wrap:wrap;">
        <a href="${pageContext.request.contextPath}/devices?action=add" class="btn btn-primary">➕ Add New Device</a>
        <a href="${pageContext.request.contextPath}/devices"            class="btn btn-outline">🔌 Manage Devices</a>
        <a href="${pageContext.request.contextPath}/status"             class="btn btn-outline">📡 View Status</a>
    </div>
</div>

<%@ include file="footer.jsp" %>
