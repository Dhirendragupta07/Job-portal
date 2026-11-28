<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Contact Us &bull; ElevateWorkforce Solutions Nepal</title>
    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <!-- Bootstrap 5.3 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" crossorigin="anonymous">
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <!-- Main Design System with Cache Buster -->
    <link rel="stylesheet" href="<%= request.getContextPath() %>/modern-home.css?v=<%= System.currentTimeMillis() %>">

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
    <script src="<%= request.getContextPath() %>/theme.js" defer></script>

    <style>
        body {
            background-color: #f8fafc;
            background-image: 
                radial-gradient(at 0% 0%, rgba(99, 102, 241, 0.04) 0px, transparent 50%),
                radial-gradient(at 100% 0%, rgba(6, 182, 212, 0.04) 0px, transparent 50%),
                radial-gradient(rgba(148, 163, 184, 0.18) 1px, transparent 1px);
            background-size: 100% 100%, 100% 100%, 28px 28px;
            background-attachment: fixed;
            min-height: 100vh;
            color: #1e293b;
        }

        [data-theme="dark"] body,
        html.dark-mode body {
            background-color: #090d16 !important;
            background-image: 
                radial-gradient(at 0% 0%, rgba(99, 102, 241, 0.08) 0px, transparent 50%),
                radial-gradient(at 100% 0%, rgba(6, 182, 212, 0.06) 0px, transparent 50%),
                radial-gradient(rgba(255, 255, 255, 0.06) 1px, transparent 1px) !important;
            color: #cbd5e1 !important;
        }

        [data-theme="dark"] .modern-contact-card,
        [data-theme="dark"] .contact-form-container,
        [data-theme="dark"] .faq-modern-card,
        html.dark-mode .modern-contact-card,
        html.dark-mode .contact-form-container,
        html.dark-mode .faq-modern-card {
            background: #111827 !important;
            border-color: #1f2937 !important;
            color: #cbd5e1 !important;
            box-shadow: 0 4px 16px rgba(0, 0, 0, 0.3) !important;
        }

        [data-theme="dark"] .contact-section-heading,
        html.dark-mode .contact-section-heading {
            color: #f8fafc !important;
        }

        [data-theme="dark"] .card-title-text,
        html.dark-mode .card-title-text {
            color: #f8fafc !important;
        }

        [data-theme="dark"] .form-control,
        html.dark-mode .form-control {
            background-color: #1e293b !important;
            border-color: #334155 !important;
            color: #f8fafc !important;
        }

        /* Hero Banner */
        .contact-header-banner {
            position: relative;
            background: 
                radial-gradient(circle at 18% 25%, rgba(79, 70, 229, 0.45) 0%, transparent 45%),
                radial-gradient(circle at 82% 55%, rgba(6, 182, 212, 0.40) 0%, transparent 45%),
                linear-gradient(180deg, rgba(15, 23, 42, 0.88) 0%, rgba(15, 23, 42, 0.96) 100%),
                url('<%= request.getContextPath() %>/images/pro_hero_bg.jpg') center 35% / cover no-repeat;
            padding: 56px 0 46px;
            color: #ffffff;
            overflow: hidden;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            margin-bottom: 36px;
            box-shadow: 0 12px 32px -8px rgba(15, 23, 42, 0.35);
        }

        .contact-header-banner::before {
            content: '';
            position: absolute;
            inset: 0;
            background-image: radial-gradient(rgba(255, 255, 255, 0.12) 1px, transparent 1px);
            background-size: 24px 24px;
            pointer-events: none;
            opacity: 0.5;
        }

        .contact-hero-tag {
            background: rgba(99, 102, 241, 0.22);
            color: #c7d2fe;
            border: 1px solid rgba(165, 180, 252, 0.35);
            backdrop-filter: blur(8px);
            padding: 5px 16px;
            border-radius: 9999px;
            font-size: 0.82rem;
            font-weight: 700;
            letter-spacing: 0.06em;
            text-transform: uppercase;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            box-shadow: 0 0 20px rgba(99, 102, 241, 0.25);
            margin-bottom: 14px;
        }

        .pulse-live-dot {
            width: 8px;
            height: 8px;
            border-radius: 50%;
            background: #10b981;
            box-shadow: 0 0 10px #10b981;
            display: inline-block;
            animation: pulseGlow 2s infinite ease-in-out;
        }

        @keyframes pulseGlow {
            0%, 100% { opacity: 1; transform: scale(1); }
            50% { opacity: 0.4; transform: scale(0.85); }
        }

        .contact-title {
            font-size: 2.35rem;
            font-weight: 800;
            color: #ffffff;
            letter-spacing: -0.03em;
            line-height: 1.25;
            margin-bottom: 10px;
        }

        .contact-title-gradient {
            background: linear-gradient(135deg, #a5b4fc 0%, #38bdf8 50%, #c084fc 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            display: inline-block;
        }

        .contact-subtitle {
            color: #cbd5e1;
            font-size: 1rem;
            max-width: 640px;
            margin: 0 auto 18px;
            line-height: 1.55;
        }

        .hero-metric-pill {
            background: rgba(255, 255, 255, 0.08);
            border: 1px solid rgba(255, 255, 255, 0.16);
            backdrop-filter: blur(10px);
            color: #f1f5f9;
            font-size: 0.82rem;
            font-weight: 600;
            padding: 5px 14px;
            border-radius: 9999px;
            display: inline-flex;
            align-items: center;
            gap: 7px;
            transition: all 0.25s ease;
        }

        /* Section Headings */
        .section-badge-tag {
            font-size: 0.76rem;
            font-weight: 800;
            text-transform: uppercase;
            letter-spacing: 0.08em;
            color: #4f46e5;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            margin-bottom: 6px;
        }

        .contact-section-heading {
            font-size: 1.35rem;
            font-weight: 800;
            color: #0f172a;
            letter-spacing: -0.02em;
            margin-bottom: 20px;
        }

        /* Left Column Contact Cards */
        .modern-contact-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            padding: 20px 22px;
            margin-bottom: 14px;
            transition: all 0.25s cubic-bezier(0.16, 1, 0.3, 1);
            box-shadow: 0 1px 3px rgba(15, 23, 42, 0.03);
            display: flex;
            align-items: flex-start;
            gap: 16px;
            position: relative;
        }

        .modern-contact-card:hover {
            border-color: #818cf8;
            transform: translateY(-2px);
            box-shadow: 0 10px 24px -6px rgba(79, 70, 229, 0.12), 0 4px 10px -2px rgba(0, 0, 0, 0.03);
        }

        .contact-icon-squircle {
            width: 44px;
            height: 44px;
            min-width: 44px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.25rem;
            flex-shrink: 0;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.04);
        }

        .icon-indigo {
            background: rgba(99, 102, 241, 0.12);
            color: #4f46e5;
            border: 1px solid rgba(99, 102, 241, 0.25);
        }

        .icon-purple {
            background: rgba(168, 85, 247, 0.12);
            color: #9333ea;
            border: 1px solid rgba(168, 85, 247, 0.25);
        }

        .icon-emerald {
            background: rgba(16, 185, 129, 0.12);
            color: #059669;
            border: 1px solid rgba(16, 185, 129, 0.25);
        }

        .icon-amber {
            background: rgba(245, 158, 11, 0.12);
            color: #d97706;
            border: 1px solid rgba(245, 158, 11, 0.25);
        }

        .contact-card-content {
            flex: 1;
        }

        .contact-card-title-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 8px;
            margin-bottom: 4px;
        }

        .contact-card-title {
            font-size: 1.02rem;
            font-weight: 700;
            color: #0f172a;
            margin: 0;
        }

        .contact-status-chip {
            font-size: 0.7rem;
            font-weight: 700;
            color: #059669;
            background: #ecfdf5;
            border: 1px solid #a7f3d0;
            padding: 2px 8px;
            border-radius: 9999px;
            display: inline-flex;
            align-items: center;
            gap: 4px;
        }

        .contact-card-desc {
            color: #64748b;
            font-size: 0.88rem;
            line-height: 1.5;
            margin: 0 0 8px 0;
        }

        /* Action Buttons within cards */
        .card-action-flex {
            display: flex;
            align-items: center;
            gap: 8px;
            flex-wrap: wrap;
        }

        .action-chip-btn {
            font-size: 0.8rem;
            font-weight: 600;
            padding: 5px 12px;
            border-radius: 8px;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            transition: all 0.2s ease;
        }

        .btn-maps {
            background: #f1f5f9;
            color: #334155;
            border: 1px solid #e2e8f0;
        }

        .btn-maps:hover {
            background: #e2e8f0;
            color: #0f172a;
        }

        .btn-phone {
            background: #f5f3ff;
            color: #6d28d9;
            border: 1px solid #ddd6fe;
        }

        .btn-phone:hover {
            background: #6d28d9;
            color: #ffffff;
            border-color: #6d28d9;
        }

        .btn-whatsapp {
            background: #ecfdf5;
            color: #047857;
            border: 1px solid #a7f3d0;
        }

        .btn-whatsapp:hover {
            background: #047857;
            color: #ffffff;
            border-color: #047857;
        }

        .btn-email-chip {
            background: #f8fafc;
            color: #2563eb;
            border: 1px solid #dbeafe;
            font-weight: 600;
        }

        .btn-email-chip:hover {
            background: #eff6ff;
            color: #1d4ed8;
            border-color: #93c5fd;
        }

        /* Social Channel Badges */
        .social-channel-bar {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            padding: 16px 20px;
            margin-top: 18px;
        }

        .social-icon-modern {
            width: 40px;
            height: 40px;
            border-radius: 10px;
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            color: #475569;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            text-decoration: none;
            font-size: 1.1rem;
            transition: all 0.2s cubic-bezier(0.16, 1, 0.3, 1);
        }

        .social-icon-modern:hover {
            transform: translateY(-2px);
            color: #ffffff;
        }

        .social-icon-modern.in:hover {
            background: #0a66c2;
            border-color: #0a66c2;
            box-shadow: 0 4px 12px rgba(10, 102, 194, 0.35);
        }

        .social-icon-modern.fb:hover {
            background: #1877f2;
            border-color: #1877f2;
            box-shadow: 0 4px 12px rgba(24, 119, 242, 0.35);
        }

        .social-icon-modern.ig:hover {
            background: linear-gradient(45deg, #f09433, #dc2743, #bc1888);
            border-color: transparent;
            box-shadow: 0 4px 12px rgba(220, 39, 67, 0.35);
        }

        .social-icon-modern.tw:hover {
            background: #000000;
            border-color: #000000;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
        }

        .social-icon-modern.wa:hover {
            background: #25d366;
            border-color: #25d366;
            box-shadow: 0 4px 12px rgba(37, 211, 102, 0.35);
        }

        /* Right Column Form Card */
        .modern-form-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 20px;
            padding: 34px 38px;
            box-shadow: 0 8px 30px -4px rgba(15, 23, 42, 0.05);
            position: relative;
        }

        @media (max-width: 575.98px) {
            .modern-form-card {
                padding: 24px 20px;
            }
        }

        /* Inquiry Reason Quick Chips */
        .topic-selector-wrap {
            margin-bottom: 22px;
        }

        .topic-selector-label {
            font-size: 0.8rem;
            font-weight: 700;
            color: #64748b;
            text-transform: uppercase;
            letter-spacing: 0.06em;
            margin-bottom: 8px;
            display: block;
        }

        .topic-chips-grid {
            display: flex;
            gap: 6px;
            flex-wrap: wrap;
        }

        .topic-chip-btn {
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            color: #475569;
            font-size: 0.82rem;
            font-weight: 600;
            padding: 6px 14px;
            border-radius: 9999px;
            cursor: pointer;
            transition: all 0.2s ease;
            user-select: none;
        }

        .topic-chip-btn:hover {
            background: #eef2ff;
            color: #4f46e5;
            border-color: #c7d2fe;
        }

        .topic-chip-btn.active {
            background: #4f46e5;
            color: #ffffff;
            border-color: #4f46e5;
            box-shadow: 0 3px 8px rgba(79, 70, 229, 0.3);
        }

        /* Form Inputs Modern */
        .input-wrap-modern {
            position: relative;
            margin-bottom: 18px;
        }

        .form-label-modern {
            font-size: 0.82rem;
            font-weight: 700;
            color: #334155;
            margin-bottom: 6px;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .form-label-modern .required-star {
            color: #ef4444;
            margin-left: 2px;
        }

        .input-group-modern {
            position: relative;
            display: flex;
            align-items: center;
        }

        .input-icon-lead {
            position: absolute;
            left: 14px;
            color: #94a3b8;
            font-size: 1.05rem;
            pointer-events: none;
            transition: color 0.2s ease;
            z-index: 3;
        }

        .form-control-modern {
            width: 100%;
            border: 1px solid #cbd5e1;
            border-radius: 12px;
            padding: 10px 14px 10px 42px;
            font-size: 0.92rem;
            font-weight: 500;
            color: #0f172a;
            background: #ffffff;
            transition: all 0.25s ease;
            outline: none;
            box-shadow: 0 1px 2px rgba(0, 0, 0, 0.03);
        }

        .form-control-modern:focus {
            border-color: #818cf8;
            box-shadow: 0 0 0 3px rgba(99, 102, 241, 0.18);
        }

        .form-control-modern:focus + .input-icon-lead,
        .input-wrap-modern:focus-within .input-icon-lead {
            color: #4f46e5;
        }

        .form-select-modern-input {
            width: 100%;
            border: 1px solid #cbd5e1;
            border-radius: 12px;
            padding: 10px 14px 10px 42px;
            font-size: 0.92rem;
            font-weight: 500;
            color: #0f172a;
            background: #ffffff;
            transition: all 0.25s ease;
            outline: none;
            cursor: pointer;
            box-shadow: 0 1px 2px rgba(0, 0, 0, 0.03);
        }

        .form-select-modern-input:focus {
            border-color: #818cf8;
            box-shadow: 0 0 0 3px rgba(99, 102, 241, 0.18);
        }

        .textarea-modern {
            width: 100%;
            border: 1px solid #cbd5e1;
            border-radius: 12px;
            padding: 12px 14px;
            font-size: 0.92rem;
            font-weight: 500;
            color: #0f172a;
            background: #ffffff;
            transition: all 0.25s ease;
            outline: none;
            resize: vertical;
            min-height: 120px;
            box-shadow: 0 1px 2px rgba(0, 0, 0, 0.03);
        }

        .textarea-modern:focus {
            border-color: #818cf8;
            box-shadow: 0 0 0 3px rgba(99, 102, 241, 0.18);
        }

        /* Submit Button */
        .btn-dispatch-inquiry {
            background: linear-gradient(135deg, #4f46e5 0%, #7c3aed 100%);
            color: #ffffff;
            border: none;
            border-radius: 12px;
            padding: 13px 28px;
            font-weight: 700;
            font-size: 1rem;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            width: 100%;
            cursor: pointer;
            transition: all 0.25s ease;
            box-shadow: 0 6px 18px rgba(79, 70, 229, 0.35);
        }

        .btn-dispatch-inquiry:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 24px rgba(124, 58, 237, 0.45);
            color: #ffffff;
        }

        /* Form Trust Micro-copy */
        .form-trust-guarantee {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 16px;
            flex-wrap: wrap;
            margin-top: 14px;
            font-size: 0.78rem;
            color: #64748b;
        }

        .trust-bullet {
            color: #cbd5e1;
        }

        /* Success Alert */
        .success-banner-card {
            background: linear-gradient(135deg, #ecfdf5 0%, #d1fae5 100%);
            border: 1px solid #a7f3d0;
            border-radius: 14px;
            padding: 16px 20px;
            display: flex;
            align-items: flex-start;
            gap: 12px;
            margin-bottom: 24px;
            box-shadow: 0 4px 12px rgba(16, 185, 129, 0.12);
        }
    </style>
</head>
<body>

    <!-- Dynamic Header -->
    <jsp:include page="header.jsp" />

    <!-- Sub-hero Banner -->
    <div class="contact-header-banner text-center position-relative">
        <div class="container position-relative" style="z-index: 2;">
            <div class="contact-hero-tag">
                <span class="pulse-live-dot"></span>
                <span><i class="bi bi-chat-dots-fill"></i> Direct Line &bull; Support &amp; Inquiries</span>
            </div>
            <h1 class="contact-title">
                We'd Love to <span class="contact-title-gradient">Hear From You</span>
            </h1>
            <p class="contact-subtitle">
                Have questions about hiring verified talent, posting openings, or exploring your next career leap in Nepal? Our team responds within 24 business hours.
            </p>
            <div class="d-flex flex-wrap justify-content-center align-items-center gap-3">
                <div class="hero-metric-pill">
                    <i class="bi bi-lightning-charge-fill text-warning"></i>
                    <span>&lt; 2 Hr Typical Response</span>
                </div>
                <div class="hero-metric-pill">
                    <i class="bi bi-shield-check text-success"></i>
                    <span>100% Confidential</span>
                </div>
                <div class="hero-metric-pill">
                    <i class="bi bi-geo-alt-fill text-info"></i>
                    <span>New Baneshwor, Kathmandu</span>
                </div>
            </div>
        </div>
    </div>

    <!-- Contact Workspace -->
    <div class="container pb-5">
        <div class="row g-4">
            
            <!-- Left Info Column -->
            <div class="col-lg-5">
                <div class="section-badge-tag">
                    <i class="bi bi-buildings"></i> Office &amp; Support Hub
                </div>
                <h3 class="contact-section-heading">Direct Office &amp; Inquiries</h3>

                <!-- 1. Kathmandu HQ Card -->
                <div class="modern-contact-card">
                    <div class="contact-icon-squircle icon-indigo">
                        <i class="bi bi-geo-alt-fill"></i>
                    </div>
                    <div class="contact-card-content">
                        <div class="contact-card-title-row">
                            <h5 class="contact-card-title">Kathmandu Headquarters</h5>
                            <span class="contact-status-chip">Corporate HQ</span>
                        </div>
                        <p class="contact-card-desc">
                            Level 4, Trade Tower, New Baneshwor<br>
                            Kathmandu 44600, Nepal
                        </p>
                        <div class="card-action-flex">
                            <a href="https://maps.google.com/?q=Trade+Tower+New+Baneshwor+Kathmandu" target="_blank" rel="noopener noreferrer" class="action-chip-btn btn-maps">
                                <i class="bi bi-map-fill text-primary"></i> View on Google Maps
                            </a>
                        </div>
                    </div>
                </div>

                <!-- 2. Phone & WhatsApp Card -->
                <div class="modern-contact-card">
                    <div class="contact-icon-squircle icon-purple">
                        <i class="bi bi-telephone-fill"></i>
                    </div>
                    <div class="contact-card-content">
                        <div class="contact-card-title-row">
                            <h5 class="contact-card-title">Phone &amp; WhatsApp</h5>
                            <span class="contact-status-chip">
                                <span class="pulse-live-dot" style="width: 6px; height: 6px;"></span> Active Hotline
                            </span>
                        </div>
                        <p class="contact-card-desc mb-2">
                            Direct phone consultation and instant messaging assistance.
                        </p>
                        <div class="card-action-flex">
                            <a href="tel:+9779766368222" class="action-chip-btn btn-phone" title="Call directly">
                                <i class="bi bi-telephone-fill"></i> +977 9766368222
                            </a>
                            <a href="https://wa.me/9779766368222" target="_blank" rel="noopener noreferrer" class="action-chip-btn btn-whatsapp" title="WhatsApp Chat">
                                <i class="bi bi-whatsapp"></i> WhatsApp Chat
                            </a>
                        </div>
                    </div>
                </div>

                <!-- 3. Email Helpdesk Card -->
                <div class="modern-contact-card">
                    <div class="contact-icon-squircle icon-emerald">
                        <i class="bi bi-envelope-at-fill"></i>
                    </div>
                    <div class="contact-card-content">
                        <div class="contact-card-title-row">
                            <h5 class="contact-card-title">Email Helpdesks</h5>
                            <span class="contact-status-chip">&lt; 2h Reply</span>
                        </div>
                        <p class="contact-card-desc mb-2">
                            Select the appropriate mailbox for fastest resolution:
                        </p>
                        <div class="card-action-flex">
                            <a href="mailto:info@elevateworkforce.com" class="action-chip-btn btn-email-chip" title="General inquiries">
                                <i class="bi bi-envelope"></i> info@elevateworkforce.com
                            </a>
                            <a href="mailto:hire@elevateworkforce.com" class="action-chip-btn btn-email-chip" title="Employer hiring">
                                <i class="bi bi-briefcase"></i> hire@elevateworkforce.com
                            </a>
                        </div>
                    </div>
                </div>

                <!-- 4. Working Hours Card -->
                <div class="modern-contact-card">
                    <div class="contact-icon-squircle icon-amber">
                        <i class="bi bi-clock-history"></i>
                    </div>
                    <div class="contact-card-content">
                        <div class="contact-card-title-row">
                            <h5 class="contact-card-title">Working Hours</h5>
                            <span class="contact-status-chip">Nepal Time</span>
                        </div>
                        <p class="contact-card-desc mb-0">
                            <strong>Sunday &ndash; Friday:</strong> 9:00 AM &ndash; 6:00 PM NPT<br>
                            <strong>Saturday:</strong> Closed (Emergency hotline active)
                        </p>
                    </div>
                </div>

                <!-- Social Connect Bar -->
                <div class="social-channel-bar d-flex align-items-center justify-content-between flex-wrap gap-2">
                    <div>
                        <div class="fw-bold text-dark" style="font-size: 0.88rem;">Follow Elevate Workforce</div>
                        <div class="text-muted" style="font-size: 0.76rem;">Daily job updates &amp; market insights</div>
                    </div>
                    <div class="d-flex gap-2">
                        <a href="https://www.linkedin.com/in/dhirendra-gupta" target="_blank" rel="noopener noreferrer" class="social-icon-modern in" title="LinkedIn • Dhirendra Gupta" aria-label="LinkedIn">
                            <i class="bi bi-linkedin"></i>
                        </a>
                        <a href="https://www.facebook.com/dhirendra.gupta.161214" target="_blank" rel="noopener noreferrer" class="social-icon-modern fb" title="Facebook • Dhirendra Gupta" aria-label="Facebook">
                            <i class="bi bi-facebook"></i>
                        </a>
                        <a href="https://www.instagram.com/knoxs.gupta/" target="_blank" rel="noopener noreferrer" class="social-icon-modern ig" title="Instagram • @knoxs.gupta" aria-label="Instagram">
                            <i class="bi bi-instagram"></i>
                        </a>
                        <a href="https://x.com/knoxs_gupta" target="_blank" rel="noopener noreferrer" class="social-icon-modern tw" title="X (Twitter) • @knoxs_gupta" aria-label="Twitter">
                            <i class="bi bi-twitter-x"></i>
                        </a>
                        <a href="https://wa.me/9779766368222" target="_blank" rel="noopener noreferrer" class="social-icon-modern wa" title="WhatsApp • +977 9766368222" aria-label="WhatsApp">
                            <i class="bi bi-whatsapp"></i>
                        </a>
                    </div>
                </div>
            </div>

            <!-- Right Form Column -->
            <div class="col-lg-7">
                <div class="modern-form-card">
                    
                    <% if ("1".equals(request.getParameter("success"))) { %>
                        <div class="success-banner-card">
                            <div class="contact-icon-squircle icon-emerald" style="width: 38px; height: 38px; min-width: 38px; font-size: 1.1rem;">
                                <i class="bi bi-check-lg"></i>
                            </div>
                            <div>
                                <strong class="text-success d-block" style="font-size: 0.95rem;">Message Successfully Dispatched!</strong>
                                <span class="text-muted" style="font-size: 0.85rem;">
                                    Thank you for contacting Elevate Workforce Nepal. Our team has received your inquiry and will follow up with you within 24 business hours.
                                </span>
                            </div>
                        </div>
                    <% } %>

                    <div class="section-badge-tag">
                        <i class="bi bi-envelope-paper"></i> Direct Consultation
                    </div>
                    <h3 class="contact-section-heading mb-1">Send Us an Inquiry</h3>
                    <p class="text-muted mb-4" style="font-size: 0.92rem;">
                        Fill in your details below and our specialized recruitment advisors will get back to you promptly.
                    </p>

                    <!-- Quick Topic / Reason Selector Chips -->
                    <div class="topic-selector-wrap">
                        <span class="topic-selector-label">What is this inquiry regarding?</span>
                        <div class="topic-chips-grid">
                            <span class="topic-chip-btn active" onclick="selectInquiryTopic(this, 'Job Seeker Assistance')">
                                <i class="bi bi-person-search me-1"></i> Job Seeker Help
                            </span>
                            <span class="topic-chip-btn" onclick="selectInquiryTopic(this, 'Hiring Talent / Vacancy Posting')">
                                <i class="bi bi-briefcase me-1"></i> Post a Vacancy
                            </span>
                            <span class="topic-chip-btn" onclick="selectInquiryTopic(this, 'Enterprise Recruitment Solutions')">
                                <i class="bi bi-building me-1"></i> Enterprise Hiring
                            </span>
                            <span class="topic-chip-btn" onclick="selectInquiryTopic(this, 'General Feedback or Question')">
                                <i class="bi bi-chat-left-dots me-1"></i> General Question
                            </span>
                        </div>
                    </div>

                    <form method="post" action="<%= request.getContextPath() %>/ContactController" autocomplete="off" onsubmit="handleContactSubmit(this)">
                        
                        <div class="row g-3">
                            <!-- Name Field -->
                            <div class="col-sm-6">
                                <div class="input-wrap-modern">
                                    <label class="form-label-modern" for="name">
                                        <span>Your Full Name</span>
                                        <span class="required-star">*</span>
                                    </label>
                                    <div class="input-group-modern">
                                        <i class="bi bi-person input-icon-lead"></i>
                                        <input type="text" class="form-control-modern" id="name" name="name" placeholder="e.g. Aarav Sharma" required autocomplete="name">
                                    </div>
                                </div>
                            </div>
                            <!-- Email Field -->
                            <div class="col-sm-6">
                                <div class="input-wrap-modern">
                                    <label class="form-label-modern" for="email">
                                        <span>Work or Personal Email</span>
                                        <span class="required-star">*</span>
                                    </label>
                                    <div class="input-group-modern">
                                        <i class="bi bi-envelope input-icon-lead"></i>
                                        <input type="email" class="form-control-modern" id="email" name="email" placeholder="aarav@company.com" required autocomplete="email">
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="row g-3">
                            <!-- Phone Number -->
                            <div class="col-sm-6">
                                <div class="input-wrap-modern">
                                    <label class="form-label-modern" for="phone">
                                        <span>Phone Number</span>
                                        <span class="text-muted fw-normal" style="font-size: 0.75rem;">(Optional)</span>
                                    </label>
                                    <div class="input-group-modern">
                                        <i class="bi bi-telephone input-icon-lead"></i>
                                        <input type="tel" class="form-control-modern" id="phone" name="phone" placeholder="+977 98XXXXXXXX" autocomplete="tel">
                                    </div>
                                </div>
                            </div>
                            <!-- Preferred Channel -->
                            <div class="col-sm-6">
                                <div class="input-wrap-modern">
                                    <label class="form-label-modern" for="contactMethod">
                                        <span>Preferred Channel</span>
                                    </label>
                                    <div class="input-group-modern">
                                        <i class="bi bi-chat-quote input-icon-lead"></i>
                                        <select class="form-select-modern-input" id="contactMethod" name="contactMethod" required>
                                            <option value="email">📧 Email Reply</option>
                                            <option value="phone">📞 Direct Phone Call</option>
                                            <option value="whatsapp">💬 WhatsApp Message</option>
                                        </select>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Message Textarea -->
                        <div class="input-wrap-modern mb-4">
                            <label class="form-label-modern" for="message">
                                <span>Your Inquiry or Message</span>
                                <span class="required-star">*</span>
                            </label>
                            <textarea class="textarea-modern" id="message" name="message" rows="5" placeholder="Describe your inquiry, hiring requirements, or questions in detail..." required></textarea>
                        </div>

                        <!-- Submit Button -->
                        <button type="submit" class="btn-dispatch-inquiry" id="btnSubmit">
                            <i class="bi bi-send-fill"></i>
                            <span>Dispatch Message</span>
                        </button>

                        <!-- Trust Guarantees -->
                        <div class="form-trust-guarantee">
                            <span><i class="bi bi-shield-lock-fill text-success me-1"></i> 256-Bit SSL Encrypted</span>
                            <span class="trust-bullet">&bull;</span>
                            <span><i class="bi bi-clock-fill text-primary me-1"></i> Reply within 24h</span>
                            <span class="trust-bullet">&bull;</span>
                            <span><i class="bi bi-lock-fill text-muted me-1"></i> 100% Privacy Protected</span>
                        </div>
                    </form>
                </div>
            </div>

        </div>
    </div>

    <!-- Dynamic Footer -->
    <jsp:include page="footer.jsp" />

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" crossorigin="anonymous"></script>

    <script>
        function selectInquiryTopic(btn, topic) {
            document.querySelectorAll('.topic-chip-btn').forEach(function(b) {
                b.classList.remove('active');
            });
            btn.classList.add('active');

            var textarea = document.getElementById('message');
            if (textarea) {
                var currentVal = textarea.value.trim();
                var prefix = "[" + topic + "] ";
                if (currentVal.indexOf("[") === 0 && currentVal.indexOf("]") > 0) {
                    textarea.value = prefix + currentVal.substring(currentVal.indexOf("]") + 1).trim();
                } else if (!currentVal) {
                    textarea.value = prefix;
                }
                textarea.focus();
            }
        }

        function handleContactSubmit(form) {
            var btn = document.getElementById('btnSubmit');
            if (btn) {
                btn.innerHTML = '<span class="spinner-border spinner-border-sm me-2" role="status"></span> Dispatching...';
                btn.disabled = true;
            }
        }
    </script>
</body>
</html>
