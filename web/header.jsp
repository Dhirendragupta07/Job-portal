<%@page pageEncoding="UTF-8"%>
<%
    String currentPage = request.getRequestURI();
    String ctxPath = request.getContextPath();
    boolean isHome = (currentPage.endsWith("index.jsp") || currentPage.equals(ctxPath + "/") || currentPage.equals(ctxPath));
    boolean isFindJob = currentPage.endsWith("findajob.jsp");
    boolean isContact = currentPage.endsWith("contact.jsp");
    
    Object userObj = session.getAttribute("username");
    boolean loggedIn = (userObj != null);
%>

<!-- Bootstrap Icons -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<!-- Custom Modern Stylesheet with Cache Buster -->
<link rel="stylesheet" href="<%= ctxPath %>/modern-home.css?v=<%= System.currentTimeMillis() %>">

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
<script src="<%= ctxPath %>/theme.js" defer></script>

<style>
/* Embedded robust avatar constraints for header (immune to CSS caching) */
.user-avatar-circle {
    width: 30px !important;
    height: 30px !important;
    min-width: 30px !important;
    min-height: 30px !important;
    max-width: 30px !important;
    max-height: 30px !important;
    border-radius: 50% !important;
    background: linear-gradient(135deg, #4f46e5 0%, #7c3aed 100%) !important;
    color: #fff !important;
    font-size: 0.8rem !important;
    font-weight: 700 !important;
    display: inline-flex !important;
    align-items: center !important;
    justify-content: center !important;
    overflow: hidden !important;
    flex-shrink: 0 !important;
    position: relative !important;
    vertical-align: middle !important;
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

.user-pill-btn {
    display: inline-flex !important;
    align-items: center !important;
    gap: 8px !important;
}
</style>

<nav class="navbar navbar-expand-lg modern-navbar sticky-top py-2">
    <div class="container">
        <a class="brand-wrapper" href="<%= ctxPath %>/index.jsp">
            <img src="<%= ctxPath %>/images/logo.png" alt="Elevate Workforce Logo" class="brand-logo-img">
            <div>
                <span class="brand-title">Elevate<span style="color: #7c3aed;">Workforce</span></span>
                <span class="brand-subtitle">Solutions &bull; Nepal</span>
            </div>
        </a>

        <button class="navbar-toggler border-0 shadow-none p-2" type="button" data-bs-toggle="collapse" data-bs-target="#navbarContent" aria-controls="navbarContent" aria-expanded="false" aria-label="Toggle navigation">
            <i class="bi bi-list fs-2 text-dark"></i>
        </button>

        <div class="collapse navbar-collapse" id="navbarContent">
            <ul class="navbar-nav mx-auto mb-2 mb-lg-0 align-items-lg-center gap-lg-1">
                <li class="nav-item">
                    <a class="nav-link nav-link-custom <%= isHome ? "active" : "" %>" href="<%= ctxPath %>/index.jsp">
                        <i class="bi bi-house-door me-1"></i> Home
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link nav-link-custom <%= isFindJob ? "active" : "" %>" href="<%= ctxPath %>/findajob.jsp">
                        <i class="bi bi-briefcase me-1"></i> Browse Jobs
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link nav-link-custom <%= isContact ? "active" : "" %>" href="<%= ctxPath %>/contact.jsp">
                        <i class="bi bi-chat-dots me-1"></i> Contact Us
                    </a>
                </li>
            </ul>

            <div class="d-flex align-items-center gap-2 mt-3 mt-lg-0">
                <!-- Theme Toggle Button -->
                <button type="button" class="btn-header-theme-toggle" id="headerThemeToggle" onclick="togglePortalTheme()" title="Switch Light / Dark Theme" aria-label="Toggle theme">
                    <i class="bi bi-moon-stars-fill theme-icon-dark"></i>
                    <i class="bi bi-sun-fill theme-icon-light"></i>
                    <span class="theme-toggle-text d-none d-sm-inline">Dark</span>
                </button>

                <% if (!loggedIn) { %>
                    <a href="<%= ctxPath %>/login.jsp" class="btn-nav-login">
                        <i class="bi bi-box-arrow-in-right"></i> Sign In
                    </a>
                    <a href="<%= ctxPath %>/register.jsp" class="btn-nav-register">
                        <i class="bi bi-person-plus-fill"></i> Get Started
                    </a>
                <% } else { 
                    String uname = userObj.toString();
                    String initial = (uname.length() > 0) ? uname.substring(0, 1).toUpperCase() : "U";
                %>
                    <div class="dropdown">
                        <button class="btn user-pill-btn dropdown-toggle" type="button" data-bs-toggle="dropdown" aria-expanded="false" style="display: inline-flex; align-items: center; gap: 8px;">
                            <span class="user-avatar-circle" style="width: 30px; height: 30px; min-width: 30px; min-height: 30px; max-width: 30px; max-height: 30px; border-radius: 50%; overflow: hidden; display: inline-flex; align-items: center; justify-content: center; flex-shrink: 0; background: linear-gradient(135deg, #4f46e5 0%, #7c3aed 100%); color: #fff; font-size: 0.8rem; font-weight: 700;">
                                <%= initial %>
                            </span>
                            <span class="fw-semibold"><%= uname %></span>
                        </button>
                        <ul class="dropdown-menu dropdown-menu-end shadow-lg border-0 rounded-3 p-2 mt-2">
                            <li class="px-3 py-2 border-bottom mb-1">
                                <small class="text-muted d-block">Signed in as</small>
                                <strong class="text-dark"><%= uname %></strong>
                            </li>
                            <li><a class="dropdown-item rounded-2 py-2" href="<%= ctxPath %>/userdashboard.jsp"><i class="bi bi-speedometer2 me-2 text-primary"></i> Dashboard</a></li>
                            <li><a class="dropdown-item rounded-2 py-2" href="<%= ctxPath %>/profile.jsp"><i class="bi bi-person-circle me-2 text-primary"></i> My Profile</a></li>
                            <li><a class="dropdown-item rounded-2 py-2" href="<%= ctxPath %>/applications.jsp"><i class="bi bi-file-earmark-check me-2 text-primary"></i> Applications</a></li>
                            <li><button type="button" class="dropdown-item rounded-2 py-2 d-flex align-items-center justify-content-between" onclick="togglePortalTheme()" style="background:none; border:none; width:100%; text-align:left;"><span class="d-flex align-items-center"><i class="bi bi-circle-half me-2 text-primary"></i> Appearance</span> <small class="theme-toggle-text text-muted">Theme</small></button></li>
                            <li><hr class="dropdown-divider my-1"></li>
                            <li><a class="dropdown-item rounded-2 py-2 text-danger" href="<%= ctxPath %>/userlogout.jsp"><i class="bi bi-box-arrow-right me-2"></i> Log Out</a></li>
                        </ul>
                    </div>
                <% } %>
            </div>
        </div>
    </div>
</nav>
