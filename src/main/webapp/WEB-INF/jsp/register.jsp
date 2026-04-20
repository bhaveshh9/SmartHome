<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Account | SmartHome IoT</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        body {
            display: flex;
            align-items: center;
            justify-content: center;
            min-height: 100vh;
            background: linear-gradient(135deg, #EFF6FF 0%, #F0FDF4 100%);
            padding: 24px 0;
        }

        .auth-wrapper {
            display: flex;
            width: 920px;
            max-width: 96vw;
            background: var(--surface);
            border-radius: 20px;
            box-shadow: 0 8px 40px rgba(0,0,0,.10);
            overflow: hidden;
        }

        /* Left panel */
        .auth-panel {
            flex: 1;
            background: linear-gradient(160deg, #10B981 0%, #3B82F6 100%);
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
            font-size: 24px; font-weight: 700;
            margin-bottom: 10px; text-align: center;
        }

        .auth-panel p {
            font-size: 14px; opacity: .85;
            text-align: center; line-height: 1.6;
            max-width: 230px;
        }

        .steps { margin-top: 32px; width: 100%; }

        .step {
            display: flex; align-items: flex-start; gap: 12px;
            padding: 10px 0;
            border-bottom: 1px solid rgba(255,255,255,.15);
            font-size: 13px;
        }

        .step:last-child { border-bottom: none; }

        .step-num {
            width: 22px; height: 22px;
            border-radius: 50%;
            background: rgba(255,255,255,.25);
            display: grid; place-items: center;
            font-size: 11px; font-weight: 700;
            flex-shrink: 0; margin-top: 1px;
        }

        .step-text { opacity: .9; line-height: 1.5; }

        /* Right form */
        .auth-form-panel {
            width: 420px;
            padding: 44px 40px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .auth-logo {
            display: flex; align-items: center; gap: 10px;
            margin-bottom: 28px;
        }

        .auth-logo-icon {
            width: 38px; height: 38px;
            background: var(--accent);
            border-radius: 10px;
            display: grid; place-items: center;
            font-size: 20px;
        }

        .auth-logo-text {
            font-family: 'Space Grotesk', sans-serif;
            font-weight: 700; font-size: 17px;
        }

        .auth-heading {
            font-family: 'Space Grotesk', sans-serif;
            font-size: 22px; font-weight: 700;
            margin-bottom: 4px;
        }

        .auth-sub {
            font-size: 14px; color: var(--text-muted);
            margin-bottom: 24px;
        }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 12px;
        }

        .auth-footer {
            margin-top: 20px; text-align: center;
            font-size: 13px; color: var(--text-muted);
        }

        .auth-footer a {
            color: var(--primary); font-weight: 500;
            text-decoration: none;
        }

        .auth-footer a:hover { text-decoration: underline; }

        /* Password strength bar */
        .strength-bar-wrap {
            height: 4px;
            background: var(--border);
            border-radius: 4px;
            margin-top: 6px;
            overflow: hidden;
        }

        .strength-bar {
            height: 100%;
            border-radius: 4px;
            width: 0%;
            transition: width .3s, background .3s;
        }

        .strength-label {
            font-size: 11px;
            color: var(--text-muted);
            margin-top: 3px;
            min-height: 14px;
        }

        @media (max-width: 720px) {
            .auth-panel     { display: none; }
            .auth-form-panel{ width: 100%; padding: 36px 24px; }
            .form-row       { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>

<div class="auth-wrapper">

    <!-- Left Panel -->
    <div class="auth-panel">
        <div class="auth-panel-icon">✨</div>
        <h2>Create Your Account</h2>
        <p>Join SmartHome and start controlling your devices in minutes.</p>

        <div class="steps">
            <div class="step">
                <div class="step-num">1</div>
                <div class="step-text">Fill in your details and create an account</div>
            </div>
            <div class="step">
                <div class="step-num">2</div>
                <div class="step-text">Log in and access your dashboard</div>
            </div>
            <div class="step">
                <div class="step-num">3</div>
                <div class="step-text">Add your smart devices and rooms</div>
            </div>
            <div class="step">
                <div class="step-num">4</div>
                <div class="step-text">Control everything from one place</div>
            </div>
        </div>
    </div>

    <!-- Right Form Panel -->
    <div class="auth-form-panel">

        <div class="auth-logo">
            <div class="auth-logo-icon">🏠</div>
            <span class="auth-logo-text">SmartHome</span>
        </div>

        <div class="auth-heading">Create an account</div>
        <div class="auth-sub">It's free and takes less than a minute.</div>

        <!-- Error Alert -->
        <c:if test="${not empty error}">
            <div class="alert alert-danger">⚠️ ${error}</div>
        </c:if>

        <!-- Register Form -->
        <form action="${pageContext.request.contextPath}/register" method="post"
              novalidate onsubmit="return validateForm()">

            <!-- Full Name + Username in a row -->
            <div class="form-row">
                <div class="form-group">
                    <label class="form-label" for="fullName">Full Name</label>
                    <input type="text"
                           id="fullName"
                           name="fullName"
                           class="form-control"
                           placeholder="John Doe"
                           value="${not empty fullName ? fullName : ''}"
                           required>
                </div>

                <div class="form-group">
                    <label class="form-label" for="username">Username</label>
                    <input type="text"
                           id="username"
                           name="username"
                           class="form-control"
                           placeholder="johndoe"
                           value="${not empty username ? username : ''}"
                           required
                           autocomplete="username">
                </div>
            </div>

            <!-- Email -->
            <div class="form-group">
                <label class="form-label" for="email">Email Address</label>
                <input type="email"
                       id="email"
                       name="email"
                       class="form-control"
                       placeholder="john@example.com"
                       value="${not empty email ? email : ''}"
                       required
                       autocomplete="email">
            </div>

            <!-- Password -->
            <div class="form-group">
                <label class="form-label" for="password">
                    Password
                    <span id="togglePwd"
                          onclick="togglePassword('password','togglePwd')"
                          style="float:right; cursor:pointer; font-size:12px;
                                 color:var(--primary); font-weight:400;">Show</span>
                </label>
                <input type="password"
                       id="password"
                       name="password"
                       class="form-control"
                       placeholder="Min. 6 characters"
                       required
                       oninput="checkStrength(this.value)"
                       autocomplete="new-password">
                <div class="strength-bar-wrap">
                    <div class="strength-bar" id="strengthBar"></div>
                </div>
                <div class="strength-label" id="strengthLabel"></div>
            </div>

            <!-- Confirm Password -->
            <div class="form-group">
                <label class="form-label" for="confirmPassword">
                    Confirm Password
                    <span id="toggleCpwd"
                          onclick="togglePassword('confirmPassword','toggleCpwd')"
                          style="float:right; cursor:pointer; font-size:12px;
                                 color:var(--primary); font-weight:400;">Show</span>
                </label>
                <input type="password"
                       id="confirmPassword"
                       name="confirmPassword"
                       class="form-control"
                       placeholder="Repeat your password"
                       required
                       oninput="checkMatch()"
                       autocomplete="new-password">
                <div class="form-hint" id="matchHint"></div>
            </div>

            <button type="submit" class="btn btn-success" style="width:100%; justify-content:center; padding:11px; margin-top:4px;">
                Create Account →
            </button>
        </form>

        <div class="auth-footer" style="margin-top:18px;">
            Already have an account?
            <a href="${pageContext.request.contextPath}/login">Sign in here</a>
        </div>
    </div>
</div>

<script>
// Show/hide password
function togglePassword(fieldId, toggleId) {
    const field  = document.getElementById(fieldId);
    const toggle = document.getElementById(toggleId);
    if (field.type === 'password') {
        field.type = 'text';
        toggle.textContent = 'Hide';
    } else {
        field.type = 'password';
        toggle.textContent = 'Show';
    }
}

// Password strength meter
function checkStrength(value) {
    const bar   = document.getElementById('strengthBar');
    const label = document.getElementById('strengthLabel');
    let strength = 0;

    if (value.length >= 6)                    strength++;
    if (value.length >= 10)                   strength++;
    if (/[A-Z]/.test(value))                  strength++;
    if (/[0-9]/.test(value))                  strength++;
    if (/[^A-Za-z0-9]/.test(value))           strength++;

    const configs = [
        { w:'0%',   bg:'',                  lbl:'' },
        { w:'20%',  bg:'#EF4444',           lbl:'Weak' },
        { w:'40%',  bg:'#F59E0B',           lbl:'Fair' },
        { w:'60%',  bg:'#F59E0B',           lbl:'Good' },
        { w:'80%',  bg:'#10B981',           lbl:'Strong' },
        { w:'100%', bg:'#059669',           lbl:'Very Strong' },
    ];

    const c = configs[strength] || configs[0];
    bar.style.width      = c.w;
    bar.style.background = c.bg;
    label.textContent    = c.lbl;
    label.style.color    = c.bg;
}

// Password match check
function checkMatch() {
    const pwd   = document.getElementById('password').value;
    const cpwd  = document.getElementById('confirmPassword').value;
    const hint  = document.getElementById('matchHint');
    if (!cpwd) { hint.textContent = ''; return; }
    if (pwd === cpwd) {
        hint.textContent = '✅ Passwords match';
        hint.style.color = 'var(--accent)';
    } else {
        hint.textContent = '❌ Passwords do not match';
        hint.style.color = 'var(--danger)';
    }
}

// Client-side validation before submit
function validateForm() {
    const pwd  = document.getElementById('password').value;
    const cpwd = document.getElementById('confirmPassword').value;
    if (pwd.length < 6) {
        alert('Password must be at least 6 characters.');
        return false;
    }
    if (pwd !== cpwd) {
        alert('Passwords do not match.');
        return false;
    }
    return true;
}

// Auto-dismiss alerts
document.addEventListener('DOMContentLoaded', function () {
    const alert = document.querySelector('.alert');
    if (alert) {
        setTimeout(function () {
            alert.style.transition = 'opacity .4s';
            alert.style.opacity    = '0';
            setTimeout(() => alert.remove(), 400);
        }, 4000);
    }
});
</script>
</body>
</html>
