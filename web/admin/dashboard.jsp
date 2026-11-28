<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, dbHelper.MyConnect, model.Job, java.util.List, java.util.ArrayList, java.text.NumberFormat, java.util.Locale, DAO.DaoInquiry" %>
<%
    String username = (String) session.getAttribute("un");
    if (username == null) {
        username = (String) session.getAttribute("username");
    }
    if (username == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    int totalJobs = 0;
    int totalApplications = 0;
    int fullTimeJobs = 0;
    int remoteJobs = 0;
    int totalInquiries = 0;
    int newInquiries = 0;
    List<Job> recentJobs = new ArrayList<Job>();
    
    try {
        totalInquiries = DaoInquiry.getTotalInquiriesCount();
        newInquiries = DaoInquiry.getNewInquiriesCount();
    } catch (Exception ignored) {}
    
    Connection conn = null;
    Statement st = null;
    ResultSet rsJobs = null;
    ResultSet rsApps = null;
    ResultSet rsFt = null;
    ResultSet rsRem = null;
    ResultSet rsRecent = null;
    
    try {
        conn = MyConnect.connectDatab();
        if (conn != null) {
            st = conn.createStatement();
            
            // Total jobs
            try {
                rsJobs = st.executeQuery("SELECT COUNT(*) AS total FROM jobs");
                if (rsJobs.next()) {
                    totalJobs = rsJobs.getInt("total");
                }
            } catch (Exception ignored) {}
            
            // Total applications
            try {
                rsApps = st.executeQuery("SELECT COUNT(*) AS total FROM applications");
                if (rsApps.next()) {
                    totalApplications = rsApps.getInt("total");
                }
            } catch (Exception ignored) {}
            
            // Full time count
            try {
                rsFt = st.executeQuery("SELECT COUNT(*) AS total FROM jobs WHERE type = 'Full-time'");
                if (rsFt.next()) {
                    fullTimeJobs = rsFt.getInt("total");
                }
            } catch (Exception ignored) {}

            // Remote count
            try {
                rsRem = st.executeQuery("SELECT COUNT(*) AS total FROM jobs WHERE type = 'Remote'");
                if (rsRem.next()) {
                    remoteJobs = rsRem.getInt("total");
                }
            } catch (Exception ignored) {}

            // Query 5 recent jobs
            try {
                rsRecent = st.executeQuery("SELECT * FROM jobs ORDER BY id DESC LIMIT 5");
                while (rsRecent != null && rsRecent.next()) {
                    Job j = new Job();
                    j.setId(rsRecent.getInt("id"));
                    j.setTitle(rsRecent.getString("title"));
                    j.setCompany(rsRecent.getString("company"));
                    j.setLocation(rsRecent.getString("location"));
                    j.setSalary(rsRecent.getDouble("salary"));
                    j.setDescription(rsRecent.getString("description"));
                    j.setType(rsRecent.getString("type"));
                    recentJobs.add(j);
                }
            } catch (Exception ignored) {}
        }
    } catch (Exception e) {
        // Fallback gracefully if DB not responding
    } finally {
        if (rsJobs != null) try { rsJobs.close(); } catch (Exception ignored) {}
        if (rsApps != null) try { rsApps.close(); } catch (Exception ignored) {}
        if (rsFt != null) try { rsFt.close(); } catch (Exception ignored) {}
        if (rsRem != null) try { rsRem.close(); } catch (Exception ignored) {}
        if (rsRecent != null) try { rsRecent.close(); } catch (Exception ignored) {}
        if (st != null) try { st.close(); } catch (Exception ignored) {}
        if (conn != null) try { conn.close(); } catch (Exception ignored) {}
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ElevateWorkforce &bull; Admin Command Center</title>
    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <!-- Admin Design System Cache-Busted Link -->
    <link rel="stylesheet" href="<%= request.getContextPath() %>/admin/admin-style.css?v=<%= System.currentTimeMillis() %>">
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
    <!-- Embedded Admin Design System (Guaranteed instant rendering & zero cache issues) -->
    <style>
        <%@include file="admin-style.css" %>
    </style>
</head>
<body>

    <!-- Sidebar Navigation -->
    <aside class="admin-sidebar" id="adminSidebar">
        <div class="sidebar-header">
            <div class="brand-badge-icon">
                <i class="bi bi-briefcase-fill"></i>
            </div>
            <div class="brand-info">
                <h2>ElevateWorkforce</h2>
                <span>Admin Suite</span>
            </div>
        </div>

        <nav class="sidebar-nav">
            <div class="nav-section-title">Core Management</div>
            <a href="dashboard.jsp" class="nav-link-item active">
                <i class="bi bi-grid-1x2-fill"></i>
                <span>Dashboard</span>
            </a>
            <a href="addnewjob.jsp" class="nav-link-item">
                <i class="bi bi-plus-circle-fill"></i>
                <span>Post New Job</span>
            </a>
            <a href="viewalljobs.jsp" class="nav-link-item">
                <i class="bi bi-card-checklist"></i>
                <span>All Job Listings</span>
                <span class="nav-counter"><%= totalJobs %></span>
            </a>
            <a href="inquiries.jsp" class="nav-link-item">
                <i class="bi bi-envelope-paper-fill"></i>
                <span>Inquiries &amp; Messages</span>
                <% if (newInquiries > 0) { %>
                    <span class="nav-counter" style="background: #ef4444; color: #fff;"><%= newInquiries %> New</span>
                <% } else if (totalInquiries > 0) { %>
                    <span class="nav-counter"><%= totalInquiries %></span>
                <% } %>
            </a>
            <a href="updatejob.jsp" class="nav-link-item">
                <i class="bi bi-pencil-square"></i>
                <span>Modify Listings</span>
            </a>
            <a href="deletejob.jsp" class="nav-link-item">
                <i class="bi bi-trash3-fill"></i>
                <span>Prune Postings</span>
            </a>

            <div class="nav-section-title">Quick Portals</div>
            <a href="<%= request.getContextPath() %>/findajob.jsp" class="nav-link-item" target="_blank">
                <i class="bi bi-box-arrow-up-right"></i>
                <span>Live Job Board</span>
            </a>
            <a href="<%= request.getContextPath() %>/index.jsp" class="nav-link-item" target="_blank">
                <i class="bi bi-globe2"></i>
                <span>Public Website</span>
            </a>
        </nav>

        <div class="sidebar-footer">
            <div class="admin-profile-card">
                <div class="admin-avatar">
                    <%= username.length() > 0 ? username.substring(0, 1).toUpperCase() : "A" %>
                </div>
                <div class="admin-user-details">
                    <div class="admin-name"><%= username %></div>
                    <div class="admin-role"><span class="status-dot"></span> Administrator</div>
                </div>
                <a href="logout.jsp" title="Sign Out" style="color: #94a3b8; font-size: 16px; margin-left: auto;">
                    <i class="bi bi-box-arrow-right"></i>
                </a>
            </div>
        </div>
    </aside>

    <!-- Main Workspace -->
    <main class="admin-main">
        <!-- Top Navbar -->
        <header class="admin-topbar">
            <div class="topbar-left">
                <div>
                    <h1 class="topbar-title">Admin Dashboard</h1>
                    <span class="topbar-subtitle">System Overview &bull; Elevate Workforce Nepal</span>
                </div>
            </div>

            <div class="topbar-actions">
                <button type="button" class="btn-theme-toggle" id="themeToggleBtn" onclick="togglePortalTheme()" title="Switch Light / Dark Theme" aria-label="Toggle theme">
                    <i class="bi bi-moon-stars-fill theme-icon-dark"></i>
                    <i class="bi bi-sun-fill theme-icon-light"></i>
                    <span class="theme-label-text">Dark Mode</span>
                </button>
                <a href="<%= request.getContextPath() %>/findajob.jsp" target="_blank" class="live-site-pill">
                    <i class="bi bi-eye"></i> View Live Board
                </a>
                <a href="logout.jsp" class="btn-logout">
                    <i class="bi bi-power"></i> Logout
                </a>
            </div>
        </header>

        <!-- Container -->
        <div class="admin-container">
            
            <% 
                String dashboardMsg = request.getParameter("msg");
                String dashboardErr = request.getParameter("error");
                if ("added".equals(dashboardMsg)) { 
            %>
                <div class="alert-banner success" style="background: #ecfdf5; border: 1px solid #10b981; color: #065f46; padding: 14px 20px; border-radius: var(--radius-md); margin-bottom: 24px; display: flex; align-items: center; gap: 12px;">
                    <i class="bi bi-check-circle-fill" style="color: #10b981; font-size: 18px;"></i>
                    <span style="font-weight: 600;">Job successfully published to the live job board!</span>
                </div>
            <% } else if ("updated".equals(dashboardMsg)) { %>
                <div class="alert-banner success" style="background: #ecfdf5; border: 1px solid #10b981; color: #065f46; padding: 14px 20px; border-radius: var(--radius-md); margin-bottom: 24px; display: flex; align-items: center; gap: 12px;">
                    <i class="bi bi-check-circle-fill" style="color: #10b981; font-size: 18px;"></i>
                    <span style="font-weight: 600;">Job listing details updated successfully!</span>
                </div>
            <% } else if ("deleted".equals(dashboardMsg)) { %>
                <div class="alert-banner success" style="background: #ecfdf5; border: 1px solid #10b981; color: #065f46; padding: 14px 20px; border-radius: var(--radius-md); margin-bottom: 24px; display: flex; align-items: center; gap: 12px;">
                    <i class="bi bi-check-circle-fill" style="color: #10b981; font-size: 18px;"></i>
                    <span style="font-weight: 600;">Job listing decommissioned successfully.</span>
                </div>
            <% } else if (dashboardErr != null) { %>
                <div class="alert-banner error" style="background: #fef2f2; border: 1px solid #ef4444; color: #991b1b; padding: 14px 20px; border-radius: var(--radius-md); margin-bottom: 24px; display: flex; align-items: center; gap: 12px;">
                    <i class="bi bi-exclamation-triangle-fill" style="color: #ef4444; font-size: 18px;"></i>
                    <span style="font-weight: 600;">Action notice: <%= dashboardErr %></span>
                </div>
            <% } %>

            <!-- Welcome Hero Banner -->
            <div class="welcome-banner">
                <div class="welcome-text">
                    <h1>Welcome back, <%= username %>! 👋</h1>
                    <p>Manage verified employment listings across Nepal, monitor candidates, and adjust active positions seamlessly from your admin control center.</p>
                </div>
                <div class="welcome-quick-cta">
                    <a href="addnewjob.jsp" class="btn-primary">
                        <i class="bi bi-plus-lg"></i> Post New Job
                    </a>
                </div>
            </div>

            <!-- KPI Metric Stat Cards -->
            <div class="stats-grid">
                <div class="stat-card">
                    <div class="stat-meta">
                        <h4>Total Active Jobs</h4>
                        <div class="stat-value"><%= totalJobs %></div>
                        <span class="stat-badge success"><i class="bi bi-arrow-up-short"></i> Live on Portal</span>
                    </div>
                    <div class="stat-icon primary">
                        <i class="bi bi-briefcase"></i>
                    </div>
                </div>

                <div class="stat-card">
                    <div class="stat-meta">
                        <h4>Applications</h4>
                        <div class="stat-value"><%= totalApplications %></div>
                        <span class="stat-badge info"><i class="bi bi-person-lines-fill"></i> Candidate Submissions</span>
                    </div>
                    <div class="stat-icon info">
                        <i class="bi bi-people"></i>
                    </div>
                </div>

                <div class="stat-card">
                    <div class="stat-meta">
                        <h4>Full-Time Roles</h4>
                        <div class="stat-value"><%= fullTimeJobs %></div>
                        <span class="stat-badge success"><i class="bi bi-check2-circle"></i> Permanent</span>
                    </div>
                    <div class="stat-icon success">
                        <i class="bi bi-building-check"></i>
                    </div>
                </div>

                <div class="stat-card">
                    <div class="stat-meta">
                        <h4>Remote Openings</h4>
                        <div class="stat-value"><%= remoteJobs %></div>
                        <span class="stat-badge info"><i class="bi bi-laptop"></i> Flexible Work</span>
                    </div>
                    <div class="stat-icon warning">
                        <i class="bi bi-globe"></i>
                    </div>
                </div>

                <div class="stat-card">
                    <div class="stat-meta">
                        <h4>Contact Inquiries</h4>
                        <div class="stat-value"><%= totalInquiries %></div>
                        <% if (newInquiries > 0) { %>
                            <span class="stat-badge error" style="background: #fee2e2; color: #dc2626;"><i class="bi bi-envelope-exclamation-fill"></i> <%= newInquiries %> New</span>
                        <% } else { %>
                            <span class="stat-badge success"><i class="bi bi-check2-all"></i> All Handled</span>
                        <% } %>
                    </div>
                    <div class="stat-icon primary" style="background: #f5f3ff; color: #7c3aed;">
                        <i class="bi bi-chat-left-text-fill"></i>
                    </div>
                </div>
            </div>

            <!-- Quick Action Grid -->
            <div class="section-header">
                <h3><i class="bi bi-lightning-charge-fill"></i> Quick Management Actions</h3>
            </div>

            <div class="action-grid">
                <a href="addnewjob.jsp" class="action-card card-add">
                    <div class="action-card-icon">
                        <i class="bi bi-file-earmark-plus"></i>
                    </div>
                    <h3>Add New Job</h3>
                    <p>Create and publish a verified job listing with compensation, terms, and requirements.</p>
                    <div class="action-card-footer">
                        <span class="action-link">Create Opening <i class="bi bi-arrow-right"></i></span>
                    </div>
                </a>

                <a href="viewalljobs.jsp" class="action-card card-view">
                    <div class="action-card-icon">
                        <i class="bi bi-table"></i>
                    </div>
                    <h3>View All Jobs</h3>
                    <p>Inspect, filter, search, and audit all <%= totalJobs %> available positions in the database.</p>
                    <div class="action-card-footer">
                        <span class="action-link">Open Explorer <i class="bi bi-arrow-right"></i></span>
                    </div>
                </a>

                <a href="updatejob.jsp" class="action-card card-update">
                    <div class="action-card-icon">
                        <i class="bi bi-pencil-square"></i>
                    </div>
                    <h3>Update Job</h3>
                    <p>Modify descriptions, update salary structures, company data, or role classifications.</p>
                    <div class="action-card-footer">
                        <span class="action-link">Edit Postings <i class="bi bi-arrow-right"></i></span>
                    </div>
                </a>

                <a href="deletejob.jsp" class="action-card card-delete">
                    <div class="action-card-icon">
                        <i class="bi bi-trash3"></i>
                    </div>
                    <h3>Delete Job</h3>
                    <p>Safely decommission expired or filled positions with instant verification checks.</p>
                    <div class="action-card-footer">
                        <span class="action-link">Remove Listings <i class="bi bi-arrow-right"></i></span>
                    </div>
                </a>

                <a href="inquiries.jsp" class="action-card" style="border-top: 4px solid #7c3aed;">
                    <div class="action-card-icon" style="background: #f5f3ff; color: #7c3aed;">
                        <i class="bi bi-envelope-open-heart"></i>
                    </div>
                    <h3>Contact Inquiries</h3>
                    <p>Review and reply to direct messages sent by candidates and prospective employers.</p>
                    <div class="action-card-footer">
                        <span class="action-link" style="color: #7c3aed;">Manage Messages <i class="bi bi-arrow-right"></i></span>
                    </div>
                </a>
            </div>

            <!-- Recent Listings Section -->
            <div class="section-header">
                <h3><i class="bi bi-clock-history"></i> Recent Job Postings</h3>
                <a href="viewalljobs.jsp" class="btn-secondary" style="padding: 6px 14px; font-size: 13px;">
                    View All (<%= totalJobs %>) <i class="bi bi-chevron-right"></i>
                </a>
            </div>

            <div class="table-card">
                <div class="table-responsive">
                    <table class="custom-table">
                        <thead>
                            <tr>
                                <th>Job Title</th>
                                <th>Company</th>
                                <th>Location</th>
                                <th>Type</th>
                                <th>Salary (NPR)</th>
                                <th style="text-align: right;">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                if (!recentJobs.isEmpty()) {
                                    for (Job j : recentJobs) {
                                        int jId = j.getId();
                                        String jTitle = j.getTitle() != null ? j.getTitle() : "Untitled";
                                        String jComp = j.getCompany() != null ? j.getCompany() : "Company";
                                        String jLoc = j.getLocation() != null ? j.getLocation() : "Location N/A";
                                        double jSal = j.getSalary();
                                        String jType = j.getType();
                                        if (jType == null || jType.isEmpty()) jType = "Full-time";
                                        
                                        String badgeClass = "full-time";
                                        if ("Part-time".equalsIgnoreCase(jType)) badgeClass = "part-time";
                                        else if ("Internship".equalsIgnoreCase(jType)) badgeClass = "internship";
                                        else if ("Remote".equalsIgnoreCase(jType)) badgeClass = "remote";
                            %>
                            <tr>
                                <td>
                                    <strong><%= jTitle %></strong>
                                    <div style="font-size: 12px; color: var(--text-muted);">ID: #<%= jId %></div>
                                </td>
                                <td>
                                    <div class="company-cell">
                                        <div class="company-avatar">
                                            <%= jComp.length() > 0 ? jComp.substring(0, 1).toUpperCase() : "C" %>
                                        </div>
                                        <span><%= jComp %></span>
                                    </div>
                                </td>
                                <td><i class="bi bi-geo-alt text-muted me-1"></i><%= jLoc %></td>
                                <td>
                                    <span class="badge-type <%= badgeClass %>">
                                        <%= jType %>
                                    </span>
                                </td>
                                <td>
                                    <span class="salary-tag">
                                        <% if (jSal > 0) { %>
                                            Rs. <%= NumberFormat.getNumberInstance(Locale.US).format((long)jSal) %>
                                        <% } else { %>
                                            Negotiable
                                        <% } %>
                                    </span>
                                </td>
                                <td style="text-align: right;">
                                    <div class="table-actions" style="justify-content: flex-end;">
                                        <a href="updatejob.jsp?id=<%= jId %>" class="btn-icon" title="Edit Job">
                                            <i class="bi bi-pencil"></i>
                                        </a>
                                        <a href="deletejob.jsp?id=<%= jId %>" class="btn-icon danger" title="Delete Job">
                                            <i class="bi bi-trash"></i>
                                        </a>
                                    </div>
                                </td>
                            </tr>
                            <%
                                    }
                                } else {
                            %>
                            <tr>
                                <td colspan="6" style="text-align: center; padding: 40px;">
                                    <i class="bi bi-inbox" style="font-size: 32px; color: var(--text-subtle); display: block; margin-bottom: 8px;"></i>
                                    <span style="color: var(--text-muted); font-size: 14px;">No job postings available yet.</span>
                                    <div style="margin-top: 12px;">
                                        <a href="addnewjob.jsp" class="btn-primary" style="padding: 6px 16px; font-size: 13px;">Post First Job</a>
                                    </div>
                                </td>
                            </tr>
                            <%
                                }
                            %>
                        </tbody>
                    </table>
                </div>
            </div>

        </div>
    </main>

</body>
</html>