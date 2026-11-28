<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String error = (String) request.getAttribute("errorMessage");
    if (error == null) {
        error = request.getParameter("error");
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employer Login &bull; Hire the Best Fit</title>
    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <style>
        :root {
            --primary: #0284c7;
            --primary-hover: #0369a1;
            --primary-accent: #0ea5e9;
            --text-heading: #0f172a;
            --text-body: #334155;
            --text-muted: #64748b;
            --border-color: #e2e8f0;
            --bg-page: #f8fafc;
            --card-shadow: 0 20px 40px -15px rgba(2, 132, 199, 0.12), 0 0 2px rgba(0, 0, 0, 0.05);
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Plus Jakarta Sans', -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
        }

        body {
            min-height: 100vh;
            background: radial-gradient(circle at 20% 30%, rgba(224, 242, 254, 0.6) 0%, rgba(248, 250, 252, 0.9) 60%, #f1f5f9 100%);
            color: var(--text-body);
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 32px 24px;
            position: relative;
            overflow-x: hidden;
        }

        /* Abstract decorative background curves */
        .bg-curves {
            position: absolute;
            bottom: 0;
            right: 0;
            width: 500px;
            height: 500px;
            pointer-events: none;
            opacity: 0.45;
            background: radial-gradient(ellipse at bottom right, rgba(56, 189, 248, 0.25), transparent 70%);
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

        .login-wrapper {
            width: 100%;
            max-width: 1240px;
            display: grid;
            grid-template-columns: 1.25fr 1fr;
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
            padding: 40px 20px 20px;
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
            border: 1.5px dashed #7dd3fc;
            opacity: 0.85;
            animation: rotateClockwise 60s linear infinite;
        }

        .orbit-outer {
            width: 370px;
            height: 370px;
            border: 1.5px dashed #bae6fd;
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
            background: #0ea5e9;
            border: 2px solid #ffffff;
            border-radius: 50%;
            box-shadow: 0 0 10px rgba(14, 165, 233, 0.6);
        }

        .dot-1 { top: 38px; right: 80px; }
        .dot-2 { bottom: 65px; left: 180px; }
        .dot-3 { top: 180px; right: -4px; width: 10px; height: 10px; }
        .dot-4 { bottom: 170px; left: 24px; width: 8px; height: 8px; }

        /* Central Avatar Circle */
        .avatar-circle {
            width: 250px;
            height: 250px;
            border-radius: 50%;
            background: #181d28;
            overflow: hidden;
            box-shadow: 0 16px 36px rgba(14, 165, 233, 0.2);
            position: relative;
            z-index: 2;
        }

        .avatar-circle img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            object-position: center top;
            transform: scale(0.95) translateY(10px);
            display: block;
        }

        /* Floating Badge: Recruit Now (Top Left) */
        .floating-badge-recruit {
            position: absolute;
            top: 14px;
            left: 10px;
            background: #facc15;
            color: #78350f;
            font-size: 11.5px;
            font-weight: 700;
            padding: 6px 16px;
            border-radius: 6px;
            box-shadow: 0 4px 12px rgba(250, 204, 21, 0.35);
            z-index: 5;
            letter-spacing: 0.3px;
            animation: subtleFloat 4s ease-in-out infinite;
        }

        /* Floating Card: Post Job & Insta Hire (Middle Left) */
        .floating-card-features {
            position: absolute;
            top: 75px;
            left: -55px;
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(12px);
            -webkit-backdrop-filter: blur(12px);
            border: 1px solid rgba(226, 232, 240, 0.85);
            border-radius: 14px;
            padding: 14px 16px;
            box-shadow: 0 10px 25px -5px rgba(0, 0, 0, 0.08);
            width: 210px;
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
            color: #0ea5e9;
            font-size: 15px;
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

        /* Floating Card: Company Nexus (Top Right) */
        .floating-card-company {
            position: absolute;
            top: 5px;
            right: -30px;
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(12px);
            -webkit-backdrop-filter: blur(12px);
            border: 1px solid rgba(226, 232, 240, 0.85);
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
            background: #000000;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #ffffff;
            font-size: 20px;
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
            color: #0284c7;
            font-weight: 600;
            line-height: 1.3;
        }

        .company-chevron {
            color: #94a3b8;
            font-size: 14px;
            margin-left: 4px;
        }

        /* Floating Pill: 1M+ Registered Jobseeker (Middle Right) */
        .floating-badge-jobseeker {
            position: absolute;
            right: -35px;
            top: 170px;
            background: linear-gradient(135deg, #0ea5e9 0%, #0284c7 100%);
            color: #ffffff;
            padding: 14px 18px;
            border-radius: 12px;
            box-shadow: 0 10px 20px -3px rgba(14, 165, 233, 0.4);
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

        .hero-title .highlight-fit {
            color: #38bdf8;
            background: linear-gradient(135deg, #0284c7 0%, #38bdf8 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .hero-subtitle {
            font-size: 17px;
            color: #334155;
            font-weight: 500;
            letter-spacing: -0.2px;
        }

        .sparkle-icon {
            display: inline-block;
            margin-left: 2px;
            font-size: 16px;
        }

        /* ==========================================================================
           Right Login Card
           ========================================================================== */
        .login-card-container {
            display: flex;
            justify-content: center;
        }

        .login-card {
            width: 100%;
            max-width: 440px;
            background: #ffffff;
            border-radius: 16px;
            box-shadow: var(--card-shadow);
            border: 1px solid rgba(226, 232, 240, 0.7);
            overflow: hidden;
            position: relative;
        }

        /* Tabs Header */
        .card-tabs {
            display: flex;
            border-bottom: 1px solid #e2e8f0;
            background: #ffffff;
        }

        .tab-btn {
            flex: 1;
            padding: 18px 16px;
            text-align: center;
            font-size: 15px;
            font-weight: 700;
            color: #64748b;
            background: transparent;
            border: none;
            cursor: pointer;
            position: relative;
            transition: all 0.2s ease;
            text-decoration: none;
        }

        .tab-btn.active {
            color: #0284c7;
        }

        .tab-btn.active::after {
            content: "";
            position: absolute;
            bottom: -1px;
            left: 0;
            right: 0;
            height: 3px;
            background: #0284c7;
            border-radius: 3px 3px 0 0;
        }

        .tab-btn:hover:not(.active) {
            color: #0f172a;
            background: #f8fafc;
        }

        .card-body {
            padding: 32px 36px 36px;
        }

        .login-prompt {
            font-size: 13.5px;
            color: #475569;
            margin-bottom: 24px;
            font-weight: 500;
        }

        .error-alert-box {
            background: #fef2f2;
            border: 1px solid #fecaca;
            color: #991b1b;
            padding: 12px 14px;
            border-radius: 10px;
            font-size: 13px;
            font-weight: 500;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .form-group {
            margin-bottom: 20px;
            text-align: left;
        }

        .form-label {
            display: block;
            font-size: 13.5px;
            font-weight: 600;
            color: #1e293b;
            margin-bottom: 8px;
        }

        .input-field-wrap {
            position: relative;
            display: flex;
            align-items: center;
        }

        .form-input {
            width: 100%;
            height: 48px;
            padding: 0 16px;
            background: #ffffff;
            border: 1px solid #cbd5e1;
            border-radius: 8px;
            font-size: 14px;
            color: #0f172a;
            outline: none;
            transition: all 0.2s ease;
        }

        .form-input::placeholder {
            color: #94a3b8;
            font-weight: 400;
        }

        .form-input:focus {
            border-color: #0284c7;
            box-shadow: 0 0 0 3px rgba(2, 132, 199, 0.15);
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
            color: #475569;
        }

        /* Form Utilities: Remember Me & Forgot Password */
        .form-aux-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-top: 16px;
            margin-bottom: 26px;
            font-size: 13.5px;
        }

        .remember-wrap {
            display: flex;
            align-items: center;
            gap: 8px;
            cursor: pointer;
            color: #475569;
            user-select: none;
        }

        .remember-wrap input[type="checkbox"] {
            width: 16px;
            height: 16px;
            accent-color: #0284c7;
            border-radius: 4px;
            cursor: pointer;
        }

        .forgot-link {
            color: #0284c7;
            text-decoration: none;
            font-weight: 600;
            font-size: 13.5px;
        }

        .forgot-link:hover {
            text-decoration: underline;
        }

        /* Login Button */
        .btn-login {
            width: 100%;
            height: 48px;
            background: #0066cc;
            color: #ffffff;
            border: none;
            border-radius: 8px;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.2s ease;
            box-shadow: 0 4px 12px rgba(0, 102, 204, 0.25);
        }

        .btn-login:hover {
            background: #0052a3;
            box-shadow: 0 6px 18px rgba(0, 102, 204, 0.35);
            transform: translateY(-1px);
        }

        .btn-login:active {
            transform: translateY(0);
        }

        /* Social Login Separator & Buttons */
        .social-login-separator {
            display: flex;
            align-items: center;
            text-align: center;
            margin: 22px 0 16px;
            color: #94a3b8;
            font-size: 12px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.06em;
        }

        .social-login-separator::before,
        .social-login-separator::after {
            content: '';
            flex: 1;
            border-bottom: 1px solid #e2e8f0;
        }

        .social-login-separator span {
            padding: 0 12px;
        }

        .social-btn-group {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 10px;
            margin-bottom: 4px;
        }

        .btn-social {
            height: 44px;
            background: #ffffff;
            border: 1.5px solid #e2e8f0;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 7px;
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

        /* Social Authentication Modal */
        .social-modal-overlay {
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(15, 23, 42, 0.65);
            backdrop-filter: blur(6px);
            -webkit-backdrop-filter: blur(6px);
            z-index: 9999;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 16px;
        }

        .social-modal-box {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 18px;
            width: 100%;
            max-width: 440px;
            padding: 28px 24px;
            box-shadow: 0 25px 50px -12px rgba(15, 23, 42, 0.35);
            position: relative;
            animation: modalFadeIn 0.22s cubic-bezier(0.16, 1, 0.3, 1);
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
            border-color: #0284c7;
            box-shadow: 0 4px 12px rgba(2, 132, 199, 0.12);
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
            box-sizing: border-box;
        }

        .oauth-text-input:focus {
            border-color: #0284c7;
            box-shadow: 0 0 0 3px rgba(2, 132, 199, 0.12);
        }

        .oauth-footer-privacy {
            margin-top: 18px;
            font-size: 12px;
            color: #94a3b8;
            text-align: center;
            line-height: 1.45;
        }

        /* Card Footer */
        .card-footer-text {
            margin-top: 24px;
            text-align: center;
            font-size: 13.5px;
            color: #475569;
        }

        .card-footer-text a {
            color: #0066cc;
            font-weight: 700;
            text-decoration: none;
            margin-left: 4px;
        }

        .card-footer-text a:hover {
            text-decoration: underline;
        }

        .portal-switch-note {
            margin-top: 18px;
            padding-top: 16px;
            border-top: 1px solid #f1f5f9;
            text-align: center;
            font-size: 12.5px;
            color: #94a3b8;
        }

        .portal-switch-note a {
            color: #0284c7;
            font-weight: 600;
            text-decoration: none;
        }

        .portal-switch-note a:hover {
            text-decoration: underline;
        }

        /* Responsive Breakpoints */
        @media (max-width: 1024px) {
            .login-wrapper {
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
                padding: 28px 20px;
            }

            .hero-title {
                font-size: 28px;
            }
        }
    </style>
</head>
<body>

    <!-- Subtle Ambient Graphic -->
    <div class="bg-curves"></div>
    <svg class="decorative-waves" viewBox="0 0 500 400" fill="none" xmlns="http://www.w3.org/2000/svg">
        <path d="M50 400C120 320 220 360 300 280C380 200 420 240 500 150" stroke="#0284c7" stroke-width="1.2" stroke-opacity="0.25" stroke-dasharray="4 4"/>
        <path d="M100 400C170 340 250 370 320 310C390 250 440 270 500 200" stroke="#0ea5e9" stroke-width="1.2" stroke-opacity="0.2"/>
        <path d="M0 380C100 300 180 340 260 260C340 180 400 210 500 120" stroke="#38bdf8" stroke-width="1.2" stroke-opacity="0.15"/>
    </svg>

    <div class="login-wrapper">

        <!-- Left Hero Illustration Column -->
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

                <!-- Floating Badge: Recruit Now (Top Left) -->
                <div class="floating-badge-recruit">
                    Recruit Now
                </div>

                <!-- Floating Card: Post Job & Insta Hire (Middle Left) -->
                <div class="floating-card-features">
                    <div class="feature-item">
                        <i class="bi bi-briefcase feature-icon"></i>
                        <div class="feature-text">
                            <strong>Post Job</strong>
                            <span>Create and publish your job in easy guided steps.</span>
                        </div>
                    </div>
                    <div class="feature-item">
                        <i class="bi bi-lightning-charge feature-icon"></i>
                        <div class="feature-text">
                            <strong>Insta Hire</strong>
                            <span>Find and connect with ready-to-hire profiles instantly.</span>
                        </div>
                    </div>
                </div>

                <!-- Central Woman Professional Portrait -->
                <div class="avatar-circle">
                    <img src="<%= request.getContextPath() %>/images/employer_hero.jpg" alt="Employer Recruitment Specialist">
                </div>

                <!-- Floating Card: Company Nexus (Top Right) -->
                <div class="floating-card-company">
                    <div class="company-logo-badge">
                        <i class="bi bi-apple"></i>
                    </div>
                    <div class="company-meta">
                        <strong>Trade Nexus Inc.</strong>
                        <ul>
                            <li>&bull; Chief Executive</li>
                            <li>&bull; Marketing Officer</li>
                        </ul>
                    </div>
                    <i class="bi bi-chevron-down company-chevron"></i>
                </div>

                <!-- Floating Badge: 1M+ Jobseekers (Middle Right) -->
                <div class="floating-badge-jobseeker">
                    <strong>1M+</strong>
                    <span>Registered Jobseeker</span>
                </div>
            </div>

            <h1 class="hero-title">Hire the <span class="highlight-fit">Best Fit</span></h1>
            <p class="hero-subtitle">Make hiring faster &amp; effortless with Merojob AI. <span class="sparkle-icon">✨</span></p>
        </section>

        <!-- Right Login Form Column -->
        <section class="login-card-container">
            <div class="login-card">
                <!-- Navigation Tabs -->
                <div class="card-tabs">
                    <button type="button" class="tab-btn active" id="tabEmployer" onclick="switchTab('employer')">
                        Employer Login
                    </button>
                    <button type="button" class="tab-btn" id="tabSales" onclick="switchTab('sales')">
                        Talk to Sales
                    </button>
                </div>

                <div class="card-body">
                    <div class="login-prompt" id="cardPromptText">
                        Login with your registered Email &amp; Password
                    </div>

                    <% if (error != null && !error.isEmpty()) { %>
                        <div class="error-alert-box">
                            <i class="bi bi-exclamation-circle-fill"></i>
                            <span><%= "Invalid credentials".equals(error) ? "Invalid admin credentials. Please try again." : error %></span>
                        </div>
                    <% } %>

                    <!-- Employer/Admin Login Form -->
                    <form action="<%= request.getContextPath() %>/doAdminLogin" method="post" id="employerLoginForm">
                        <div class="form-group">
                            <label class="form-label" for="username">Email</label>
                            <div class="input-field-wrap">
                                <input type="text" id="username" name="username" class="form-input" placeholder="Enter email address" required autofocus>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="form-label" for="password">Password</label>
                            <div class="input-field-wrap">
                                <input type="password" id="password" name="password" class="form-input" placeholder="Enter your Password" required>
                                <button type="button" class="toggle-pw-btn" onclick="togglePasswordVisibility()" aria-label="Toggle password visibility">
                                    <i class="bi bi-eye" id="pwToggleIcon"></i>
                                </button>
                            </div>
                        </div>

                        <div class="form-aux-row">
                            <label class="remember-wrap">
                                <input type="checkbox" id="rememberMe" name="rememberMe" checked>
                                <span>Remember Me</span>
                            </label>
                            <a href="javascript:void(0)" class="forgot-link" onclick="alert('Please contact technical support to reset your administrator credentials.')">
                                Forgot Password?
                            </a>
                        </div>

                        <button type="submit" class="btn-login">
                            Login
                        </button>
                    </form>

                    <!-- Social Single Sign-On -->
                    <div class="social-login-separator">
                        <span>Or continue with</span>
                    </div>

                    <div class="social-btn-group">
                        <button type="button" class="btn-social" onclick="handleSocialAuth('Google')" title="Sign in with Google">
                            <svg width="18" height="18" viewBox="0 0 24 24">
                                <path fill="#4285F4" d="M22.56 12.25c0-.78-.07-1.53-.2-2.25H12v4.26h5.92c-.26 1.37-1.04 2.53-2.21 3.31v2.77h3.57c2.08-1.92 3.28-4.74 3.28-8.09z"/>
                                <path fill="#34A853" d="M12 23c2.97 0 5.46-.98 7.28-2.66l-3.57-2.77c-.98.66-2.23 1.06-3.71 1.06-2.86 0-5.29-1.93-6.16-4.53H2.18v2.84C3.99 20.53 7.7 23 12 23z"/>
                                <path fill="#FBBC05" d="M5.84 14.09c-.22-.66-.35-1.36-.35-2.09s.13-1.43.35-2.09V7.06H2.18C1.43 8.55 1 10.22 1 12s.43 3.45 1.18 4.94l2.85-2.22.81-.63z"/>
                                <path fill="#EA4335" d="M12 5.38c1.62 0 3.06.56 4.21 1.64l3.15-3.15C17.45 2.09 14.97 1 12 1 7.7 1 3.99 3.47 2.18 7.06l3.66 2.84c.87-2.6 3.3-4.52 6.16-4.52z"/>
                            </svg>
                            <span>Google</span>
                        </button>
                        <button type="button" class="btn-social" onclick="handleSocialAuth('Facebook')" title="Sign in with Facebook">
                            <svg width="18" height="18" fill="#1877F2" viewBox="0 0 24 24">
                                <path d="M24 12.073c0-6.627-5.373-12-12-12s-12 5.373-12 12c0 5.99 4.388 10.954 10.125 11.854v-8.385H7.078v-3.47h3.047V9.43c0-3.007 1.792-4.669 4.533-4.669 1.312 0 2.686.235 2.686.235v2.953H15.83c-1.491 0-1.956.925-1.956 1.874v2.25h3.328l-.532 3.47h-2.796v8.385C19.612 23.027 24 18.062 24 12.073z"/>
                            </svg>
                            <span>Facebook</span>
                        </button>
                        <button type="button" class="btn-social" onclick="handleSocialAuth('LinkedIn')" title="Sign in with LinkedIn">
                            <svg width="18" height="18" fill="#0A66C2" viewBox="0 0 24 24">
                                <path d="M19 0h-14c-2.761 0-5 2.239-5 5v14c0 2.761 2.239 5 5 5h14c2.762 0 5-2.239 5-5v-14c0-2.761-2.238-5-5-5zm-11 19h-3v-11h3v11zm-1.5-12.268c-.966 0-1.75-.79-1.75-1.764s.784-1.764 1.75-1.764 1.75.79 1.75 1.764-.783 1.764-1.75 1.764zm13.5 12.268h-3v-5.604c0-3.368-4-3.113-4 0v5.604h-3v-11h3v1.765c1.396-2.586 7-2.777 7 2.476v6.759z"/>
                            </svg>
                            <span>LinkedIn</span>
                        </button>
                    </div>

                    <!-- Talk to Sales Panel (hidden by default) -->
                    <div id="salesPanel" style="display: none; text-align: center; padding: 20px 0;">
                        <div style="width: 56px; height: 56px; border-radius: 50%; background: #e0f2fe; color: #0284c7; font-size: 26px; display: inline-flex; align-items: center; justify-content: center; margin-bottom: 16px;">
                            <i class="bi bi-headset"></i>
                        </div>
                        <h3 style="font-size: 18px; font-weight: 700; color: #0f172a; margin-bottom: 8px;">Enterprise Hiring Solutions</h3>
                        <p style="font-size: 13.5px; color: #64748b; margin-bottom: 20px; line-height: 1.5;">
                            Speak directly with our dedicated enterprise recruitment specialists in Kathmandu.
                        </p>
                        <a href="tel:+9779766368222" class="btn-login" style="display: inline-flex; align-items: center; justify-content: center; text-decoration: none; gap: 8px; margin-bottom: 12px;">
                            <i class="bi bi-telephone-fill"></i> +977 9766368222
                        </a>
                        <button type="button" onclick="switchTab('employer')" style="background: none; border: none; color: #0284c7; font-weight: 600; cursor: pointer; font-size: 13px;">
                            &larr; Back to Employer Login
                        </button>
                    </div>

                    <div class="card-footer-text">
                        Don't have an account? <a href="<%= request.getContextPath() %>/register.jsp">Register Now</a>
                    </div>

                    <div class="portal-switch-note">
                        Looking for job opportunities? <a href="<%= request.getContextPath() %>/login.jsp">Jobseeker Sign In</a> &bull; <a href="<%= request.getContextPath() %>/index.jsp">Public Board</a>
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
        <input type="hidden" name="role" id="ssoRole" value="admin">
    </form>

    <!-- Social Authentication Interactive Dialog -->
    <div id="socialModalOverlay" class="social-modal-overlay" style="display: none;" onclick="handleOverlayClick(event)">
        <div class="social-modal-box" id="socialModalBox">
            <button type="button" class="social-modal-close" onclick="closeSocialModal()" aria-label="Close dialog">&times;</button>
            <div id="socialModalContent"></div>
        </div>
    </div>

    <!-- Admin Authentication & Interactive SSO Scripts -->
    <script>
        const ROLE = 'admin';

        function togglePasswordVisibility() {
            const pwInput = document.getElementById('password');
            const icon = document.getElementById('pwToggleIcon');
            if (pwInput.type === 'password') {
                pwInput.type = 'text';
                icon.classList.remove('bi-eye');
                icon.classList.add('bi-eye-slash');
            } else {
                pwInput.type = 'password';
                icon.classList.remove('bi-eye-slash');
                icon.classList.add('bi-eye');
            }
        }

        function switchTab(tab) {
            const tabEmp = document.getElementById('tabEmployer');
            const tabSales = document.getElementById('tabSales');
            const form = document.getElementById('employerLoginForm');
            const salesPanel = document.getElementById('salesPanel');
            const promptText = document.getElementById('cardPromptText');

            if (tab === 'employer') {
                tabEmp.classList.add('active');
                tabSales.classList.remove('active');
                form.style.display = 'block';
                salesPanel.style.display = 'none';
                promptText.textContent = 'Login with your registered Email & Password';
            } else {
                tabEmp.classList.remove('active');
                tabSales.classList.add('active');
                form.style.display = 'none';
                salesPanel.style.display = 'block';
                promptText.textContent = 'Get in touch with our enterprise talent consultants';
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
            const pColor = colorMap[provider] || '#0284c7';

            document.getElementById('socialModalContent').innerHTML = 
                '<div style="text-align: center; padding: 26px 12px;">' +
                    '<div class="oauth-loading-spinner" style="border-top-color: ' + pColor + ';"></div>' +
                    '<h4 style="font-size: 16px; font-weight: 700; color: #0f172a; margin-top: 14px; margin-bottom: 6px;">' +
                        'Authenticating with ' + provider + '...' +
                    '</h4>' +
                    '<p style="font-size: 13px; color: #64748b; margin-bottom: 0;">' +
                        'Establishing admin session for <strong>' + escapeHtml(name) + '</strong>' +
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
            const name = nameInput && nameInput.value.trim() ? nameInput.value.trim() : (provider + ' Administrator');
            const email = emailInput && emailInput.value.trim() ? emailInput.value.trim() : (provider.toLowerCase() + '.admin@elevateworkforce.com');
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
                        '<h3 class="oauth-dialog-title">Sign in with Google</h3>' +
                        '<p class="oauth-dialog-sub">Choose an administrator account to continue</p>' +
                    '</div>' +
                    '<div class="oauth-account-item" onclick="executeSocialLogin(\'Google\', \'Dhirendra Kumar\', \'dhirendra.official@gmail.com\')">' +
                        '<div class="oauth-avatar-circle" style="background: #4285F4;">D</div>' +
                        '<div>' +
                            '<div style="font-weight: 600; font-size: 14px; color: #0f172a;">Dhirendra Kumar</div>' +
                            '<div style="font-size: 12.5px; color: #64748b;">dhirendra.official@gmail.com</div>' +
                            '<span style="display: inline-block; font-size: 11px; color: #16a34a; font-weight: 600; margin-top: 2px;">• Active Session</span>' +
                        '</div>' +
                    '</div>' +
                    '<div class="oauth-account-item" onclick="executeSocialLogin(\'Google\', \'Admin Executive\', \'admin.exec@elevateworkforce.com\')">' +
                        '<div class="oauth-avatar-circle" style="background: #34A853;">A</div>' +
                        '<div>' +
                            '<div style="font-weight: 600; font-size: 14px; color: #0f172a;">Elevate Admin Executive</div>' +
                            '<div style="font-size: 12.5px; color: #64748b;">admin.exec@elevateworkforce.com</div>' +
                            '<span style="display: inline-block; font-size: 11px; color: #0284c7; font-weight: 600; margin-top: 2px;">• System Administrator</span>' +
                        '</div>' +
                    '</div>' +
                    '<div style="text-align: center; margin-top: 8px;">' +
                        '<button type="button" onclick="toggleCustomAccount()" style="background: none; border: none; color: #0284c7; font-size: 13px; font-weight: 600; cursor: pointer; display: inline-flex; align-items: center; gap: 4px;">' +
                            '<i class="bi bi-person-plus"></i> Use another Google account' +
                        '</button>' +
                    '</div>' +
                    '<div class="oauth-custom-box" id="oauthCustomBox">' +
                        '<label class="oauth-input-label">Admin Full Name</label>' +
                        '<input type="text" id="customSSOName" class="oauth-text-input" placeholder="e.g. Dhirendra Kumar" value="Dhirendra Kumar">' +
                        '<label class="oauth-input-label">Google Email</label>' +
                        '<input type="email" id="customSSOEmail" class="oauth-text-input" placeholder="e.g. yourname@gmail.com" value="dhirendra.admin@gmail.com">' +
                        '<button type="button" class="oauth-action-btn oauth-btn-google" onclick="submitCustomAccount(\'Google\')">' +
                            'Sign In with this Google Account' +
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
                        '<h3 class="oauth-dialog-title">Log in with Facebook</h3>' +
                        '<p class="oauth-dialog-sub">Single Sign-On to ElevateWorkforce Admin</p>' +
                    '</div>' +
                    '<div style="background: #f0fdf4; border: 1px solid #bbf7d0; border-radius: 12px; padding: 14px; margin-bottom: 16px; text-align: left; display: flex; align-items: center; gap: 12px;">' +
                        '<div class="oauth-avatar-circle" style="background: #1877F2;">D</div>' +
                        '<div>' +
                            '<div style="font-weight: 700; font-size: 14.5px; color: #0f172a;">Dhirendra Kumar</div>' +
                            '<div style="font-size: 12.5px; color: #64748b;">dhirendra.admin@facebook.com</div>' +
                        '</div>' +
                    '</div>' +
                    '<button type="button" class="oauth-action-btn oauth-btn-facebook" onclick="executeSocialLogin(\'Facebook\', \'Dhirendra Kumar\', \'dhirendra.admin@facebook.com\')">' +
                        '<svg width="18" height="18" fill="#ffffff" viewBox="0 0 24 24"><path d="M24 12.073c0-6.627-5.373-12-12-12s-12 5.373-12 12c0 5.99 4.388 10.954 10.125 11.854v-8.385H7.078v-3.47h3.047V9.43c0-3.007 1.792-4.669 4.533-4.669 1.312 0 2.686.235 2.686.235v2.953H15.83c-1.491 0-1.956.925-1.956 1.874v2.25h3.328l-.532 3.47h-2.796v8.385C19.612 23.027 24 18.062 24 12.073z"/></svg>' +
                        'Continue as Dhirendra' +
                    '</button>' +
                    '<div style="text-align: center; margin-top: 12px;">' +
                        '<button type="button" onclick="toggleCustomAccount()" style="background: none; border: none; color: #64748b; font-size: 13px; font-weight: 500; cursor: pointer;">' +
                            'Log into another Facebook account' +
                        '</button>' +
                    '</div>' +
                    '<div class="oauth-custom-box" id="oauthCustomBox">' +
                        '<label class="oauth-input-label">Facebook Profile Name</label>' +
                        '<input type="text" id="customSSOName" class="oauth-text-input" placeholder="e.g. Dhirendra Kumar" value="Dhirendra Kumar">' +
                        '<label class="oauth-input-label">Facebook Email / Mobile</label>' +
                        '<input type="email" id="customSSOEmail" class="oauth-text-input" placeholder="e.g. fb.user@example.com" value="dhirendra.social@facebook.com">' +
                        '<button type="button" class="oauth-action-btn oauth-btn-facebook" onclick="submitCustomAccount(\'Facebook\')">' +
                            'Continue with this Facebook Account' +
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
                        '<h3 class="oauth-dialog-title">Sign in with LinkedIn</h3>' +
                        '<p class="oauth-dialog-sub">Verify your executive administrator identity</p>' +
                    '</div>' +
                    '<div style="background: #f8fafc; border: 1.5px solid #e2e8f0; border-radius: 12px; padding: 14px; margin-bottom: 16px; text-align: left; display: flex; align-items: flex-start; gap: 12px;">' +
                        '<div class="oauth-avatar-circle" style="background: #0A66C2;">in</div>' +
                        '<div>' +
                            '<div style="font-weight: 700; font-size: 14.5px; color: #0f172a;">Dhirendra Kumar</div>' +
                            '<div style="font-size: 12px; color: #0284c7; font-weight: 600;">Talent Director &amp; System Administrator</div>' +
                            '<div style="font-size: 12px; color: #64748b; margin-top: 2px;">dhirendra.recruiter@linkedin.com</div>' +
                        '</div>' +
                    '</div>' +
                    '<button type="button" class="oauth-action-btn oauth-btn-linkedin" onclick="executeSocialLogin(\'LinkedIn\', \'Dhirendra Kumar\', \'dhirendra.recruiter@linkedin.com\')">' +
                        '<i class="bi bi-linkedin"></i> Agree &amp; Continue with LinkedIn' +
                    '</button>' +
                    '<div style="text-align: center; margin-top: 12px;">' +
                        '<button type="button" onclick="toggleCustomAccount()" style="background: none; border: none; color: #64748b; font-size: 13px; font-weight: 500; cursor: pointer;">' +
                            'Sign in with another LinkedIn profile' +
                        '</button>' +
                    '</div>' +
                    '<div class="oauth-custom-box" id="oauthCustomBox">' +
                        '<label class="oauth-input-label">LinkedIn Full Name</label>' +
                        '<input type="text" id="customSSOName" class="oauth-text-input" placeholder="e.g. Dhirendra Kumar" value="Dhirendra Kumar">' +
                        '<label class="oauth-input-label">LinkedIn Email</label>' +
                        '<input type="email" id="customSSOEmail" class="oauth-text-input" placeholder="e.g. your.career@linkedin.com" value="dhirendra.career@linkedin.com">' +
                        '<button type="button" class="oauth-action-btn oauth-btn-linkedin" onclick="submitCustomAccount(\'LinkedIn\')">' +
                            'Agree &amp; Continue with this Profile' +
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