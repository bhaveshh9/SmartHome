<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login | SmartHome IoT</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        /* ── Auth-specific layout ── */
        body {
            display: flex;
            align-items: center;
            justify-content: center;
            min-height: 100vh;
            background: linear-gradient(135deg, #EFF6FF 0%, #F0FDF4 100%);
        }

        .auth-wrapper {
            display: flex;
            width: 900px;
            max-width: 96vw;
            min-height: 540px;
            background: var(--surface);
            border-radius: 20px;
            box-shadow: 0 8px 40px rgba(0,0,0,.10);
            overflow: hidden;
        }

        /* Left illustration panel */
        .auth-panel {
            flex: 1;
            background: linear-gradient(160deg, #3B82F6 0%, #10B981 100%);
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 48px 40px;
            color: white;
        }

        .auth-panel-icon { font-size: 72px; margin-bottom: 20px; }

        .auth-panel h2 {
            font-family: 'Space Grotesk', sans-serif;
            font-size: 26px; font-weight: 700;
            margin-bottom: 10px; text-align: center;
        }

        .auth-panel p {
            font-size: 14px; opacity: .85; text-align: center;
            line-height: 1.6; max-width: 240px;
        }

        .panel-features { margin-top: 32px; width: 100%; }

        .panel-feature {
            display: flex; align-items: center; gap: 10px;
            padding: 10px 0;
            border-bottom: 1px solid rgba(255,255,255,.15);
            font-size: 13px; opacity: .9;
        }

        .panel-feature:last-child { border-bottom: none; }
        .panel-feature span { font-size: 18px; }

        /* Right form panel */
        .auth-form-panel {
            width: 400px;
            padding: 48px 40px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .auth-logo {
            display: flex; align-items: center; gap: 10px;
            margin-bottom: 32px;
        }

        .auth-logo-icon {
            width: 38px; height: 38px;
            background: var(--primary);
            border-radius: 10px;
            display: grid; place-items: center;
            font-size: 20px;
        }

        .auth-logo-text {
            font-family: 'Space Grotesk', sans-serif;
            font-weight: 700; font-size: 17px;
            color: var(--text);
        }

        .auth-heading {
            font-family: 'Space Grotesk', sans-serif;
            font-size: 24px; font-weight: 700;
            color: var(--text); margin-bottom: 6px;
        }

        .auth-sub {
            font-size: 14px; color: var(--text-muted);
            margin-bottom: 28px;
        }

        .auth-footer {
            margin-top: 24px;
            text-align: center;
            font-size: 13px; color: var(--text-muted);
        }

        .auth-footer a {
            color: var(--primary); font-weight: 500;
            text-decoration: none;
        }

        .auth-footer a:hover { text-decoration: underline; }

        .divider {
            display: flex; align-items: center; gap: 12px;
            margin: 20px 0; color: var(--text-light); font-size: 12px;
        }

        .divider::before, .divider::after {
            content: ''; flex: 1;
            height: 1px; background: var(--border);
        }

        @media (max-width: 700px) {
            .auth-panel { display: none; }
            .auth-form-panel { width: 100%; padding: 36px 28px; }
        }
    </style>
</head>
<body>

<div class="auth-wrapper">

    <!-- Left Panel -->
    <div class="auth-panel">
        <div class="auth-panel-icon">🏠</div>
        <h2>SmartHome IoT</h2>
        <p>Control your entire home from a single dashboard. Simple, fast, and reliable.</p>

        <div class="panel-features">
            <div class="panel-feature"><span>💡</span> Control Lights &amp; Fans</div>
            <div class="panel-feature"><span>📊</span> Live Device Dashboard</div>
            <div class="panel-feature"><span>📡</span> Real-time Status Monitor</div>
            <div class="panel-feature"><span>🔒</span> Secure &amp; Private</div>
        </div>
    </div>

    <!-- Right Form Panel -->
    <div class="auth-form-panel">

        <!-- Logo -->
        <div class="auth-logo">
            <div class="auth-logo-icon">🏠</div>
            <span class="auth-logo-text">SmartHome</span>
        </div>

        <div class="auth-heading">Welcome back</div>
        <div class="auth-sub">Sign in to your account to continue.</div>

        <!-- Success alert after registration -->
        <c:if test="${param.registered == 'true'}">
            <div class="alert alert-success">✅ Account created! You can now log in.</div>
        </c:if>

        <!-- Logout alert -->
        <c:if test="${param.logout == 'true'}">
            <div class="alert alert-success">👋 You have been logged out.</div>
        </c:if>

        <!-- Error alert -->
        <c:if test="${not empty error}">
            <div class="alert alert-danger">⚠️ ${error}</div>
        </c:if>

        <!-- Login Form -->
        <form action="${pageContext.request.contextPath}/login" method="post" novalidate>

            <div class="form-group">
                <label class="form-label" for="username">Username</label>
                <input type="text"
                       id="username"
                       name="username"
                       class="form-control"
                       placeholder="Enter your username"
                       value="${not empty enteredUsername ? enteredUsername : ''}"
                       required
                       autocomplete="username">
            </div>

            <div class="form-group">
                <label class="form-label" for="password">
                    Password
                    <span id="togglePwd"
                          onclick="togglePassword()"
                          style="float:right; cursor:pointer; font-size:12px;
                                 color:var(--primary); font-weight:400;">
                        Show
                    </span>
                </label>
                <input type="password"
                       id="password"
                       name="password"
                       class="form-control"
                       placeholder="Enter your password"
                       required
                       autocomplete="current-password">
            </div>

            <button type="submit" class="btn btn-primary" style="width:100%; justify-content:center; padding:11px;">
                Sign In →
            </button>

        </form>

        <div class="divider">or</div>

        <div class="auth-footer">
            Don't have an account?
            <a href="${pageContext.request.contextPath}/register">Create one free</a>
        </div>

        <div class="auth-footer" style="margin-top:10px; opacity:.6;">
            Default: admin / admin123
        </div>
    </div>
</div>

<script>
function togglePassword() {
    const pwd    = document.getElementById('password');
    const toggle = document.getElementById('togglePwd');
    if (pwd.type === 'password') {
        pwd.type      = 'text';
        toggle.textContent = 'Hide';
    } else {
        pwd.type      = 'password';
        toggle.textContent = 'Show';
    }
}

// Auto-dismiss alerts
document.addEventListener('DOMContentLoaded', function () {
    const alerts = document.querySelectorAll('.alert');
    alerts.forEach(function(alert) {
        setTimeout(function () {
            alert.style.transition = 'opacity .4s';
            alert.style.opacity    = '0';
            setTimeout(() => alert.remove(), 400);
        }, 4000);
    });
});
</script>
</body>
</html>
