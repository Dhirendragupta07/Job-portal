<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String username = (String) session.getAttribute("un");
    if (username == null) {
        username = (String) session.getAttribute("username");
    }
    if (username == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String error = request.getParameter("error");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Post New Job &bull; Admin Suite</title>
    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <!-- Admin Design System Cache-Busted Link -->
    <link rel="stylesheet" href="<%= request.getContextPath() %>/admin/admin-style.css?v=<%= System.currentTimeMillis() %>">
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
            <a href="dashboard.jsp" class="nav-link-item">
                <i class="bi bi-grid-1x2-fill"></i>
                <span>Dashboard</span>
            </a>
            <a href="addnewjob.jsp" class="nav-link-item active">
                <i class="bi bi-plus-circle-fill"></i>
                <span>Post New Job</span>
            </a>
            <a href="viewalljobs.jsp" class="nav-link-item">
                <i class="bi bi-card-checklist"></i>
                <span>All Job Listings</span>
            </a>
            <a href="inquiries.jsp" class="nav-link-item">
                <i class="bi bi-envelope-paper-fill"></i>
                <span>Inquiries &amp; Messages</span>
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

    <!-- Main Content Area -->
    <main class="admin-main">
        <!-- Top Navbar -->
        <header class="admin-topbar">
            <div class="topbar-left">
                <div>
                    <h1 class="topbar-title">Post New Job</h1>
                    <span class="topbar-subtitle">
                        <a href="dashboard.jsp" style="color: var(--primary); text-decoration: none;">Dashboard</a> / Add Job Listing
                    </span>
                </div>
            </div>

            <div class="topbar-actions">
                <a href="dashboard.jsp" class="btn-secondary" style="padding: 8px 16px;">
                    <i class="bi bi-arrow-left"></i> Dashboard
                </a>
                <a href="logout.jsp" class="btn-secondary" style="padding: 8px 14px;">
                    <i class="bi bi-power"></i> Logout
                </a>
            </div>
        </header>

        <!-- Container -->
        <div class="admin-container">

            <% if ("1".equals(error)) { %>
                <div class="alert-banner error">
                    <i class="bi bi-exclamation-triangle-fill"></i>
                    <span>Failed to publish job posting. Please ensure all required fields are correctly completed.</span>
                </div>
            <% } %>

            <div class="form-page-layout">
                <!-- Form Column -->
                <div class="form-panel">
                    <div class="form-header">
                        <h2><i class="bi bi-file-earmark-plus text-primary"></i> Job Details & Specifications</h2>
                        <p>Fill in the required information below to publish a verified opening on the public board.</p>
                    </div>

                    <form action="<%= request.getContextPath() %>/doAddJob" method="post" id="addJobForm">
                        <div class="form-group">
                            <label class="form-label" for="title">
                                <i class="bi bi-type"></i> Job Title *
                            </label>
                            <input type="text" id="title" name="title" class="form-control" placeholder="e.g. Senior Frontend Engineer" required>
                        </div>

                        <div class="form-row">
                            <div class="form-group">
                                <label class="form-label" for="company">
                                    <i class="bi bi-building"></i> Company Name *
                                </label>
                                <input type="text" id="company" name="company" class="form-control" placeholder="e.g. Kathmandu Tech Labs" required>
                            </div>

                            <div class="form-group">
                                <label class="form-label" for="location">
                                    <i class="bi bi-geo-alt"></i> Location *
                                </label>
                                <input type="text" id="location" name="location" class="form-control" placeholder="e.g. Lalitpur / Pokhara" required>
                            </div>
                        </div>

                        <div class="form-row">
                            <div class="form-group">
                                <label class="form-label" for="salary">
                                    <i class="bi bi-cash-stack"></i> Monthly Salary (NPR)
                                </label>
                                <input type="number" id="salary" name="salary" class="form-control" placeholder="e.g. 75000">
                            </div>

                            <div class="form-group">
                                <label class="form-label" for="type">
                                    <i class="bi bi-clock-history"></i> Employment Type *
                                </label>
                                <select id="type" name="type" class="form-select" required>
                                    <option value="Full-time" selected>Full-time</option>
                                    <option value="Part-time">Part-time</option>
                                    <option value="Internship">Internship</option>
                                    <option value="Remote">Remote</option>
                                </select>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="form-label" for="description">
                                <i class="bi bi-text-paragraph"></i> Job Description & Requirements *
                            </label>
                            <textarea id="description" name="description" class="form-textarea" placeholder="Detail the core duties, qualifications, tech stack, and benefits..." required></textarea>
                        </div>

                        <div class="form-actions">
                            <button type="submit" class="btn-primary" style="padding: 12px 28px; font-size: 15px;">
                                <i class="bi bi-send-fill"></i> Publish Job Listing
                            </button>
                            <a href="dashboard.jsp" class="btn-secondary" style="padding: 12px 20px;">
                                Cancel
                            </a>
                        </div>
                    </form>
                </div>

                <!-- Live Preview Column -->
                <div class="preview-panel">
                    <div class="preview-header-label">
                        <i class="bi bi-eye"></i> Candidate View Preview
                    </div>

                    <div class="live-preview-card">
                        <div class="preview-company-badge">
                            <div class="preview-icon-box" id="prevAvatar">
                                K
                            </div>
                            <div>
                                <div class="preview-company-title" id="prevCompany">Kathmandu Tech Labs</div>
                                <div style="font-size: 12px; color: var(--text-subtle);">Verified Employer</div>
                            </div>
                        </div>

                        <div class="preview-job-title" id="prevTitle">
                            Senior Frontend Engineer
                        </div>

                        <div class="preview-tags-row">
                            <span class="preview-tag" id="prevType">
                                <i class="bi bi-briefcase"></i> Full-time
                            </span>
                            <span class="preview-tag" id="prevLocation">
                                <i class="bi bi-geo-alt"></i> Lalitpur
                            </span>
                        </div>

                        <div class="preview-salary-box">
                            <span>Expected Compensation</span>
                            <strong id="prevSalary">Rs. 75,000 / mo</strong>
                        </div>

                        <div class="preview-description" id="prevDescription">
                            Job description and responsibilities will update live right here as you draft them in the form...
                        </div>
                    </div>
                </div>
            </div>

        </div>
    </main>

    <!-- Live Preview Script -->
    <script>
        const inTitle = document.getElementById('title');
        const inCompany = document.getElementById('company');
        const inLocation = document.getElementById('location');
        const inSalary = document.getElementById('salary');
        const inType = document.getElementById('type');
        const inDesc = document.getElementById('description');

        const prevTitle = document.getElementById('prevTitle');
        const prevCompany = document.getElementById('prevCompany');
        const prevAvatar = document.getElementById('prevAvatar');
        const prevLocation = document.getElementById('prevLocation');
        const prevSalary = document.getElementById('prevSalary');
        const prevType = document.getElementById('prevType');
        const prevDesc = document.getElementById('prevDescription');

        function updatePreview() {
            const titleVal = inTitle.value.trim();
            const compVal = inCompany.value.trim();
            const locVal = inLocation.value.trim();
            const salVal = inSalary.value.trim();
            const typeVal = inType.value;
            const descVal = inDesc.value.trim();

            prevTitle.textContent = titleVal || "Job Title Preview";
            prevCompany.textContent = compVal || "Company Name";
            prevAvatar.textContent = compVal.length > 0 ? compVal.charAt(0).toUpperCase() : "C";
            prevLocation.innerHTML = '<i class="bi bi-geo-alt"></i> ' + (locVal || "Nepal");
            prevType.innerHTML = '<i class="bi bi-briefcase"></i> ' + (typeVal || "Full-time");
            
            if (salVal && Number(salVal) > 0) {
                prevSalary.textContent = 'Rs. ' + Number(salVal).toLocaleString('en-US') + ' / mo';
            } else {
                prevSalary.textContent = 'Negotiable / Market Standard';
            }

            prevDesc.textContent = descVal || "Job description and responsibilities will appear here as you type...";
        }

        [inTitle, inCompany, inLocation, inSalary, inType, inDesc].forEach(el => {
            el.addEventListener('input', updatePreview);
            el.addEventListener('change', updatePreview);
        });
    </script>
</body>
</html>
