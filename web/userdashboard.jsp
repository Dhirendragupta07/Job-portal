<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, java.util.ArrayList, java.text.SimpleDateFormat, java.util.Date, java.text.NumberFormat, java.util.Locale" %>
<%@ page import="model.User, model.Application, model.Job, DAO.DaoUser, DAO.DaoApplication, DAO.DaoJobs" %>
<%
    // Verify session
    String username = (String) session.getAttribute("username");
    if (username == null) {
        response.sendRedirect("login.jsp?error=" + java.net.URLEncoder.encode("Please sign in to access your dashboard.", "UTF-8"));
        return;
    }

    // Fetch user details from database
    User user = DaoUser.getUserByUsername(username);
    int userId = (user != null) ? user.getId() : 0;
    if (session.getAttribute("userId") == null && userId > 0) {
        session.setAttribute("userId", userId);
    }

    String displayName = (user != null && user.getName() != null && !user.getName().trim().isEmpty()) 
                         ? user.getName() : username;
    String userInitial = (displayName.length() > 0) ? displayName.substring(0, 1).toUpperCase() : "U";

    // Fetch candidate's applications
    List<Application> applications = null;
    if (userId > 0) {
        applications = DaoApplication.getApplicationsByUser(userId);
    }
    if (applications == null) {
        applications = new ArrayList<Application>();
    }

    // Calculate metrics
    int totalApps = applications.size();
    int pendingApps = 0;
    int shortlistedApps = 0;
    int hiredApps = 0;

    for (Application app : applications) {
        String st = (app.getStatus() != null) ? app.getStatus().trim() : "Pending";
        if ("Pending".equalsIgnoreCase(st)) {
            pendingApps++;
        } else if ("Shortlisted".equalsIgnoreCase(st)) {
            shortlistedApps++;
        } else if ("Hired".equalsIgnoreCase(st)) {
            hiredApps++;
        }
    }

    // Calculate Profile Completeness
    int completionPct = 40; // Base for verified account
    if (user != null) {
        if (user.getName() != null && !user.getName().trim().isEmpty()) completionPct += 20;
        if (user.getPhone() != null && !user.getPhone().trim().isEmpty()) completionPct += 20;
        if (user.getResume() != null && !user.getResume().trim().isEmpty()) completionPct += 20;
    }
    if (completionPct > 100) completionPct = 100;

    // Fetch active platform jobs count and recommendations
    int totalPlatformJobs = 0;
    List<Job> recommendedJobs = null;
    try {
        totalPlatformJobs = DaoJobs.getJobCount(null, null, 0, null);
        recommendedJobs = DaoJobs.getJobs(0, 3, null, null, 0, null, "Newest");
    } catch (Exception ignored) {
        recommendedJobs = new ArrayList<Job>();
    }
    if (recommendedJobs == null) {
        recommendedJobs = new ArrayList<Job>();
    }

    String todayDate = new SimpleDateFormat("EEEE, MMM d").format(new Date());
    NumberFormat salaryFormat = NumberFormat.getNumberInstance(Locale.US);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Candidate Workspace &bull; ElevateWorkforce</title>
    <!-- Google Fonts: Plus Jakarta Sans -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <!-- External User Stylesheet -->
    <link rel="stylesheet" href="user-style.css?v=<%= System.currentTimeMillis() %>">
    <!-- Instant Pre-Render Theme Hydration (Eliminates white flashes) -->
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
    <!-- Embedded Design System (Guarantees zero browser caching issues) -->
    <style>
        <%@include file="user-style.css" %>
    </style>
