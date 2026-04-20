<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    request.setAttribute("pageTitle",    "Devices");
    request.setAttribute("pageSubtitle", "Manage all your smart devices");
    request.setAttribute("activePage",   "devices");
%>
<%@ include file="header.jsp" %>

<!-- ── Alert Messages ──────────────────────────────────────── -->
<c:if test="${param.msg == 'added'}">
    <div class="alert alert-success">✅ Device added successfully!</div>
</c:if>
<c:if test="${param.msg == 'deleted'}">
    <div class="alert alert-danger">🗑️ Device deleted successfully.</div>
</c:if>
<c:if test="${param.msg == 'toggled'}">
    <div class="alert alert-success">🔄 Device status updated.</div>
</c:if>

<!-- ── Section Header ──────────────────────────────────────── -->
<div class="section-header" style="margin-bottom:20px;">
    <span class="section-title">All Devices (${devices.size()} total)</span>
    <a href="${pageContext.request.contextPath}/devices?action=add" class="btn btn-primary btn-sm">+ Add Device</a>
</div>

<!-- ── Devices Table ────────────────────────────────────────── -->
<c:choose>
    <c:when test="${empty devices}">
        <div class="card">
            <div class="empty-state">
                <div class="icon">🔌</div>
                <h3>No devices found</h3>
                <p>Add your first smart home device to get started.</p>
                <br>
                <a href="${pageContext.request.contextPath}/devices?action=add" class="btn btn-primary">+ Add Device</a>
            </div>
        </div>
    </c:when>
    <c:otherwise>
        <div class="card">
            <table>
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Device Name</th>
                        <th>Type</th>
                        <th>Room</th>
                        <th>Status</th>
                        <th>Toggle</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="device" items="${devices}" varStatus="loop">
                        <tr>
                            <td style="color:var(--text-muted); font-size:12px;">${loop.count}</td>
                            <td>
                                <div style="display:flex; align-items:center; gap:10px;">
                                    <span style="font-size:20px;">
                                        <c:choose>
                                            <c:when test="${device.deviceType == 'Light'}">💡</c:when>
                                            <c:when test="${device.deviceType == 'Fan'}">🌀</c:when>
                                            <c:when test="${device.deviceType == 'AC'}">❄️</c:when>
                                            <c:when test="${device.deviceType == 'TV'}">📺</c:when>
                                            <c:when test="${device.deviceType == 'Lock'}">🔒</c:when>
                                            <c:otherwise>🔌</c:otherwise>
                                        </c:choose>
                                    </span>
                                    <span style="font-weight:500;">${device.deviceName}</span>
                                </div>
                            </td>
                            <td>
                                <span style="font-size:12px; color:var(--text-muted);">${device.deviceType}</span>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${not empty device.roomName}">${device.roomName}</c:when>
                                    <c:otherwise><span style="color:var(--text-light);">—</span></c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <span class="badge ${device.status == 'ON' ? 'badge-on' : 'badge-off'}">
                                    ${device.status == 'ON' ? '● ON' : '○ OFF'}
                                </span>
                            </td>
                            <td>
                                <label class="toggle-switch">
                                    <input type="checkbox"
                                           ${device.status == 'ON' ? 'checked' : ''}
                                           onchange="toggleDevice(${device.id}, '${device.status}')">
                                    <span class="toggle-slider"></span>
                                </label>
                            </td>
                            <td>
                                <button class="btn btn-danger btn-sm"
                                        onclick="confirmDelete(${device.id})">
                                    🗑️ Delete
                                </button>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </c:otherwise>
</c:choose>

<%@ include file="footer.jsp" %>
