<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String msg = request.getParameter("msg");
    String error = request.getParameter("error");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Candidate Registration &bull; ElevateWorkforce Nepal</title>
    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <!-- Immediate Zero-Flash Theme Hydration -->
    <script>
        (function() {
            var saved = localStorage.getItem('elevate_theme') || localStorage.getItem('theme') || (window.matchMedia && window.matchMedia('(prefers-color-scheme: dark)').matches ? 'dark' : 'light');
            document.documentElement.setAttribute('data-theme', saved);
            if (saved === 'dark') {
                document.documentElement.classList.add('dark-mode');
            }
        })();
    </script>
    <script src="theme.js" defer></script>

    <style>
        :root {
            --primary: #4f46e5;
            --primary-hover: #4338ca;
            --primary-accent: #7c3aed;
            --text-heading: #0f172a;
            --text-body: #334155;
            --text-muted: #64748b;
            --border-color: #e2e8f0;
            --bg-page: #f8fafc;
            --card-shadow: 0 20px 45px -12px rgba(79, 70, 229, 0.12), 0 0 2px rgba(0, 0, 0, 0.05);
        }

        [data-theme="dark"],
        html.dark-mode,
        body.dark-mode {
            --primary: #6366f1;
            --primary-hover: #4f46e5;
            --text-heading: #f8fafc;
            --text-body: #cbd5e1;
            --text-muted: #94a3b8;
            --border-color: #1f2937;
            --bg-page: #090d16;
            --card-shadow: 0 20px 45px -12px rgba(0, 0, 0, 0.6);
        }

        /* Top Corner Theme Toggle Button */
        .btn-theme-toggle {
            display: inline-flex;
            align-items: center;
            gap: 7px;
            font-size: 0.82rem;
            color: var(--text-muted);
            background: #ffffff;
            border: 1px solid var(--border-color);
            padding: 7px 14px;
            border-radius: 9999px;
            font-weight: 600;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.06);
            cursor: pointer;
            transition: all 0.25s ease;
            user-select: none;
            outline: none;
        }

        .btn-theme-toggle:hover {
            transform: translateY(-1px);
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            color: var(--text-heading);
        }

        .theme-icon-light {
            display: none;
            color: #f59e0b;
            font-size: 0.95rem;
            transition: transform 0.3s ease;
        }

        .theme-icon-dark {
            display: inline-block;
            color: #6366f1;
            font-size: 0.95rem;
            transition: transform 0.3s ease;
        }

        [data-theme="dark"] .theme-icon-light,
        html.dark-mode .theme-icon-light {
            display: inline-block;
        }

        [data-theme="dark"] .theme-icon-dark,
        html.dark-mode .theme-icon-dark {
            display: none;
        }

        [data-theme="dark"] .btn-theme-toggle,
        html.dark-mode .btn-theme-toggle {
            background: #1e293b;
            border-color: #334155;
            color: #f1f5f9;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.35);
        }

        [data-theme="dark"] .btn-theme-toggle:hover,
        html.dark-mode .btn-theme-toggle:hover {
            background: #273549;
            border-color: #475569;
            color: #ffffff;
        }

        [data-theme="dark"] body,
        html.dark-mode body {
            background: radial-gradient(circle at 18% 25%, rgba(30, 27, 75, 0.4) 0%, rgba(15, 23, 42, 0.8) 50%, #090d16 100%) !important;
            color: var(--text-body) !important;
        }

        [data-theme="dark"] .register-card,
        [data-theme="dark"] .login-card,
        html.dark-mode .register-card,
        html.dark-mode .login-card {
            background: #111827 !important;
            border-color: #1f2937 !important;
        }

        [data-theme="dark"] .card-tabs,
        html.dark-mode .card-tabs {
            background: #0f172a !important;
            border-bottom-color: #1f2937 !important;
        }

        [data-theme="dark"] .tab-btn.active,
        html.dark-mode .tab-btn.active {
            background: #111827 !important;
            color: #818cf8 !important;
        }

        [data-theme="dark"] .floating-card-company,
        [data-theme="dark"] .floating-card-features,
        [data-theme="dark"] .floating-badge-jobseeker,
        html.dark-mode .floating-card-company,
        html.dark-mode .floating-card-features,
        html.dark-mode .floating-badge-jobseeker {
            background: rgba(17, 24, 39, 0.95) !important;
            border-color: #1f2937 !important;
            color: #cbd5e1 !important;
        }

        [data-theme="dark"] .form-input,
        html.dark-mode .form-input {
            background-color: #1e293b !important;
            border-color: #334155 !important;
            color: #f8fafc !important;
        }

        [data-theme="dark"] .form-label,
        html.dark-mode .form-label {
            color: #cbd5e1 !important;
        }

        [data-theme="dark"] .btn-social,
        html.dark-mode .btn-social {
            background: #1e293b !important;
            border-color: #334155 !important;
            color: #f8fafc !important;
        }

        [data-theme="dark"] .portal-switch-note,
        html.dark-mode .portal-switch-note {
            border-top-color: #1f2937 !important;
        }

        [data-theme="dark"] .social-modal-box,
        html.dark-mode .social-modal-box {
            background: #111827 !important;
            border-color: #1f2937 !important;
            color: #cbd5e1 !important;
        }

        [data-theme="dark"] .hero-subtitle,
        html.dark-mode .hero-subtitle {
            color: #94a3b8 !important;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Plus Jakarta Sans', -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
        }

        body {
            min-height: 100vh;
            background: radial-gradient(circle at 18% 25%, rgba(238, 242, 255, 0.9) 0%, rgba(245, 243, 255, 0.65) 50%, #f8fafc 100%);
            color: var(--text-body);
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 32px 24px;
            position: relative;
            overflow-x: hidden;
        }

        /* Abstract decorative background ambient curves */
        .bg-curves {
            position: absolute;
            bottom: 0;
            right: 0;
            width: 520px;
            height: 520px;
            pointer-events: none;
            opacity: 0.4;
            background: radial-gradient(ellipse at bottom right, rgba(124, 58, 237, 0.22), transparent 70%);
            z-index: 0;
        }

        .decorative-waves {
            position: absolute;
            bottom: 0;
            right: 0;
            width: 480px;
            height: 380px;
            pointer-events: none;
            opacity: 0.35;
            z-index: 0;
        }

        .register-wrapper {
            width: 100%;
            max-width: 1240px;
            display: grid;
            grid-template-columns: 1.18fr 1.02fr;
            align-items: center;
            gap: 50px;
            position: relative;
            z-index: 10;
        }

        /* ==========================================================================
           Left Hero Visual Area
           ========================================================================== */
        .hero-section {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            text-align: center;
            position: relative;
            padding: 30px 20px 20px;
        }

        .avatar-orbital-stage {
            position: relative;
            width: 380px;
            height: 380px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 24px;
        }

        /* Orbit dashed rings */
        .orbit-ring {
            position: absolute;
            border-radius: 50%;
            pointer-events: none;
        }

        .orbit-inner {
            width: 310px;
            height: 310px;
            border: 1.5px dashed #a5b4fc;
            opacity: 0.85;
            animation: rotateClockwise 60s linear infinite;
        }

        .orbit-outer {
            width: 370px;
            height: 370px;
            border: 1.5px dashed #c7d2fe;
            opacity: 0.6;
            animation: rotateCounterClockwise 80s linear infinite;
        }

        @keyframes rotateClockwise {
            from { transform: rotate(0deg); }
            to { transform: rotate(360deg); }
        }

        @keyframes rotateCounterClockwise {
            from { transform: rotate(0deg); }
            to { transform: rotate(-360deg); }
        }

        /* Satellite Dots */
        .satellite-dot {
            position: absolute;
            width: 12px;
            height: 12px;
            background: #6366f1;
            border: 2px solid #ffffff;
            border-radius: 50%;
            box-shadow: 0 0 10px rgba(99, 102, 241, 0.6);
        }

        .dot-1 { top: 38px; right: 80px; background: #7c3aed; box-shadow: 0 0 10px rgba(124, 58, 237, 0.6); }
        .dot-2 { bottom: 65px; left: 180px; }
        .dot-3 { top: 180px; right: -4px; width: 10px; height: 10px; }
        .dot-4 { bottom: 170px; left: 24px; width: 8px; height: 8px; }

        /* Central Avatar Circle */
        .avatar-circle {
            width: 250px;
            height: 250px;
            border-radius: 50%;
            background: #1e1b4b;
            overflow: hidden;
            box-shadow: 0 16px 36px rgba(79, 70, 229, 0.22);
            position: relative;
            z-index: 2;
        }

        .avatar-circle img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            object-position: center top;
            display: block;
        }

        /* Floating Badge: Get Hired Fast (Top Left) */
        .floating-badge-recruit {
            position: absolute;
            top: 14px;
            left: 10px;
            background: linear-gradient(135deg, #4f46e5 0%, #7c3aed 100%);
            color: #ffffff;
            font-size: 11.5px;
            font-weight: 700;
            padding: 7px 16px;
            border-radius: 20px;
            box-shadow: 0 6px 16px rgba(79, 70, 229, 0.35);
            z-index: 5;
            letter-spacing: 0.3px;
            animation: subtleFloat 4s ease-in-out infinite;
        }

        /* Floating Card: Features (Middle Left) */
        .floating-card-features {
            position: absolute;
            top: 75px;
            left: -55px;
            background: rgba(255, 255, 255, 0.96);
            backdrop-filter: blur(12px);
            -webkit-backdrop-filter: blur(12px);
            border: 1px solid rgba(226, 232, 240, 0.9);
            border-radius: 14px;
            padding: 14px 16px;
            box-shadow: 0 10px 25px -5px rgba(0, 0, 0, 0.08);
            width: 215px;
            text-align: left;
            z-index: 5;
            animation: subtleFloat 5s ease-in-out infinite 0.5s;
        }

        .feature-item {
            display: flex;
            align-items: flex-start;
            gap: 10px;
        }

        .feature-item:not(:last-child) {
            margin-bottom: 12px;
            padding-bottom: 10px;
            border-bottom: 1px solid #f1f5f9;
        }

        .feature-icon {
            color: #4f46e5;
            font-size: 16px;
            margin-top: 1px;
            flex-shrink: 0;
        }

        .feature-text strong {
            display: block;
            font-size: 12px;
            color: var(--text-heading);
            font-weight: 700;
            margin-bottom: 2px;
        }

        .feature-text span {
            display: block;
            font-size: 10.5px;
            color: var(--text-muted);
            line-height: 1.35;
        }

        /* Floating Card: Top Employers (Top Right) */
        .floating-card-company {
            position: absolute;
            top: 5px;
            right: -30px;
            background: rgba(255, 255, 255, 0.96);
            backdrop-filter: blur(12px);
            -webkit-backdrop-filter: blur(12px);
            border: 1px solid rgba(226, 232, 240, 0.9);
            border-radius: 14px;
            padding: 12px 16px;
            box-shadow: 0 10px 25px -5px rgba(0, 0, 0, 0.08);
            display: flex;
            align-items: center;
            gap: 12px;
            text-align: left;
            z-index: 5;
            animation: subtleFloat 4.5s ease-in-out infinite 1s;
        }

        .company-logo-badge {
            width: 38px;
            height: 38px;
            background: linear-gradient(135deg, #1e1b4b 0%, #312e81 100%);
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #ffffff;
            font-size: 18px;
            flex-shrink: 0;
        }

        .company-meta strong {
            display: block;
            font-size: 12px;
            font-weight: 700;
            color: var(--text-heading);
            margin-bottom: 2px;
        }

        .company-meta ul {
            list-style: none;
            padding: 0;
            margin: 0;
        }

        .company-meta li {
            font-size: 10.5px;
            color: #4f46e5;
            font-weight: 600;
            line-height: 1.3;
        }

        /* Floating Pill: 50K+ Registered Jobseekers (Middle Right) */
        .floating-badge-jobseeker {
            position: absolute;
            right: -35px;
            top: 170px;
            background: linear-gradient(135deg, #4f46e5 0%, #7c3aed 100%);
            color: #ffffff;
            padding: 14px 18px;
            border-radius: 14px;
            box-shadow: 0 10px 22px -3px rgba(79, 70, 229, 0.4);
            text-align: left;
            z-index: 5;
            animation: subtleFloat 5.5s ease-in-out infinite 1.5s;
        }

        .floating-badge-jobseeker strong {
            display: block;
            font-size: 24px;
            font-weight: 800;
            line-height: 1;
            letter-spacing: -0.5px;
            margin-bottom: 4px;
        }

        .floating-badge-jobseeker span {
            display: block;
            font-size: 10.5px;
            font-weight: 600;
            opacity: 0.95;
            white-space: nowrap;
        }

        @keyframes subtleFloat {
            0%, 100% { transform: translateY(0px); }
            50% { transform: translateY(-7px); }
        }

        /* Hero Typography */
        .hero-title {
            font-size: 42px;
            font-weight: 800;
            color: #0f172a;
            letter-spacing: -1.2px;
            margin-bottom: 10px;
            line-height: 1.2;
        }

        .hero-title .highlight-career {
            background: linear-gradient(135deg, #4f46e5 0%, #9333ea 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .hero-subtitle {
            font-size: 16.5px;
            color: #475569;
            font-weight: 500;
            letter-spacing: -0.2px;
            max-width: 480px;
        }

        .sparkle-icon {
            display: inline-block;
            margin-left: 2px;
            font-size: 16px;
        }

        /* ==========================================================================
           Right Register Card
           ========================================================================== */
        .register-card-container {
            display: flex;
            justify-content: center;
        }

        .register-card {
            width: 100%;
            max-width: 470px;
            background: #ffffff;
            border-radius: 20px;
            box-shadow: var(--card-shadow);
            border: 1px solid rgba(226, 232, 240, 0.85);
            overflow: hidden;
            position: relative;
        }

        /* Tabs Header */
        .card-tabs {
            display: flex;
            border-bottom: 1px solid #e2e8f0;
            background: #f8fafc;
        }

        .tab-btn {
            flex: 1;
            padding: 16px 14px;
            text-align: center;
            font-size: 14.5px;
            font-weight: 700;
            color: #64748b;
            background: transparent;
            border: none;
            cursor: pointer;
            position: relative;
            transition: all 0.2s ease;
            text-decoration: none;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
        }

        .tab-btn.active {
            color: #4f46e5;
            background: #ffffff;
        }

        .tab-btn.active::after {
            content: "";
            position: absolute;
            bottom: -1px;
            left: 0;
            right: 0;
            height: 3px;
            background: #4f46e5;
            border-radius: 3px 3px 0 0;
        }

        .tab-btn:hover:not(.active) {
            color: #0f172a;
            background: #f1f5f9;
        }

        .card-body {
            padding: 30px 32px 34px;
        }

        .login-prompt {
            font-size: 13.5px;
            color: #475569;
            margin-bottom: 22px;
            font-weight: 500;
        }

        .alert-box {
            padding: 12px 14px;
            border-radius: 10px;
            font-size: 13px;
            font-weight: 500;
            margin-bottom: 18px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .alert-box.success {
            background: #f0fdf4;
            border: 1px solid #bbf7d0;
            color: #166534;
        }

        .alert-box.danger {
            background: #fef2f2;
            border: 1px solid #fecaca;
            color: #991b1b;
        }

        .form-group {
            margin-bottom: 16px;
            text-align: left;
        }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 12px;
        }

        .form-label {
            display: block;
            font-size: 12.5px;
            font-weight: 700;
            color: #334155;
            margin-bottom: 6px;
            text-transform: uppercase;
            letter-spacing: 0.3px;
        }

        .input-field-wrap {
            position: relative;
            display: flex;
            align-items: center;
        }

        .input-icon {
            position: absolute;
            left: 14px;
            color: #94a3b8;
            font-size: 15px;
            pointer-events: none;
            transition: color 0.2s ease;
        }

        .form-input {
            width: 100%;
            height: 46px;
            padding: 0 14px 0 40px;
            background: #ffffff;
            border: 1.5px solid #cbd5e1;
            border-radius: 10px;
            font-size: 13.5px;
            color: #0f172a;
            outline: none;
            transition: all 0.2s ease;
        }

        .form-input::placeholder {
            color: #94a3b8;
            font-weight: 400;
        }

        .form-input:focus {
            border-color: #4f46e5;
            box-shadow: 0 0 0 3.5px rgba(79, 70, 229, 0.12);
        }

        .form-input:focus + .input-icon,
        .input-field-wrap:focus-within .input-icon {
            color: #4f46e5;
        }

        .toggle-pw-btn {
            position: absolute;
            right: 14px;
            background: none;
            border: none;
            color: #94a3b8;
            cursor: pointer;
            font-size: 16px;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: color 0.2s;
        }

        .toggle-pw-btn:hover {
            color: #334155;
        }

        .btn-register-submit {
            width: 100%;
            height: 48px;
            background: linear-gradient(135deg, #4f46e5 0%, #7c3aed 100%);
            border: none;
            border-radius: 10px;
            color: #ffffff;
            font-size: 14.5px;
            font-weight: 700;
            cursor: pointer;
            box-shadow: 0 8px 18px -4px rgba(79, 70, 229, 0.35);
            transition: all 0.2s ease;
            margin-top: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }

        .btn-register-submit:hover {
            transform: translateY(-1px);
            box-shadow: 0 12px 24px -4px rgba(79, 70, 229, 0.45);
            background: linear-gradient(135deg, #4338ca 0%, #6d28d9 100%);
        }

        .btn-register-submit:active {
            transform: translateY(0);
        }

        /* Social Single Sign-On Area */
        .social-login-separator {
            display: flex;
            align-items: center;
            text-align: center;
            margin: 22px 0 16px;
            color: #94a3b8;
            font-size: 12.5px;
        }

        .social-login-separator::before,
        .social-login-separator::after {
            content: '';
            flex: 1;
            border-bottom: 1px solid #e2e8f0;
        }

        .social-login-separator span {
            padding: 0 12px;
            color: #64748b;
            font-weight: 500;
        }

        .social-btn-group {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 10px;
        }

        .btn-social {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 7px;
            height: 42px;
            padding: 0 8px;
            border-radius: 10px;
            border: 1.5px solid #e2e8f0;
            background: #ffffff;
            font-size: 13px;
            font-weight: 600;
            color: #334155;
            cursor: pointer;
            transition: all 0.2s ease;
            text-decoration: none;
            box-shadow: 0 1px 3px rgba(0, 0, 0, 0.03);
            width: 100%;
        }

        .btn-social:hover {
            background: #f8fafc;
            border-color: #cbd5e1;
            transform: translateY(-1px);
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.07);
            color: #0f172a;
        }

        .btn-social:active {
            transform: translateY(0);
        }

        /* Card Footer */
        .card-footer-text {
            margin-top: 22px;
            text-align: center;
            font-size: 13.5px;
            color: #475569;
        }

        .card-footer-text a {
            color: #4f46e5;
            font-weight: 700;
            text-decoration: none;
            margin-left: 4px;
        }

        .card-footer-text a:hover {
            text-decoration: underline;
        }

        .portal-switch-note {
            margin-top: 16px;
            padding-top: 14px;
            border-top: 1px solid #f1f5f9;
            text-align: center;
            font-size: 12.5px;
            color: #94a3b8;
        }

        .portal-switch-note a {
            color: #7c3aed;
            font-weight: 600;
            text-decoration: none;
        }

        .portal-switch-note a:hover {
            text-decoration: underline;
        }

        /* Social Authentication Modal */
        .social-modal-overlay {
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(15, 23, 42, 0.7);
            backdrop-filter: blur(8px);
            -webkit-backdrop-filter: blur(8px);
            z-index: 9999;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 16px;
        }

        .social-modal-box {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 20px;
            width: 100%;
            max-width: 440px;
            padding: 28px 24px;
            box-shadow: 0 25px 50px -12px rgba(15, 23, 42, 0.35);
            position: relative;
            animation: modalFadeIn 0.22s cubic-bezier(0.16, 1, 0.3, 1);
            color: #0f172a;
        }

        @keyframes modalFadeIn {
            from { opacity: 0; transform: scale(0.95) translateY(8px); }
            to { opacity: 1; transform: scale(1) translateY(0); }
        }

        .social-modal-close {
            position: absolute;
            top: 14px;
            right: 16px;
            background: none;
            border: none;
            font-size: 24px;
            line-height: 1;
            color: #94a3b8;
            cursor: pointer;
            padding: 4px;
        }

        .social-modal-close:hover {
            color: #0f172a;
        }

        .oauth-header-area {
            text-align: center;
            margin-bottom: 20px;
        }

        .oauth-logo-circle {
            width: 48px;
            height: 48px;
            border-radius: 50%;
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 12px;
            box-shadow: 0 2px 6px rgba(0,0,0,0.04);
        }

        .oauth-dialog-title {
            font-size: 19px;
            font-weight: 700;
            color: #0f172a;
            margin: 0 0 4px;
        }

        .oauth-dialog-sub {
            font-size: 13.5px;
            color: #64748b;
            margin: 0;
        }

        .oauth-account-item {
            display: flex;
            align-items: center;
            gap: 14px;
            padding: 12px 14px;
            border-radius: 12px;
            border: 1.5px solid #e2e8f0;
            margin-bottom: 10px;
            cursor: pointer;
            transition: all 0.2s ease;
            background: #f8fafc;
            text-align: left;
            width: 100%;
        }

        .oauth-account-item:hover {
            background: #ffffff;
            border-color: #4f46e5;
            box-shadow: 0 4px 12px rgba(79, 70, 229, 0.12);
            transform: translateY(-1px);
        }

        .oauth-avatar-circle {
            width: 42px;
            height: 42px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 700;
            font-size: 16px;
            color: #ffffff;
            flex-shrink: 0;
        }

        .oauth-action-btn {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            width: 100%;
            padding: 12px 18px;
            border-radius: 12px;
            font-size: 14.5px;
            font-weight: 600;
            border: none;
            cursor: pointer;
            transition: all 0.2s ease;
            text-decoration: none;
        }

        .oauth-action-btn:hover {
            opacity: 0.93;
            transform: translateY(-1px);
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
        }

        .oauth-btn-google {
            background: #ffffff;
            color: #1f2937;
            border: 1.5px solid #cbd5e1;
        }

        .oauth-btn-facebook {
            background: #1877F2;
            color: #ffffff;
        }

        .oauth-btn-linkedin {
            background: #0A66C2;
            color: #ffffff;
        }

        .oauth-custom-box {
            margin-top: 14px;
            padding: 14px;
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            display: none;
        }

        .oauth-input-label {
            display: block;
            font-size: 12px;
            font-weight: 600;
            color: #475569;
            margin-bottom: 4px;
            text-align: left;
        }

        .oauth-text-input {
            width: 100%;
            padding: 9px 12px;
            font-size: 13px;
            border: 1px solid #cbd5e1;
            border-radius: 8px;
            outline: none;
            margin-bottom: 10px;
            background: #ffffff;
            color: #0f172a;
            box-sizing: border-box;
        }

        .oauth-text-input:focus {
            border-color: #4f46e5;
            box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.15);
        }

        .oauth-loading-spinner {
            width: 38px;
            height: 38px;
            border: 3.5px solid #e2e8f0;
            border-radius: 50%;
            animation: spin 0.8s linear infinite;
            margin: 20px auto 14px;
        }

        @keyframes spin {
            to { transform: rotate(360deg); }
        }

        .oauth-footer-privacy {
            margin-top: 18px;
            font-size: 12px;
            color: #94a3b8;
            text-align: center;
            line-height: 1.45;
        }

        /* Responsive Breakpoints */
        @media (max-width: 1024px) {
            .register-wrapper {
                grid-template-columns: 1fr;
                gap: 36px;
            }

            .hero-section {
                padding: 10px 0;
            }

            .hero-title {
                font-size: 34px;
            }
        }

        @media (max-width: 640px) {
            body {
                padding: 20px 14px;
            }

            .form-row {
                grid-template-columns: 1fr;
            }

            .avatar-orbital-stage {
                width: 320px;
                height: 320px;
            }

            .orbit-inner {
                width: 260px;
                height: 260px;
            }

            .orbit-outer {
                width: 310px;
                height: 310px;
            }

            .avatar-circle {
                width: 200px;
                height: 200px;
            }

            .floating-card-features {
                display: none;
            }

            .floating-card-company {
                display: none;
            }

            .floating-badge-jobseeker {
                right: -5px;
                top: 140px;
                padding: 10px 14px;
            }

            .floating-badge-jobseeker strong {
                font-size: 20px;
            }

            .card-body {
                padding: 26px 20px;
            }

            .hero-title {
                font-size: 28px;
            }
        }
    </style>
</head>
<body>

    <!-- Top Corner Theme Switcher -->
    <div style="position: absolute; top: 22px; right: 28px; z-index: 100;">
        <button type="button" class="btn-theme-toggle" id="themeToggleBtn" onclick="togglePortalTheme()" title="Switch Light / Dark Theme" aria-label="Toggle theme">
            <i class="bi bi-moon-stars-fill theme-icon-dark"></i>
            <i class="bi bi-sun-fill theme-icon-light"></i>
            <span class="theme-label-text">Dark Mode</span>
        </button>
    </div>

    <!-- Subtle Ambient Graphic -->
    <div class="bg-curves"></div>
    <svg class="decorative-waves" viewBox="0 0 500 400" fill="none" xmlns="http://www.w3.org/2000/svg">
        <path d="M50 400C120 320 220 360 300 280C380 200 420 240 500 150" stroke="#6366f1" stroke-width="1.2" stroke-opacity="0.25" stroke-dasharray="4 4"/>
        <path d="M100 400C170 340 250 370 320 310C390 250 440 270 500 200" stroke="#7c3aed" stroke-width="1.2" stroke-opacity="0.2"/>
        <path d="M0 380C100 300 180 340 260 260C340 180 400 210 500 120" stroke="#a855f7" stroke-width="1.2" stroke-opacity="0.15"/>
    </svg>

    <div class="register-wrapper">

        <!-- Left Hero Visual Area -->
        <section class="hero-section">
            <div class="avatar-orbital-stage">
                <!-- Concentric Dotted Orbit Lines -->
                <div class="orbit-ring orbit-inner"></div>
                <div class="orbit-ring orbit-outer"></div>

                <!-- Satellite Glowing Dots -->
                <div class="satellite-dot dot-1"></div>
                <div class="satellite-dot dot-2"></div>
                <div class="satellite-dot dot-3"></div>
                <div class="satellite-dot dot-4"></div>

                <!-- Floating Badge: Get Hired Fast (Top Left) -->
                <div class="floating-badge-recruit">
                    Get Hired Fast 🚀
                </div>

                <!-- Floating Card: Features (Middle Left) -->
                <div class="floating-card-features">
                    <div class="feature-item">
                        <i class="bi bi-patch-check-fill feature-icon"></i>
                        <div class="feature-text">
                            <strong>Verified Jobs</strong>
                            <span>5,000+ active roles from verified top employers.</span>
                        </div>
                    </div>
                    <div class="feature-item">
                        <i class="bi bi-lightning-charge-fill feature-icon"></i>
                        <div class="feature-text">
                            <strong>Instant Apply</strong>
                            <span>Apply with 1-click and get tracked in real-time.</span>
                        </div>
                    </div>
                </div>

                <!-- Central Professional Candidate Portrait -->
                <div class="avatar-circle">
                    <img src="<%= request.getContextPath() %>/images/candidate_hero.jpg?v=<%= System.currentTimeMillis() %>" alt="Successful Candidate Spotlight">
                </div>

                <!-- Floating Card: Top Employers (Top Right) -->
                <div class="floating-card-company">
                    <div class="company-logo-badge">
                        <i class="bi bi-stars"></i>
                    </div>
                    <div class="company-meta">
                        <strong>Top Employers</strong>
                        <ul>
                            <li>&bull; Daraz &bull; F1Soft</li>
                            <li>&bull; Leapfrog &bull; Ncell</li>
                        </ul>
                    </div>
                </div>

                <!-- Floating Badge: 50K+ Jobseekers (Middle Right) -->
                <div class="floating-badge-jobseeker">
                    <strong>50K+</strong>
                    <span>Registered Jobseekers</span>
                </div>
            </div>

            <h1 class="hero-title">Build Your <span class="highlight-career">Dream Career</span></h1>
            <p class="hero-subtitle">Connect with verified employers and discover high-paying jobs in Nepal. <span class="sparkle-icon">✨</span></p>
        </section>

        <!-- Right Register Form Column -->
        <section class="register-card-container">
            <div class="register-card">
                <!-- Navigation Tabs -->
                <div class="card-tabs">
                    <div class="tab-btn active">
                        <i class="bi bi-person-plus-fill"></i> Candidate Registration
                    </div>
                    <a href="<%= request.getContextPath() %>/login.jsp" class="tab-btn">
                        <i class="bi bi-box-arrow-in-right"></i> Sign In
                    </a>
                </div>

                <div class="card-body">
                    <div class="login-prompt">
                        Create your free professional candidate profile in 30 seconds
                    </div>

                    <% if (msg != null && !msg.isEmpty()) { %>
                        <div class="alert-box success">
                            <i class="bi bi-check-circle-fill"></i>
                            <span><%= msg %></span>
                        </div>
                    <% } %>

                    <% if (error != null && !error.isEmpty()) { %>
                        <div class="alert-box danger">
                            <i class="bi bi-exclamation-circle-fill"></i>
                            <span><%= error %></span>
                        </div>
                    <% } %>

                    <!-- Candidate Registration Form -->
                    <form action="doUserRegister" method="POST" id="candidateRegisterForm">
                        <div class="form-group">
                            <label class="form-label" for="name">Full Name</label>
                            <div class="input-field-wrap">
                                <i class="bi bi-person input-icon"></i>
                                <input type="text" id="name" name="name" class="form-input" placeholder="e.g. Ramesh Karki" required autofocus>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="form-label" for="email">Email Address</label>
                            <div class="input-field-wrap">
                                <i class="bi bi-envelope input-icon"></i>
                                <input type="email" id="email" name="email" class="form-input" placeholder="e.g. ramesh@example.com" required>
                            </div>
                        </div>

                        <div class="form-row">
                            <div class="form-group">
                                <label class="form-label" for="username">Username</label>
                                <div class="input-field-wrap">
                                    <i class="bi bi-at input-icon"></i>
                                    <input type="text" id="username" name="username" class="form-input" placeholder="rameshk" required>
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="form-label" for="phone">Phone (Nepal)</label>
                                <div class="input-field-wrap">
                                    <i class="bi bi-telephone input-icon"></i>
                                    <input type="text" id="phone" name="phone" class="form-input" placeholder="98XXXXXXXX">
                                </div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="form-label" for="password">Create Password</label>
                            <div class="input-field-wrap">
                                <i class="bi bi-lock input-icon"></i>
                                <input type="password" id="password" name="password" class="form-input" placeholder="Min. 6 characters" required>
                                <button type="button" class="toggle-pw-btn" onclick="togglePass()" aria-label="Toggle password visibility">
                                    <i class="bi bi-eye" id="eyeIcon"></i>
                                </button>
                            </div>
                        </div>

                        <button type="submit" class="btn-register-submit">
                            <i class="bi bi-person-check-fill"></i> Register &amp; Start Applying
                        </button>
                    </form>

                    <!-- Social Single Sign-On -->
                    <div class="social-login-separator">
                        <span>Or register with</span>
                    </div>

                    <div class="social-btn-group">
                        <button type="button" class="btn-social" onclick="handleSocialAuth('Google')" title="Register with Google">
                            <svg width="18" height="18" viewBox="0 0 24 24">
                                <path fill="#4285F4" d="M22.56 12.25c0-.78-.07-1.53-.2-2.25H12v4.26h5.92c-.26 1.37-1.04 2.53-2.21 3.31v2.77h3.57c2.08-1.92 3.28-4.74 3.28-8.09z"/>
                                <path fill="#34A853" d="M12 23c2.97 0 5.46-.98 7.28-2.66l-3.57-2.77c-.98.66-2.23 1.06-3.71 1.06-2.86 0-5.29-1.93-6.16-4.53H2.18v2.84C3.99 20.53 7.7 23 12 23z"/>
                                <path fill="#FBBC05" d="M5.84 14.09c-.22-.66-.35-1.36-.35-2.09s.13-1.43.35-2.09V7.06H2.18C1.43 8.55 1 10.22 1 12s.43 3.45 1.18 4.94l2.85-2.22.81-.63z"/>
                                <path fill="#EA4335" d="M12 5.38c1.62 0 3.06.56 4.21 1.64l3.15-3.15C17.45 2.09 14.97 1 12 1 7.7 1 3.99 3.47 2.18 7.06l3.66 2.84c.87-2.6 3.3-4.52 6.16-4.52z"/>
                            </svg>
                            <span>Google</span>
                        </button>
                        <button type="button" class="btn-social" onclick="handleSocialAuth('Facebook')" title="Register with Facebook">
                            <svg width="18" height="18" fill="#1877F2" viewBox="0 0 24 24">
                                <path d="M24 12.073c0-6.627-5.373-12-12-12s-12 5.373-12 12c0 5.99 4.388 10.954 10.125 11.854v-8.385H7.078v-3.47h3.047V9.43c0-3.007 1.792-4.669 4.533-4.669 1.312 0 2.686.235 2.686.235v2.953H15.83c-1.491 0-1.956.925-1.956 1.874v2.25h3.328l-.532 3.47h-2.796v8.385C19.612 23.027 24 18.062 24 12.073z"/>
                            </svg>
                            <span>Facebook</span>
                        </button>
                        <button type="button" class="btn-social" onclick="handleSocialAuth('LinkedIn')" title="Register with LinkedIn">
                            <svg width="18" height="18" fill="#0A66C2" viewBox="0 0 24 24">
                                <path d="M19 0h-14c-2.761 0-5 2.239-5 5v14c0 2.761 2.239 5 5 5h14c2.762 0 5-2.239 5-5v-14c0-2.761-2.238-5-5-5zm-11 19h-3v-11h3v11zm-1.5-12.268c-.966 0-1.75-.79-1.75-1.764s.784-1.764 1.75-1.764 1.75.79 1.75 1.764-.783 1.764-1.75 1.764zm13.5 12.268h-3v-5.604c0-3.368-4-3.113-4 0v5.604h-3v-11h3v1.765c1.396-2.586 7-2.777 7 2.476v6.759z"/>
                            </svg>
                            <span>LinkedIn</span>
                        </button>
                    </div>

                    <div class="card-footer-text">
                        Already have an account? <a href="<%= request.getContextPath() %>/login.jsp">Sign in here</a>
                    </div>

                    <div class="portal-switch-note">
                        Looking to hire talent? <a href="<%= request.getContextPath() %>/admin/login.jsp">Employer Portal &rarr;</a> &bull; <a href="<%= request.getContextPath() %>/index.jsp">Public Board</a>
                    </div>
                </div>
            </div>
        </section>

    </div>

    <!-- Hidden Social SSO Submission Form -->
    <form id="socialLoginForm" action="<%= request.getContextPath() %>/doSocialLogin" method="POST" style="display: none;">
        <input type="hidden" name="provider" id="ssoProvider" value="Google">
        <input type="hidden" name="name" id="ssoName" value="">
        <input type="hidden" name="email" id="ssoEmail" value="">
        <input type="hidden" name="role" id="ssoRole" value="candidate">
    </form>

    <!-- Social Authentication Interactive Dialog -->
    <div id="socialModalOverlay" class="social-modal-overlay" style="display: none;" onclick="handleOverlayClick(event)">
        <div class="social-modal-box" id="socialModalBox">
            <button type="button" class="social-modal-close" onclick="closeSocialModal()" aria-label="Close dialog">&times;</button>
            <div id="socialModalContent"></div>
        </div>
    </div>

    <script>
        const ROLE = 'candidate';

        function togglePass() {
            const pw = document.getElementById('password');
            const icon = document.getElementById('eyeIcon');
            if (pw.type === 'password') {
                pw.type = 'text';
                icon.classList.remove('bi-eye');
                icon.classList.add('bi-eye-slash');
            } else {
                pw.type = 'password';
                icon.classList.remove('bi-eye-slash');
                icon.classList.add('bi-eye');
            }
        }

        function closeSocialModal() {
            const overlay = document.getElementById('socialModalOverlay');
            if (overlay) overlay.style.display = 'none';
        }

        function handleOverlayClick(event) {
            if (event.target.id === 'socialModalOverlay') {
                closeSocialModal();
            }
        }

        function executeSocialLogin(provider, name, email) {
            const colorMap = {
                'Google': '#4285F4',
                'Facebook': '#1877F2',
                'LinkedIn': '#0A66C2'
            };
            const pColor = colorMap[provider] || '#4f46e5';

            document.getElementById('socialModalContent').innerHTML = 
                '<div style="text-align: center; padding: 26px 12px;">' +
                    '<div class="oauth-loading-spinner" style="border-top-color: ' + pColor + ';"></div>' +
                    '<h4 style="font-size: 16px; font-weight: 700; color: #0f172a; margin-top: 14px; margin-bottom: 6px;">' +
                        'Registering via ' + provider + '...' +
                    '</h4>' +
                    '<p style="font-size: 13px; color: #64748b; margin-bottom: 0;">' +
                        'Creating candidate profile for <strong>' + escapeHtml(name) + '</strong>' +
                    '</p>' +
                '</div>';

            setTimeout(function() {
                document.getElementById('ssoProvider').value = provider;
                document.getElementById('ssoName').value = name;
                document.getElementById('ssoEmail').value = email;
                document.getElementById('ssoRole').value = ROLE;
                document.getElementById('socialLoginForm').submit();
            }, 600);
        }

        function toggleCustomAccount() {
            const box = document.getElementById('oauthCustomBox');
            if (box) {
                box.style.display = (box.style.display === 'none' || box.style.display === '') ? 'block' : 'none';
            }
        }

        function submitCustomAccount(provider) {
            const nameInput = document.getElementById('customSSOName');
            const emailInput = document.getElementById('customSSOEmail');
            const name = nameInput && nameInput.value.trim() ? nameInput.value.trim() : (provider + ' Candidate');
            const email = emailInput && emailInput.value.trim() ? emailInput.value.trim() : (provider.toLowerCase() + '.user@example.com');
            executeSocialLogin(provider, name, email);
        }

        function escapeHtml(text) {
            if (!text) return '';
            return text.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/"/g, "&quot;");
        }

        function handleSocialAuth(provider) {
            const container = document.getElementById('socialModalContent');
            const overlay = document.getElementById('socialModalOverlay');

            if (provider === 'Google') {
                container.innerHTML = 
                    '<div class="oauth-header-area">' +
                        '<div class="oauth-logo-circle">' +
                            '<svg width="24" height="24" viewBox="0 0 24 24"><path fill="#4285F4" d="M22.56 12.25c0-.78-.07-1.53-.2-2.25H12v4.26h5.92c-.26 1.37-1.04 2.53-2.21 3.31v2.77h3.57c2.08-1.92 3.28-4.74 3.28-8.09z"/><path fill="#34A853" d="M12 23c2.97 0 5.46-.98 7.28-2.66l-3.57-2.77c-.98.66-2.23 1.06-3.71 1.06-2.86 0-5.29-1.93-6.16-4.53H2.18v2.84C3.99 20.53 7.7 23 12 23z"/><path fill="#FBBC05" d="M5.84 14.09c-.22-.66-.35-1.36-.35-2.09s.13-1.43.35-2.09V7.06H2.18C1.43 8.55 1 10.22 1 12s.43 3.45 1.18 4.94l2.85-2.22.81-.63z"/><path fill="#EA4335" d="M12 5.38c1.62 0 3.06.56 4.21 1.64l3.15-3.15C17.45 2.09 14.97 1 12 1 7.7 1 3.99 3.47 2.18 7.06l3.66 2.84c.87-2.6 3.3-4.52 6.16-4.52z"/></svg>' +
                        '</div>' +
                        '<h3 class="oauth-dialog-title">Register with Google</h3>' +
                        '<p class="oauth-dialog-sub">Choose an account to create your candidate profile</p>' +
                    '</div>' +
                    '<div class="oauth-account-item" onclick="executeSocialLogin(\'Google\', \'Dhirendra Kumar\', \'dhirendra.kumar@gmail.com\')">' +
                        '<div class="oauth-avatar-circle" style="background: #4285F4;">D</div>' +
                        '<div>' +
                            '<div style="font-weight: 600; font-size: 14px; color: #0f172a;">Dhirendra Kumar</div>' +
                            '<div style="font-size: 12.5px; color: #64748b;">dhirendra.kumar@gmail.com</div>' +
                            '<span style="display: inline-block; font-size: 11px; color: #16a34a; font-weight: 600; margin-top: 2px;">• 1-Click Register</span>' +
                        '</div>' +
                    '</div>' +
                    '<div class="oauth-account-item" onclick="executeSocialLogin(\'Google\', \'Ramesh Sharma\', \'ramesh.jobseeker@gmail.com\')">' +
                        '<div class="oauth-avatar-circle" style="background: #EA4335;">R</div>' +
                        '<div>' +
                            '<div style="font-weight: 600; font-size: 14px; color: #0f172a;">Ramesh Sharma</div>' +
                            '<div style="font-size: 12.5px; color: #64748b;">ramesh.jobseeker@gmail.com</div>' +
                            '<span style="display: inline-block; font-size: 11px; color: #4f46e5; font-weight: 600; margin-top: 2px;">• Jobseeker Profile</span>' +
                        '</div>' +
                    '</div>' +
                    '<div style="text-align: center; margin-top: 8px;">' +
                        '<button type="button" onclick="toggleCustomAccount()" style="background: none; border: none; color: #4f46e5; font-size: 13px; font-weight: 600; cursor: pointer; display: inline-flex; align-items: center; gap: 4px;">' +
                            '<i class="bi bi-person-plus"></i> Use another Google account' +
                        '</button>' +
                    '</div>' +
                    '<div class="oauth-custom-box" id="oauthCustomBox">' +
                        '<label class="oauth-input-label">Full Name</label>' +
                        '<input type="text" id="customSSOName" class="oauth-text-input" placeholder="e.g. Dhirendra Kumar" value="Dhirendra Kumar">' +
                        '<label class="oauth-input-label">Google Email</label>' +
                        '<input type="email" id="customSSOEmail" class="oauth-text-input" placeholder="e.g. yourname@gmail.com" value="dhirendra.kumar@gmail.com">' +
                        '<button type="button" class="oauth-action-btn oauth-btn-google" onclick="submitCustomAccount(\'Google\')">' +
                            'Register with this Google Account' +
                        '</button>' +
                    '</div>' +
                    '<p class="oauth-footer-privacy">' +
                        'To continue, Google will share your name, email address, language preference, and profile picture with ElevateWorkforce.' +
                    '</p>';
            } else if (provider === 'Facebook') {
                container.innerHTML = 
                    '<div class="oauth-header-area">' +
                        '<div class="oauth-logo-circle">' +
                            '<svg width="24" height="24" fill="#1877F2" viewBox="0 0 24 24"><path d="M24 12.073c0-6.627-5.373-12-12-12s-12 5.373-12 12c0 5.99 4.388 10.954 10.125 11.854v-8.385H7.078v-3.47h3.047V9.43c0-3.007 1.792-4.669 4.533-4.669 1.312 0 2.686.235 2.686.235v2.953H15.83c-1.491 0-1.956.925-1.956 1.874v2.25h3.328l-.532 3.47h-2.796v8.385C19.612 23.027 24 18.062 24 12.073z"/></svg>' +
                        '</div>' +
                        '<h3 class="oauth-dialog-title">Register with Facebook</h3>' +
                        '<p class="oauth-dialog-sub">Quick 1-click candidate account setup</p>' +
                    '</div>' +
                    '<div style="background: #f8fafc; border: 1.5px solid #e2e8f0; border-radius: 12px; padding: 14px; margin-bottom: 16px; text-align: left; display: flex; align-items: center; gap: 12px;">' +
                        '<div class="oauth-avatar-circle" style="background: #1877F2;">D</div>' +
                        '<div>' +
                            '<div style="font-weight: 700; font-size: 14.5px; color: #0f172a;">Dhirendra Kumar</div>' +
                            '<div style="font-size: 12.5px; color: #64748b;">dhirendra.social@facebook.com</div>' +
                        '</div>' +
                    '</div>' +
                    '<button type="button" class="oauth-action-btn oauth-btn-facebook" onclick="executeSocialLogin(\'Facebook\', \'Dhirendra Kumar\', \'dhirendra.social@facebook.com\')">' +
                        '<svg width="18" height="18" fill="#ffffff" viewBox="0 0 24 24"><path d="M24 12.073c0-6.627-5.373-12-12-12s-12 5.373-12 12c0 5.99 4.388 10.954 10.125 11.854v-8.385H7.078v-3.47h3.047V9.43c0-3.007 1.792-4.669 4.533-4.669 1.312 0 2.686.235 2.686.235v2.953H15.83c-1.491 0-1.956.925-1.956 1.874v2.25h3.328l-.532 3.47h-2.796v8.385C19.612 23.027 24 18.062 24 12.073z"/></svg>' +
                        'Continue as Dhirendra' +
                    '</button>' +
                    '<div style="text-align: center; margin-top: 12px;">' +
                        '<button type="button" onclick="toggleCustomAccount()" style="background: none; border: none; color: #64748b; font-size: 13px; font-weight: 500; cursor: pointer;">' +
                            'Register with another Facebook account' +
                        '</button>' +
                    '</div>' +
                    '<div class="oauth-custom-box" id="oauthCustomBox">' +
                        '<label class="oauth-input-label">Facebook Profile Name</label>' +
                        '<input type="text" id="customSSOName" class="oauth-text-input" placeholder="e.g. Dhirendra Kumar" value="Dhirendra Kumar">' +
                        '<label class="oauth-input-label">Facebook Email / Phone</label>' +
                        '<input type="email" id="customSSOEmail" class="oauth-text-input" placeholder="e.g. fb.user@example.com" value="dhirendra.social@facebook.com">' +
                        '<button type="button" class="oauth-action-btn oauth-btn-facebook" onclick="submitCustomAccount(\'Facebook\')">' +
                            'Register with this Facebook Account' +
                        '</button>' +
                    '</div>' +
                    '<p class="oauth-footer-privacy">' +
                        'ElevateWorkforce will receive your name, profile picture and email address. You can revoke access anytime in your Facebook Settings.' +
                    '</p>';
            } else if (provider === 'LinkedIn') {
                container.innerHTML = 
                    '<div class="oauth-header-area">' +
                        '<div class="oauth-logo-circle">' +
                            '<svg width="24" height="24" fill="#0A66C2" viewBox="0 0 24 24"><path d="M19 0h-14c-2.761 0-5 2.239-5 5v14c0 2.761 2.239 5 5 5h14c2.762 0 5-2.239 5-5v-14c0-2.761-2.238-5-5-5zm-11 19h-3v-11h3v11zm-1.5-12.268c-.966 0-1.75-.79-1.75-1.764s.784-1.764 1.75-1.764 1.75.79 1.75 1.764-.783 1.764-1.75 1.764zm13.5 12.268h-3v-5.604c0-3.368-4-3.113-4 0v5.604h-3v-11h3v1.765c1.396-2.586 7-2.777 7 2.476v6.759z"/></svg>' +
                        '</div>' +
                        '<h3 class="oauth-dialog-title">Register with LinkedIn</h3>' +
                        '<p class="oauth-dialog-sub">Import your professional credentials in seconds</p>' +
                    '</div>' +
                    '<div style="background: #f8fafc; border: 1.5px solid #e2e8f0; border-radius: 12px; padding: 14px; margin-bottom: 16px; text-align: left; display: flex; align-items: flex-start; gap: 12px;">' +
                        '<div class="oauth-avatar-circle" style="background: #0A66C2;">in</div>' +
                        '<div>' +
                            '<div style="font-weight: 700; font-size: 14.5px; color: #0f172a;">Dhirendra Kumar</div>' +
                            '<div style="font-size: 12px; color: #4f46e5; font-weight: 600;">Software Engineer | Open to Opportunities</div>' +
                            '<div style="font-size: 12px; color: #64748b; margin-top: 2px;">dhirendra.career@linkedin.com</div>' +
                        '</div>' +
                    '</div>' +
                    '<button type="button" class="oauth-action-btn oauth-btn-linkedin" onclick="executeSocialLogin(\'LinkedIn\', \'Dhirendra Kumar\', \'dhirendra.career@linkedin.com\')">' +
                        '<i class="bi bi-linkedin"></i> Agree &amp; Register with LinkedIn' +
                    '</button>' +
                    '<div style="text-align: center; margin-top: 12px;">' +
                        '<button type="button" onclick="toggleCustomAccount()" style="background: none; border: none; color: #64748b; font-size: 13px; font-weight: 500; cursor: pointer;">' +
                            'Register with another LinkedIn profile' +
                        '</button>' +
                    '</div>' +
                    '<div class="oauth-custom-box" id="oauthCustomBox">' +
                        '<label class="oauth-input-label">LinkedIn Full Name</label>' +
                        '<input type="text" id="customSSOName" class="oauth-text-input" placeholder="e.g. Dhirendra Kumar" value="Dhirendra Kumar">' +
                        '<label class="oauth-input-label">LinkedIn Email</label>' +
                        '<input type="email" id="customSSOEmail" class="oauth-text-input" placeholder="e.g. your.career@linkedin.com" value="dhirendra.career@linkedin.com">' +
                        '<button type="button" class="oauth-action-btn oauth-btn-linkedin" onclick="submitCustomAccount(\'LinkedIn\')">' +
                            'Agree &amp; Register with this Profile' +
                        '</button>' +
                    '</div>' +
                    '<p class="oauth-footer-privacy">' +
                        'ElevateWorkforce will access your name, photo, headline, and primary email address.' +
                    '</p>';
            }

            overlay.style.display = 'flex';
        }
    </script>
</body>
</html>
