<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.User, DAO.DaoUser" %>
<%
    String username = (String) session.getAttribute("username");
    if (username == null) {
        response.sendRedirect("login.jsp?error=" + java.net.URLEncoder.encode("Please sign in to access your profile.", "UTF-8"));
        return;
    }

    User user = DaoUser.getUserByUsername(username);

    String candidateInitials = "U";
    if (user != null && user.getName() != null && !user.getName().trim().isEmpty()) {
        String[] parts = user.getName().trim().split("\\s+");
        if (parts.length >= 2) {
            candidateInitials = ("" + parts[0].charAt(0) + parts[1].charAt(0)).toUpperCase();
        } else {
            candidateInitials = ("" + parts[0].charAt(0)).toUpperCase();
        }
    } else if (username != null && !username.trim().isEmpty()) {
        candidateInitials = username.substring(0, 1).toUpperCase();
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Candidate Profile &bull; ElevateWorkforce</title>
    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <!-- Bootstrap 5.3 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <!-- Design System with Cache Buster -->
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
        /* Modern Profile Experience with Attractive Ambient Background */
        body.profile-page {
            font-family: 'Plus Jakarta Sans', system-ui, -apple-system, sans-serif;
            background: linear-gradient(135deg, rgba(15, 23, 42, 0.84) 0%, rgba(30, 27, 75, 0.88) 50%, rgba(15, 23, 42, 0.94) 100%),
                        url('<%= request.getContextPath() %>/images/profile-bg.jpg') center center / cover no-repeat fixed;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            color: #1e293b;
            position: relative;
        }

        [data-theme="dark"] .profile-card,
        html.dark-mode .profile-card {
            background: rgba(17, 24, 39, 0.95) !important;
            border-color: #1f2937 !important;
            color: #cbd5e1 !important;
            box-shadow: 0 25px 60px -15px rgba(0, 0, 0, 0.7), 0 0 0 1px rgba(255, 255, 255, 0.08) !important;
        }

        [data-theme="dark"] .profile-card .text-dark,
        html.dark-mode .profile-card .text-dark {
            color: #f8fafc !important;
        }

        [data-theme="dark"] .form-control,
        html.dark-mode .form-control {
            background-color: #1e293b !important;
            border-color: #334155 !important;
            color: #f8fafc !important;
        }

        .profile-page-wrapper {
            position: relative;
            flex: 1 0 auto;
            padding: 3.5rem 0 5rem;
            z-index: 2;
        }

        /* Ambient Glow Decorators */
        .ambient-glow-1 {
            position: absolute;
            top: 10%;
            left: 15%;
            width: 450px;
            height: 450px;
            background: radial-gradient(circle, rgba(99, 102, 241, 0.22) 0%, rgba(99, 102, 241, 0) 70%);
            border-radius: 50%;
            pointer-events: none;
            z-index: 1;
            filter: blur(40px);
        }

        .ambient-glow-2 {
            position: absolute;
            bottom: 10%;
            right: 12%;
            width: 500px;
            height: 500px;
            background: radial-gradient(circle, rgba(168, 85, 247, 0.2) 0%, rgba(168, 85, 247, 0) 70%);
            border-radius: 50%;
            pointer-events: none;
            z-index: 1;
            filter: blur(50px);
        }

        /* Top Action Buttons (Frosted Glass) */
        .glass-nav-btn {
            background: rgba(255, 255, 255, 0.18);
            backdrop-filter: blur(14px);
            -webkit-backdrop-filter: blur(14px);
            border: 1px solid rgba(255, 255, 255, 0.35);
            color: #ffffff !important;
            font-weight: 600;
            padding: 0.55rem 1.25rem;
            border-radius: 9999px;
            transition: all 0.25s ease;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.15);
        }

        .glass-nav-btn:hover {
            background: rgba(255, 255, 255, 0.95);
            color: #4338ca !important;
            border-color: #ffffff;
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.25);
        }

        .glass-nav-btn.btn-active {
            background: linear-gradient(135deg, #6366f1 0%, #8b5cf6 100%);
            border-color: rgba(255, 255, 255, 0.4);
            color: #ffffff !important;
        }

        .glass-nav-btn.btn-active:hover {
            background: linear-gradient(135deg, #4f46e5 0%, #7c3aed 100%);
            color: #ffffff !important;
        }

        /* Profile Glass Card */
        .profile-card {
            position: relative;
            background: rgba(255, 255, 255, 0.94);
            backdrop-filter: blur(24px);
            -webkit-backdrop-filter: blur(24px);
            border: 1px solid rgba(255, 255, 255, 0.8);
            border-radius: 24px;
            box-shadow: 0 25px 60px -15px rgba(0, 0, 0, 0.4), 0 0 0 1px rgba(255, 255, 255, 0.3);
            overflow: hidden;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        /* Top Accent Color Bar */
        .profile-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 6px;
            background: linear-gradient(90deg, #4f46e5 0%, #8b5cf6 50%, #ec4899 100%);
        }

        /* Avatar Circle */
        .avatar-circle {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            background: linear-gradient(135deg, #4f46e5 0%, #7c3aed 100%);
            color: #ffffff;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.85rem;
            font-weight: 800;
            box-shadow: 0 10px 25px -5px rgba(99, 102, 241, 0.5), 0 0 0 4px #ffffff;
            flex-shrink: 0;
            overflow: hidden;
            position: relative;
        }

        .avatar-circle img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            object-position: 53% 40%;
            display: block;
            transition: transform 0.3s cubic-bezier(0.16, 1, 0.3, 1);
        }

        .avatar-circle:hover img {
            transform: scale(1.08);
        }

        /* Navbar Avatar Safety */
        .user-avatar-circle {
            width: 30px !important;
            height: 30px !important;
            min-width: 30px !important;
            min-height: 30px !important;
            max-width: 30px !important;
            max-height: 30px !important;
            border-radius: 50% !important;
            overflow: hidden !important;
            display: inline-flex !important;
            align-items: center !important;
            justify-content: center !important;
            flex-shrink: 0 !important;
        }

        .user-avatar-circle img {
            width: 30px !important;
            height: 30px !important;
            min-width: 30px !important;
            min-height: 30px !important;
            max-width: 30px !important;
            max-height: 30px !important;
            border-radius: 50% !important;
            object-fit: cover !important;
            object-position: 53% 40% !important;
            display: block !important;
        }

        /* Form Controls */
        .form-label-custom {
            font-size: 0.8rem;
            font-weight: 700;
            letter-spacing: 0.04em;
            text-transform: uppercase;
            color: #475569;
            margin-bottom: 0.4rem;
            display: flex;
            align-items: center;
            gap: 0.35rem;
        }

        .input-custom {
            background-color: #f8fafc;
            border: 1.5px solid #e2e8f0;
            border-radius: 12px;
            padding: 0.65rem 1rem;
            font-size: 0.95rem;
            font-weight: 500;
            color: #0f172a;
            transition: all 0.2s ease;
        }

        .input-custom:focus {
            background-color: #ffffff;
            border-color: #6366f1;
            box-shadow: 0 0 0 4px rgba(99, 102, 241, 0.12);
            color: #0f172a;
        }

        .input-readonly {
            background-color: #f1f5f9 !important;
            border-color: #e2e8f0 !important;
            color: #64748b !important;
            cursor: not-allowed;
        }

        /* Resume Upload Area */
        .resume-drop-zone {
            background: linear-gradient(180deg, #f8fafc 0%, #f1f5f9 100%);
            border: 2px dashed #cbd5e1;
            border-radius: 16px;
            padding: 1.35rem;
            transition: all 0.25s ease;
        }

        .resume-drop-zone:hover {
            border-color: #6366f1;
            background: #faf5ff;
        }

        /* Save Button */
        .btn-save-custom {
            background: linear-gradient(135deg, #4f46e5 0%, #7c3aed 100%);
            border: none;
            color: #ffffff;
            font-weight: 700;
            font-size: 1.05rem;
            letter-spacing: 0.02em;
            border-radius: 14px;
            padding: 0.85rem 1.5rem;
            box-shadow: 0 10px 25px -5px rgba(79, 70, 229, 0.45);
            transition: all 0.25s ease;
        }

        .btn-save-custom:hover {
            background: linear-gradient(135deg, #4338ca 0%, #6d28d9 100%);
            transform: translateY(-2px);
            box-shadow: 0 14px 30px -5px rgba(79, 70, 229, 0.55);
            color: #ffffff;
        }

        .btn-save-custom:active {
            transform: translateY(0);
        }
    </style>
</head>
<body class="profile-page">

    <!-- Ambient Glowing Accents -->
    <div class="ambient-glow-1"></div>
    <div class="ambient-glow-2"></div>

    <!-- Dynamic Header -->
    <jsp:include page="header.jsp" />

    <div class="profile-page-wrapper">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-lg-8 col-md-10">
                    
                    <!-- Quick Navigation Bar -->
                    <div class="d-flex justify-content-between align-items-center mb-4 flex-wrap gap-2">
                        <a href="userdashboard.jsp" class="glass-nav-btn">
                            <i class="bi bi-arrow-left me-2"></i> Back to Dashboard
                        </a>
                        <a href="applications.jsp" class="glass-nav-btn btn-active">
                            <i class="bi bi-file-earmark-check me-2"></i> View Applications
                        </a>
                    </div>

                    <!-- Profile Management Card -->
                    <div class="profile-card p-4 p-md-5">
                        
                        <!-- Profile Header Meta -->
                        <div class="d-flex align-items-center gap-3 pb-4 mb-4 border-bottom">
                            <div class="avatar-circle">
                                <span><%= candidateInitials %></span>
                            </div>
                            <div class="flex-grow-1">
                                <div class="d-flex align-items-center gap-2 flex-wrap">
                                    <h3 class="fw-bold mb-0" style="color: #0f172a; font-size: 1.6rem;"><%= user != null ? user.getName() : "Candidate" %></h3>
                                    <span class="badge bg-primary-subtle text-primary border border-primary-subtle rounded-pill px-2.5 py-1 fw-semibold small">
                                        <i class="bi bi-patch-check-fill me-1"></i> Candidate Account
                                    </span>
                                </div>
                                <p class="text-muted mb-0 mt-1 small">
                                    <i class="bi bi-person-fill me-1 text-secondary"></i>@<%= username %> &bull; <span class="text-secondary fw-semibold">Personal Profile Settings</span>
                                </p>
                            </div>
                        </div>

                        <!-- Feedback Alerts -->
                        <% 
                            String msg = request.getParameter("msg");
                            if (msg != null && !msg.trim().isEmpty()) { 
                        %>
                            <div class="alert alert-success d-flex align-items-center gap-2 mb-4 border-0 shadow-sm rounded-3">
                                <i class="bi bi-check-circle-fill fs-5 text-success"></i>
                                <span class="fw-medium"><%= msg %></span>
                            </div>
                        <% } %>

                        <% 
                            String error = request.getParameter("error");
                            if (error != null && !error.trim().isEmpty()) { 
                        %>
                            <div class="alert alert-danger d-flex align-items-center gap-2 mb-4 border-0 shadow-sm rounded-3">
                                <i class="bi bi-exclamation-triangle-fill fs-5 text-danger"></i>
                                <span class="fw-medium"><%= error %></span>
                            </div>
                        <% } %>

                        <!-- Profile Form -->
                        <form action="doUserProfile" method="post" enctype="multipart/form-data">
                            <input type="hidden" name="id" value="<%= user != null ? user.getId() : 0 %>">

                            <div class="row g-3 mb-3">
                                <div class="col-md-6">
                                    <label class="form-label-custom">
                                        <i class="bi bi-person text-primary"></i> Full Name
                                    </label>
                                    <input type="text" name="name" value="<%= user != null && user.getName() != null ? user.getName() : "" %>" class="form-control input-custom" placeholder="e.g. John Doe" required>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label-custom">
                                        <i class="bi bi-envelope text-primary"></i> Email Address
                                    </label>
                                    <input type="email" name="email" value="<%= user != null && user.getEmail() != null ? user.getEmail() : "" %>" class="form-control input-custom" placeholder="name@example.com" required>
                                </div>
                            </div>

                            <div class="row g-3 mb-3">
                                <div class="col-md-6">
                                    <label class="form-label-custom">
                                        <i class="bi bi-shield-lock text-primary"></i> Username
                                        <span class="badge bg-secondary-subtle text-secondary ms-1 fw-normal" style="font-size: 0.68rem;">Fixed</span>
                                    </label>
                                    <input type="text" name="username" value="<%= user != null && user.getUsername() != null ? user.getUsername() : username %>" class="form-control input-custom input-readonly" readonly>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label-custom">
                                        <i class="bi bi-telephone text-primary"></i> Phone Number
                                    </label>
                                    <input type="text" name="phone" value="<%= user != null && user.getPhone() != null ? user.getPhone() : "" %>" class="form-control input-custom" placeholder="e.g. 98XXXXXXXX">
                                </div>
                            </div>

                            <div class="mb-4">
                                <label class="form-label-custom">
                                    <i class="bi bi-key text-primary"></i> Account Password
                                </label>
                                <div class="input-group">
                                    <input type="password" name="password" id="passwordInput" value="<%= user != null && user.getPassword() != null ? user.getPassword() : "" %>" class="form-control input-custom" style="border-top-right-radius: 0; border-bottom-right-radius: 0;" required>
                                    <button class="btn btn-outline-secondary" type="button" id="togglePasswordBtn" style="border-top-right-radius: 12px; border-bottom-right-radius: 12px; border-color: #e2e8f0; background: #f8fafc;">
                                        <i class="bi bi-eye" id="togglePasswordIcon"></i>
                                    </button>
                                </div>
                            </div>

                            <div class="mb-4">
                                <label class="form-label-custom mb-2">
                                    <i class="bi bi-file-earmark-arrow-up text-primary"></i> Professional Resume / CV
                                </label>
                                <div class="resume-drop-zone">
                                    <div class="d-flex align-items-center gap-3 flex-wrap mb-2">
                                        <div class="bg-white rounded-3 p-2 border shadow-sm text-primary">
                                            <i class="bi bi-file-earmark-pdf fs-3"></i>
                                        </div>
                                        <div class="flex-grow-1">
                                            <input type="file" name="resume" class="form-control input-custom py-1 mb-1" accept=".pdf,.doc,.docx">
                                            <small class="text-muted d-block" style="font-size: 0.8rem;">Supported formats: PDF, DOC, DOCX (Max 10MB)</small>
                                        </div>
                                    </div>
                                    <% if (user != null && user.getResume() != null && !user.getResume().isEmpty()) { %>
                                        <div class="mt-3 pt-3 border-top d-flex align-items-center justify-content-between flex-wrap gap-2">
                                            <div class="d-flex align-items-center gap-2 text-success small fw-semibold">
                                                <i class="bi bi-check-circle-fill"></i> Current resume attached
                                            </div>
                                            <a href="<%= user.getResume() %>" target="_blank" class="btn btn-sm btn-outline-primary px-3 rounded-pill fw-semibold">
                                                <i class="bi bi-eye me-1"></i> View Existing Resume
                                            </a>
                                        </div>
                                    <% } else { %>
                                        <div class="mt-2 text-muted small">
                                            <i class="bi bi-info-circle me-1"></i> Uploading a resume increases employer shortlisting by over 80%.
                                        </div>
                                    <% } %>
                                </div>
                            </div>

                            <div class="d-grid mt-4">
                                <button type="submit" class="btn btn-save-custom py-3">
                                    <i class="bi bi-check2-circle me-2 fs-5 align-middle"></i> Save Changes
                                </button>
                            </div>
                        </form>
                    </div>

                </div>
            </div>
        </div>
    </div>

    <!-- Dynamic Footer -->
    <jsp:include page="footer.jsp" />

    <!-- Bootstrap & Scripts -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Password toggle visibility helper
        const toggleBtn = document.getElementById('togglePasswordBtn');
        const passInput = document.getElementById('passwordInput');
        const passIcon = document.getElementById('togglePasswordIcon');
        if (toggleBtn && passInput && passIcon) {
            toggleBtn.addEventListener('click', function () {
                const isPassword = passInput.getAttribute('type') === 'password';
                passInput.setAttribute('type', isPassword ? 'text' : 'password');
                passIcon.className = isPassword ? 'bi bi-eye-slash' : 'bi bi-eye';
            });
        }
    </script>
</body>
</html>
