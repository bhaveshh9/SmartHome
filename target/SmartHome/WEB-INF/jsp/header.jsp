<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${pageTitle} | SmartHome IoT</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .user-info {
            display: flex; align-items: center; gap: 10px;
            padding: 6px 12px 6px 6px;
            border: 1px solid var(--border);
            border-radius: 40px;
            background: var(--surface-2);
        }
        .user-avatar {
            width: 32px; height: 32px; border-radius: 50%;
            background: linear-gradient(135deg, #3B82F6, #10B981);
            display: grid; place-items: center;
            color: white; font-weight: 700; font-size: 13px; flex-shrink: 0;
        }
        .user-name {
            font-size: 13px; font-weight: 500; color: var(--text);
            max-width: 130px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis;
        }
        .logout-btn {
            display: flex; align-items: center; gap: 5px;
            padding: 7px 14px; border-radius: var(--radius-sm);
            background: var(--danger-light); color: var(--danger);
            text-decoration: none; font-size: 13px; font-weight: 500;
            border: 1px solid #FECACA; transition: all .15s;
        }
        .logout-btn:hover { background: var(--danger); color: white; }
        .sidebar-user {
            padding: 14px 16px; border-top: 1px solid var(--border);
            display: flex; align-items: center; gap: 10px;
        }
        .sidebar-user-avatar {
            width: 34px; height: 34px; border-radius: 50%;
            background: linear-gradient(135deg, #3B82F6, #10B981);
            display: grid; place-items: center;
            color: white; font-weight: 700; font-size: 13px; flex-shrink: 0;
        }
        .sidebar-user-info { flex: 1; overflow: hidden; }
        .sidebar-user-name {
            font-size: 13px; font-weight: 600;
            white-space: nowrap; overflow: hidden; text-overflow: ellipsis;
        }
        .sidebar-user-role { font-size: 11px; color: var(--text-muted); }
    </style>
</head>
<body>

<aside class="sidebar">
    <a href="${pageContext.request.contextPath}/dashboard" class="sidebar-brand">
        <div class="brand-icon">🏠</div>
        <div class="brand-text">SmartHome<span>IoT Control Panel</span></div>
    </a>

    <nav class="sidebar-nav">
        <div class="nav-label">Main</div>
        <a href="${pageContext.request.contextPath}/dashboard"
           class="nav-item ${activePage == 'dashboard' ? 'active' : ''}">
            <span class="nav-icon">📊</span> Dashboard
        </a>
        <a href="${pageContext.request.contextPath}/devices"
           class="nav-item ${activePage == 'devices' ? 'active' : ''}">
            <span class="nav-icon">🔌</span> Devices
        </a>
        <a href="${pageContext.request.contextPath}/devices?action=add"
           class="nav-item ${activePage == 'addDevice' ? 'active' : ''}">
            <span class="nav-icon">➕</span> Add Device
        </a>
        <a href="${pageContext.request.contextPath}/status"
           class="nav-item ${activePage == 'status' ? 'active' : ''}">
            <span class="nav-icon">📡</span> Status
        </a>
        <div class="nav-label" style="margin-top:16px;">Account</div>
        <a href="${pageContext.request.contextPath}/logout"
           class="nav-item"
           onclick="return confirm('Are you sure you want to log out?')">
            <span class="nav-icon">🚪</span> Logout
        </a>
    </nav>

    <!-- Sidebar user block -->
    <div class="sidebar-user">
        <div class="sidebar-user-avatar">
            ${not empty sessionScope.fullName ? sessionScope.fullName.substring(0,1).toUpperCase() : 'U'}
        </div>
        <div class="sidebar-user-info">
            <div class="sidebar-user-name">
                ${not empty sessionScope.fullName ? sessionScope.fullName : sessionScope.username}
            </div>
            <div class="sidebar-user-role">Home Admin</div>
        </div>
    </div>

    <div class="sidebar-footer">SmartHome v1.0 &copy; 2025</div>
</aside>

<div class="main">
    <header class="topbar">
        <div>
            <div class="topbar-title">${pageTitle}</div>
            <div class="topbar-sub">${pageSubtitle}</div>
        </div>
        <div class="topbar-right">
            <div class="status-dot"><span class="dot"></span> System Online</div>

            <div class="user-info">
                <div class="user-avatar">
                    ${not empty sessionScope.fullName ? sessionScope.fullName.substring(0,1).toUpperCase() : 'U'}
                </div>
                <span class="user-name">
                    ${not empty sessionScope.fullName ? sessionScope.fullName : sessionScope.username}
                </span>
            </div>

            <a href="${pageContext.request.contextPath}/logout"
               class="logout-btn"
               onclick="return confirm('Log out of SmartHome?')">
                🚪 Logout
            </a>
        </div>
    </header>

    <div class="page-body">