</head>
<body>

    <!-- Mobile Drawer Overlay -->
    <div class="sidebar-overlay" id="sidebarOverlay" onclick="toggleSidebar()"></div>

    <!-- ==========================================================================
         Sidebar Navigation
         ========================================================================== -->
    <aside class="user-sidebar" id="userSidebar">
        <!-- Sidebar Brand Header -->
        <div class="sidebar-header">
            <div class="brand-badge">
                <i class="bi bi-briefcase-fill"></i>
            </div>
            <div class="brand-meta">
                <h2>ElevateWorkforce</h2>
                <span>Candidate Portal</span>
            </div>
        </div>

        <!-- Sidebar Navigation List -->
        <nav class="sidebar-nav">
            <div class="nav-section-title">Core Workspace</div>
            <a href="userdashboard.jsp" class="nav-link-item active">
                <i class="bi bi-grid-1x2-fill"></i>
                <span>Dashboard</span>
            </a>
            <a href="findajob.jsp" class="nav-link-item">
                <i class="bi bi-compass-fill"></i>
                <span>Browse Jobs</span>
                <% if (totalPlatformJobs > 0) { %>
                    <span class="nav-badge"><%= totalPlatformJobs %></span>
                <% } %>
            </a>

            <div class="nav-section-title">Candidate Space</div>
            <a href="profile.jsp" class="nav-link-item">
                <i class="bi bi-person-badge-fill"></i>
                <span>Profile &amp; Resume</span>
                <% if (user != null && (user.getResume() == null || user.getResume().trim().isEmpty())) { %>
                    <span class="nav-badge" style="background: rgba(245, 158, 11, 0.2); color: #fcd34d;">Action</span>
                <% } %>
            </a>
            <a href="applications.jsp" class="nav-link-item">
                <i class="bi bi-file-earmark-check-fill"></i>
                <span>My Applications</span>
                <% if (totalApps > 0) { %>
                    <span class="nav-badge"><%= totalApps %></span>
                <% } %>
            </a>

            <div class="nav-section-title">Platform</div>
            <a href="index.jsp" class="nav-link-item">
                <i class="bi bi-house-door-fill"></i>
                <span>Main Portal</span>
            </a>
            <a href="contact.jsp" class="nav-link-item">
                <i class="bi bi-headset"></i>
                <span>Help &amp; Support</span>
            </a>
        </nav>

        <!-- Sidebar Theme Switcher -->
        <div class="sidebar-theme-switch-wrap">
            <button type="button" class="sidebar-theme-toggle" onclick="togglePortalTheme()" title="Toggle Dark/Light Mode" aria-label="Toggle theme">
                <div class="sidebar-theme-toggle-left">
                    <i class="bi bi-moon-stars-fill theme-icon-dark"></i>
                    <i class="bi bi-sun-fill theme-icon-light"></i>
                    <span class="sidebar-theme-label">Dark Mode</span>
                </div>
                <div class="theme-pill-indicator">
                    <div class="theme-pill-knob"></div>
                </div>
            </button>
        </div>

        <!-- Sidebar Footer Profile Card -->
        <div class="sidebar-footer">
            <div class="user-profile-mini">
                <div class="user-avatar-initial" style="width: 44px; height: 44px; min-width: 44px; min-height: 44px; max-width: 44px; max-height: 44px; border-radius: 50%; overflow: hidden; flex-shrink: 0; position: relative; display: flex; align-items: center; justify-content: center; background: linear-gradient(135deg, #4f46e5 0%, #7c3aed 100%); color: #fff; font-weight: 700; font-size: 1.05rem;">
                    <span><%= userInitial %></span>
                    <div class="avatar-online-dot" title="Active Candidate"></div>
                </div>
                <div class="user-meta-text">
                    <span class="user-name-label"><%= displayName %></span>
                    <span class="user-role-label">@<%= username %></span>
                </div>
                <a href="userlogout.jsp" class="sidebar-logout-btn" title="Sign Out">
                    <i class="bi bi-box-arrow-right"></i>
                </a>
            </div>
        </div>
    </aside>

    <!-- ==========================================================================
         Main Content Area
         ========================================================================== -->
    <div class="main-wrapper">
        
        <!-- Topbar -->
        <header class="user-topbar">
            <div class="topbar-left">
                <button type="button" class="mobile-nav-toggle" onclick="toggleSidebar()" aria-label="Toggle navigation">
                    <i class="bi bi-list"></i>
                </button>
                <div class="page-title-group">
                    <h1>
                        Candidate Workspace
                        <span class="topbar-live-badge"><span class="pulse-dot"></span> Live Sync</span>
                    </h1>
                    <p>Real-time application pipeline &amp; career telemetry</p>
                </div>
            </div>

            <div class="topbar-right">
                <div class="date-pill">
                    <i class="bi bi-calendar3"></i>
                    <span><%= todayDate %></span>
                </div>
                <button type="button" class="btn-theme-toggle" id="themeToggleBtn" onclick="togglePortalTheme()" title="Switch Light / Dark Theme" aria-label="Toggle theme">
                    <i class="bi bi-moon-stars-fill theme-icon-dark"></i>
                    <i class="bi bi-sun-fill theme-icon-light"></i>
                    <span class="theme-label-text">Dark Mode</span>
                </button>
                <a href="findajob.jsp" class="btn-topbar-primary">
                    <i class="bi bi-compass-fill"></i>
                    <span>Explore Jobs</span>
                </a>
                <a href="userlogout.jsp" class="btn-topbar-logout" title="Sign Out">
                    <i class="bi bi-box-arrow-right"></i>
                    <span>Logout</span>
                </a>
            </div>
        </header>

        <!-- Page Container -->
        <main class="page-container">

            <!-- 1. Welcome Hero Banner & Completeness Meter -->
            <section class="welcome-hero-card">
                <div class="hero-content">
                    <div class="hero-role-pill">
                        <i class="bi bi-patch-check-fill text-warning"></i> Verified Candidate Workspace
                    </div>
                    <h2>Welcome back, <%= displayName %>! 👋</h2>
                    <p>
                        Track submissions in real-time, polish your candidate resume, and connect directly with verified employers across Nepal.
                    </p>
                    <div class="hero-actions">
                        <a href="findajob.jsp" class="btn-hero-white">
                            <i class="bi bi-compass-fill"></i> Browse Open Roles <i class="bi bi-arrow-right ms-1"></i>
                        </a>
                        <a href="profile.jsp" class="btn-hero-glass">
                            <i class="bi bi-person-gear"></i> Edit Profile
                        </a>
                    </div>
                </div>

                <!-- Profile Completeness Widget -->
                <div class="hero-meter-widget">
                    <div class="meter-header">
                        <span class="meter-title">
                            <i class="bi bi-shield-check text-info"></i> Profile Strength
                        </span>
                        <span class="meter-percent-chip"><%= completionPct %>% Complete</span>
                    </div>
                    <div class="progress-track">
                        <div class="progress-fill" style="width: <%= completionPct %>%;"></div>
                    </div>
                    <div class="meter-checklist">
                        <div class="meter-check-item">
                            <i class="bi bi-check-circle-fill text-success"></i>
                            <span>Account verified &bull; @<%= username %></span>
                        </div>
                        <div class="meter-check-item">
                            <% if (user != null && user.getName() != null && !user.getName().trim().isEmpty() && user.getPhone() != null && !user.getPhone().trim().isEmpty()) { %>
                                <i class="bi bi-check-circle-fill text-success"></i>
                                <span>Contact details up to date</span>
                            <% } else { %>
                                <i class="bi bi-exclamation-circle-fill text-warning"></i>
                                <span>Complete contact information</span>
                            <% } %>
                        </div>
                        <div class="meter-check-item">
                            <% if (user != null && user.getResume() != null && !user.getResume().trim().isEmpty()) { %>
                                <i class="bi bi-check-circle-fill text-success"></i>
                                <span>Resume document attached</span>
                            <% } else { %>
                                <i class="bi bi-exclamation-circle-fill text-warning"></i>
                                <span>Resume document missing</span>
                            <% } %>
                        </div>
                    </div>
                    <% if (user == null || user.getResume() == null || user.getResume().trim().isEmpty()) { %>
                        <a href="profile.jsp" class="btn-meter-action">
                            <i class="bi bi-cloud-arrow-up-fill"></i> Upload CV for +20%
                        </a>
                    <% } else { %>
                        <div class="d-inline-flex align-items-center gap-2" style="font-size: 0.8rem; font-weight: 700; color: #a7f3d0;">
                            <i class="bi bi-trophy-fill text-warning"></i> Profile primed for recruiters
                        </div>
                    <% } %>
                </div>
            </section>

            <!-- 2. Stat Cards Grid -->
            <section class="stats-grid">
                <!-- Stat 1: Total Applied -->
                <div class="stat-card">
                    <div class="stat-icon-wrapper stat-icon-primary">
                        <i class="bi bi-send-check-fill"></i>
                    </div>
                    <div class="stat-details">
                        <div class="stat-value"><%= totalApps %></div>
                        <div class="stat-label">Total Applications</div>
                        <span class="stat-micro-badge badge-trend-neutral">
                            <i class="bi bi-activity"></i> Active Pipeline
                        </span>
                    </div>
                </div>

                <!-- Stat 2: In Review -->
                <div class="stat-card">
                    <div class="stat-icon-wrapper stat-icon-warning">
                        <i class="bi bi-hourglass-split"></i>
                    </div>
                    <div class="stat-details">
                        <div class="stat-value"><%= pendingApps %></div>
                        <div class="stat-label">Under Review</div>
                        <span class="stat-micro-badge badge-trend-warning">
                            <i class="bi bi-clock-history"></i> In Screening
                        </span>
                    </div>
                </div>

                <!-- Stat 3: Shortlisted -->
                <div class="stat-card">
                    <div class="stat-icon-wrapper stat-icon-success">
                        <i class="bi bi-award-fill"></i>
                    </div>
                    <div class="stat-details">
                        <div class="stat-value"><%= shortlistedApps %></div>
                        <div class="stat-label">Shortlisted</div>
                        <span class="stat-micro-badge badge-trend-success">
                            <i class="bi bi-stars"></i> Interview Qualified
                        </span>
                    </div>
                </div>

                <!-- Stat 4: Active Openings -->
                <div class="stat-card">
                    <div class="stat-icon-wrapper stat-icon-info">
                        <i class="bi bi-compass-fill"></i>
                    </div>
                    <div class="stat-details">
                        <div class="stat-value"><%= totalPlatformJobs %></div>
                        <div class="stat-label">Live Platform Jobs</div>
                        <span class="stat-micro-badge badge-trend-info">
                            <i class="bi bi-broadcast"></i> Updated Today
                        </span>
                    </div>
                </div>
            </section>

            <!-- 3. Bento Action Hub (Upgraded Core Modules) -->
            <section>
                <div class="section-header-wrap">
                    <h2 class="section-title">
                        <i class="bi bi-grid-fill text-primary"></i>
                        Candidate Action Center
                    </h2>
                    <span class="text-muted" style="font-size: 0.85rem;">Essential management modules</span>
                </div>

                <div class="action-hub-grid">
                    <!-- Hub Card 1: Profile & Resume -->
                    <div class="hub-card">
                        <div>
                            <div class="hub-card-header">
                                <div class="hub-icon" style="background: #eef2ff; color: #4f46e5;">
                                    <i class="bi bi-person-lines-fill"></i>
                                </div>
                                <div class="hub-title-group">
                                    <h3>Profile &amp; Resume</h3>
                                    <span>Personal &amp; Career Details</span>
                                </div>
                            </div>
                            <p class="hub-description">
                                Keep your resume document, contact details, and password up to date for hiring managers.
                            </p>
                        </div>
                        <div>
                            <div class="hub-meta-info">
                                <span class="text-muted">Resume Document:</span>
                                <% if (user != null && user.getResume() != null && !user.getResume().trim().isEmpty()) { %>
                                    <span style="color: #059669; font-weight: 700;">
                                        <i class="bi bi-file-earmark-pdf-fill me-1"></i> Attached
                                    </span>
                                <% } else { %>
                                    <span style="color: #d97706; font-weight: 700;">
                                        <i class="bi bi-exclamation-circle-fill me-1"></i> Not Uploaded
                                    </span>
                                <% } %>
                            </div>
                            <a href="profile.jsp" class="hub-btn hub-btn-primary">
                                <i class="bi bi-pencil-square"></i> Manage Profile &amp; CV
                            </a>
                        </div>
                    </div>

                    <!-- Hub Card 2: Applications Tracker -->
                    <div class="hub-card">
                        <div>
                            <div class="hub-card-header">
                                <div class="hub-icon" style="background: #ecfdf5; color: #10b981;">
                                    <i class="bi bi-file-earmark-text-fill"></i>
                                </div>
                                <div class="hub-title-group">
                                    <h3>My Applications</h3>
                                    <span>Submissions &amp; Status</span>
                                </div>
                            </div>
                            <p class="hub-description">
                                Monitor real-time progress of each job application, review employer notes, and withdraw submissions.
                            </p>
                        </div>
                        <div>
                            <div class="hub-meta-info">
                                <span class="text-muted">Active Applications:</span>
                                <span style="font-weight: 800; color: var(--text-title);"><%= totalApps %> Submissions</span>
                            </div>
                            <a href="applications.jsp" class="hub-btn hub-btn-outline">
                                <i class="bi bi-card-checklist"></i> View Full Tracker
                            </a>
                        </div>
                    </div>

                    <!-- Hub Card 3: Explore Openings -->
                    <div class="hub-card">
                        <div>
                            <div class="hub-card-header">
                                <div class="hub-icon" style="background: #f0f9ff; color: #0ea5e9;">
                                    <i class="bi bi-search"></i>
                                </div>
                                <div class="hub-title-group">
                                    <h3>Explore New Roles</h3>
                                    <span>Verified Opportunities</span>
                                </div>
                            </div>
                            <p class="hub-description">
                                Discover remote, full-time, engineering, marketing, and finance careers with instant 1-click apply.
                            </p>
                        </div>
                        <div>
                            <div class="hub-meta-info">
                                <span class="text-muted">Available Positions:</span>
                                <span style="font-weight: 800; color: #0284c7;"><%= totalPlatformJobs %> Jobs</span>
                            </div>
                            <a href="findajob.jsp" class="hub-btn hub-btn-outline">
                                <i class="bi bi-arrow-right-circle"></i> Search Job Listings
                            </a>
                        </div>
                    </div>
                </div>
            </section>

            <!-- 4. Recent Applications Activity Table -->
            <section>
                <div class="table-card">
                    <div class="table-card-header">
                        <div class="section-title">
                            <i class="bi bi-clock-history text-primary"></i>
                            Recent Applications
                        </div>
                        <a href="applications.jsp" class="section-link">
                            View All Tracker <i class="bi bi-arrow-right"></i>
                        </a>
                    </div>

                    <% if (applications == null || applications.isEmpty()) { %>
                        <div class="empty-state-box">
                            <div class="empty-icon">
                                <i class="bi bi-inbox"></i>
                            </div>
                            <h4>No Applications Yet</h4>
                            <p>You haven't submitted any job applications. Start exploring verified roles across top companies.</p>
                            <a href="findajob.jsp" class="btn-topbar-primary" style="display: inline-flex;">
                                <i class="bi bi-compass-fill"></i> Discover Jobs Now
                            </a>
                        </div>
                    <% } else { %>
                        <div class="table-responsive">
                            <table class="modern-table">
                                <thead>
                                    <tr>
                                        <th>#</th>
                                        <th>Role &amp; Company</th>
                                        <th>Date Applied</th>
                                        <th>Review Status</th>
                                        <th style="text-align: right;">Action</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <%
                                        int maxRecent = Math.min(applications.size(), 4);
                                        for (int i = 0; i < maxRecent; i++) {
                                            Application app = applications.get(i);
                                            String stStr = (app.getStatus() != null) ? app.getStatus().trim() : "Pending";
                                            String pillClass = "status-pending";
                                            if ("Shortlisted".equalsIgnoreCase(stStr)) pillClass = "status-shortlisted";
                                            else if ("Hired".equalsIgnoreCase(stStr)) pillClass = "status-hired";
                                            else if ("Rejected".equalsIgnoreCase(stStr)) pillClass = "status-rejected";
                                    %>
                                    <tr>
                                        <td style="color: var(--text-muted); font-weight: 700;">#<%= i + 1 %></td>
                                        <td>
                                            <span class="table-job-title"><%= app.getJobtitle() %></span>
                                            <span class="table-company">
                                                <i class="bi bi-building"></i> <%= app.getCompany() %>
                                            </span>
                                        </td>
                                        <td style="color: var(--text-muted);">
                                            <i class="bi bi-calendar3 me-1"></i> <%= app.getApplieddate() %>
                                        </td>
                                        <td>
                                            <select class="status-select-pill-dash status-<%= stStr.toLowerCase() %>" 
                                                    onchange="updateDashboardStatus('<%= app.getId() %>', this)"
                                                    title="Change Application Review Status">
                                                <option value="Pending" <%= "Pending".equalsIgnoreCase(stStr) ? "selected" : "" %>>⏳ Pending</option>
                                                <option value="Shortlisted" <%= "Shortlisted".equalsIgnoreCase(stStr) ? "selected" : "" %>>✨ Shortlisted</option>
                                                <option value="Hired" <%= "Hired".equalsIgnoreCase(stStr) ? "selected" : "" %>>🏆 Hired</option>
                                                <option value="Rejected" <%= "Rejected".equalsIgnoreCase(stStr) ? "selected" : "" %>>❌ Rejected</option>
                                            </select>
                                        </td>
                                        <td style="text-align: right;">
                                            <a href="applications.jsp" class="btn-rec-apply" style="font-size: 0.78rem;">
                                                Details <i class="bi bi-arrow-right ms-1"></i>
                                            </a>
                                        </td>
                                    </tr>
                                    <% } %>
                                </tbody>
                            </table>
                        </div>
                    <% } %>
                </div>
            </section>

            <!-- 5. Curated Recommended Openings -->
            <% if (!recommendedJobs.isEmpty()) { %>
            <section>
                <div class="section-header-wrap">
                    <h2 class="section-title">
                        <i class="bi bi-stars text-warning"></i>
                        Recommended Opportunities
                    </h2>
                    <a href="findajob.jsp" class="section-link">
                        Explore All <%= totalPlatformJobs %> Jobs <i class="bi bi-arrow-right"></i>
                    </a>
                </div>

                <div class="recommended-grid">
                    <% for (Job rj : recommendedJobs) { %>
                    <div class="rec-job-card">
                        <div>
                            <div class="rec-badge-row">
                                <span class="rec-company-tag">
                                    <i class="bi bi-building"></i> <%= rj.getCompany() %>
                                </span>
                                <span class="rec-type-tag"><%= rj.getType() %></span>
                            </div>
                            <h3 class="rec-title"><%= rj.getTitle() %></h3>
                            <div class="rec-meta-row">
                                <span><i class="bi bi-geo-alt"></i> <%= rj.getLocation() %></span>
                            </div>
                        </div>

                        <div class="rec-footer">
                            <div class="rec-salary">
                                NPR <%= salaryFormat.format(rj.getSalary()) %>
                                <small>/ mo</small>
                            </div>
                            <a href="apply.jsp?jobId=<%= rj.getId() %>" class="btn-rec-apply">
                                Apply Now <i class="bi bi-send-fill ms-1"></i>
                            </a>
                        </div>
                    </div>
                    <% } %>
                </div>
            </section>
            <% } %>

        </main>
    </div>

    <!-- Mobile Navigation Drawer Toggle Script -->
    <script>
        function toggleSidebar() {
            var sidebar = document.getElementById('userSidebar');
            var overlay = document.getElementById('sidebarOverlay');
            if (sidebar) {
                sidebar.classList.toggle('open');
            }
            if (overlay) {
                overlay.classList.toggle('active');
            }
        }

        function updateDashboardStatus(appId, selectElem) {
            var newStatus = selectElem.value;
            selectElem.className = 'status-select-pill-dash status-' + newStatus.toLowerCase();
            selectElem.style.opacity = '0.6';

            fetch('updateApplicationStatus.jsp?id=' + encodeURIComponent(appId) + '&status=' + encodeURIComponent(newStatus), {
                method: 'POST',
                headers: {
                    'X-Requested-With': 'XMLHttpRequest',
                    'Accept': 'application/json'
                }
            })
            .then(function(res) { return res.json(); })
            .then(function(data) {
                selectElem.style.opacity = '1';
            })
            .catch(function(err) {
                selectElem.style.opacity = '1';
            });
        }
    </script>
</body>
</html>
