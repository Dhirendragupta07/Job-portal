<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, dbHelper.MyConnect, model.Job, java.util.List, java.util.ArrayList, java.text.NumberFormat, java.util.Locale" %>
<%
    String username = (String) session.getAttribute("un");
    if (username == null) {
        username = (String) session.getAttribute("username");
    }
    if (username == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String jobId = request.getParameter("id");
    String title = "", company = "", location = "", description = "", type = "";
    double salary = 0;
    boolean jobFound = false;
    String errorMessage = null;
    List<Job> allJobsList = new ArrayList<Job>();

    Connection conn = null;
    PreparedStatement ps = null;
    Statement st = null;
    ResultSet rs = null;
    ResultSet rsAll = null;

    try {
        conn = MyConnect.connectDatab();
        if (conn != null) {
            if (jobId != null && !jobId.trim().isEmpty()) {
                String sql = "SELECT * FROM jobs WHERE id = ?";
                ps = conn.prepareStatement(sql);
                ps.setString(1, jobId.trim());
                rs = ps.executeQuery();
                if (rs.next()) {
                    jobFound = true;
                    title = rs.getString("title");
                    company = rs.getString("company");
                    location = rs.getString("location");
                    salary = rs.getDouble("salary");
                    description = rs.getString("description");
                    type = rs.getString("type");
                    if (type == null || type.isEmpty()) type = "Full-time";
                } else {
                    errorMessage = "No listing found with ID #" + jobId;
                }
            }

            if (!jobFound) {
                st = conn.createStatement();
                rsAll = st.executeQuery("SELECT * FROM jobs ORDER BY id DESC");
                while (rsAll.next()) {
                    Job j = new Job();
                    j.setId(rsAll.getInt("id"));
                    j.setTitle(rsAll.getString("title"));
                    j.setCompany(rsAll.getString("company"));
                    j.setLocation(rsAll.getString("location"));
                    j.setSalary(rsAll.getDouble("salary"));
                    j.setType(rsAll.getString("type"));
                    j.setDescription(rsAll.getString("description"));
                    allJobsList.add(j);
                }
            }
        }
    } catch (Exception e) {
        errorMessage = "Database error: " + e.getMessage();
    } finally {
        if (rs != null) try { rs.close(); } catch (Exception ignored) {}
        if (ps != null) try { ps.close(); } catch (Exception ignored) {}
        if (rsAll != null) try { rsAll.close(); } catch (Exception ignored) {}
        if (st != null) try { st.close(); } catch (Exception ignored) {}
        if (conn != null) try { conn.close(); } catch (Exception ignored) {}
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Modify Job &bull; Admin Suite</title>
    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <!-- Admin Design System Link -->
    <link rel="stylesheet" href="<%= request.getContextPath() %>/admin/admin-style.css?v=<%= System.currentTimeMillis() %>">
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
            <a href="addnewjob.jsp" class="nav-link-item">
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
            <a href="updatejob.jsp" class="nav-link-item active">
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
                    <h1 class="topbar-title">Modify Job Listing</h1>
                    <span class="topbar-subtitle">
                        <a href="dashboard.jsp" style="color: var(--primary); text-decoration: none;">Dashboard</a> / Update Job <%= jobFound ? "(#" + jobId + ")" : "" %>
                    </span>
                </div>
            </div>

            <div class="topbar-actions">
                <% if (jobFound) { %>
                    <a href="updatejob.jsp" class="btn-secondary" style="padding: 8px 16px;">
                        <i class="bi bi-list"></i> Select Another Job
                    </a>
                <% } %>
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

            <% if ("1".equals(request.getParameter("error"))) { %>
                <div class="alert-banner error" style="margin-bottom: 20px;">
                    <i class="bi bi-exclamation-triangle-fill"></i>
                    <span>Failed to update job listing. Please check input parameters or database status.</span>
                </div>
            <% } %>

            <% if (errorMessage != null) { %>
                <div class="alert-banner error">
                    <i class="bi bi-exclamation-triangle-fill"></i>
                    <span><%= errorMessage %></span>
                </div>
            <% } %>

            <% if (!jobFound) { %>
                <!-- Job Picker Table when no ID is active -->
                <div class="form-header" style="margin-bottom: 24px;">
                    <h2><i class="bi bi-search text-primary"></i> Select a Job to Update</h2>
                    <p>Choose an active position below to open its specifications in the live editor.</p>
                </div>

                <div class="table-card">
                    <div class="table-toolbar">
                        <div class="search-box">
                            <i class="bi bi-search"></i>
                            <input type="text" id="jobFilterInput" class="search-input" placeholder="Search by title, company, or ID...">
                        </div>
                        <a href="addnewjob.jsp" class="btn-primary" style="padding: 8px 16px; font-size: 13px;">
                            <i class="bi bi-plus-lg"></i> Add New Job Instead
                        </a>
                    </div>

                    <div class="table-responsive">
                        <table class="custom-table" id="jobSelectTable">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Job Title</th>
                                    <th>Company</th>
                                    <th>Location</th>
                                    <th>Type</th>
                                    <th>Salary</th>
                                    <th style="text-align: right;">Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                <%
                                    if (!allJobsList.isEmpty()) {
                                        for (Job j : allJobsList) {
                                            int id = j.getId();
                                            String jT = j.getTitle() != null ? j.getTitle() : "";
                                            String jC = j.getCompany() != null ? j.getCompany() : "";
                                            String jL = j.getLocation() != null ? j.getLocation() : "";
                                            double jS = j.getSalary();
                                            String jTy = j.getType();
                                            if (jTy == null || jTy.isEmpty()) jTy = "Full-time";
                                %>
                                <tr>
                                    <td><span style="font-weight: 700; color: var(--text-muted);">#<%= id %></span></td>
                                    <td><strong><%= jT %></strong></td>
                                    <td><%= jC %></td>
                                    <td><i class="bi bi-geo-alt text-muted me-1"></i><%= jL %></td>
                                    <td><span class="badge-type full-time"><%= jTy %></span></td>
                                    <td>
                                        <span class="salary-tag">
                                            <%= jS > 0 ? "Rs. " + NumberFormat.getNumberInstance(Locale.US).format((long)jS) : "Negotiable" %>
                                        </span>
                                    </td>
                                    <td style="text-align: right;">
                                        <a href="updatejob.jsp?id=<%= id %>" class="btn-primary" style="padding: 6px 14px; font-size: 13px;">
                                            <i class="bi bi-pencil-fill"></i> Edit
                                        </a>
                                    </td>
                                </tr>
                                <%
                                        }
                                    } else {
                                %>
                                <tr>
                                    <td colspan="7" style="text-align: center; padding: 40px; color: var(--text-muted);">
                                        No jobs recorded yet.
                                    </td>
                                </tr>
                                <%
                                    }
                                %>
                            </tbody>
                        </table>
                    </div>
                </div>

                <script>
                    const filterInput = document.getElementById('jobFilterInput');
                    const rows = document.querySelectorAll('#jobSelectTable tbody tr');
                    filterInput.addEventListener('input', function() {
                        const term = this.value.toLowerCase().trim();
                        rows.forEach(row => {
                            const text = row.textContent.toLowerCase();
                            row.style.display = text.includes(term) ? '' : 'none';
                        });
                    });
                </script>

            <% } else { %>
                <!-- Edit Form Layout -->
                <div class="form-page-layout">
                    <!-- Form Column -->
                    <div class="form-panel">
                        <div class="form-header">
                            <h2><i class="bi bi-pencil-square text-primary"></i> Edit Job #<%= jobId %></h2>
                            <p>Update fields below and commit changes to update the live job portal.</p>
                        </div>

                        <form action="<%= request.getContextPath() %>/doUpdateJob" method="post" id="updateJobForm">
                            <input type="hidden" name="id" value="<%= jobId %>">

                            <div class="form-group">
                                <label class="form-label" for="title">
                                    <i class="bi bi-type"></i> Job Title *
                                </label>
                                <input type="text" id="title" name="title" class="form-control" value="<%= title %>" required>
                            </div>

                            <div class="form-row">
                                <div class="form-group">
                                    <label class="form-label" for="company">
                                        <i class="bi bi-building"></i> Company Name *
                                    </label>
                                    <input type="text" id="company" name="company" class="form-control" value="<%= company %>" required>
                                </div>

                                <div class="form-group">
                                    <label class="form-label" for="location">
                                        <i class="bi bi-geo-alt"></i> Location *
                                    </label>
                                    <input type="text" id="location" name="location" class="form-control" value="<%= location %>" required>
                                </div>
                            </div>

                            <div class="form-row">
                                <div class="form-group">
                                    <label class="form-label" for="salary">
                                        <i class="bi bi-cash-stack"></i> Monthly Salary (NPR)
                                    </label>
                                    <input type="number" id="salary" name="salary" class="form-control" value="<%= (long)salary %>">
                                </div>

                                <div class="form-group">
                                    <label class="form-label" for="type">
                                        <i class="bi bi-clock-history"></i> Employment Type *
                                    </label>
                                    <select id="type" name="type" class="form-select" required>
                                        <option value="Full-time" <%= "Full-time".equalsIgnoreCase(type) ? "selected" : "" %>>Full-time</option>
                                        <option value="Part-time" <%= "Part-time".equalsIgnoreCase(type) ? "selected" : "" %>>Part-time</option>
                                        <option value="Internship" <%= "Internship".equalsIgnoreCase(type) ? "selected" : "" %>>Internship</option>
                                        <option value="Remote" <%= "Remote".equalsIgnoreCase(type) ? "selected" : "" %>>Remote</option>
                                    </select>
                                </div>
                            </div>

                            <div class="form-group">
                                <label class="form-label" for="description">
                                    <i class="bi bi-text-paragraph"></i> Job Description & Requirements *
                                </label>
                                <textarea id="description" name="description" class="form-textarea" required><%= description %></textarea>
                            </div>

                            <div class="form-actions">
                                <button type="submit" class="btn-primary" style="padding: 12px 28px; font-size: 15px;">
                                    <i class="bi bi-check-circle-fill"></i> Save Changes
                                </button>
                                <a href="updatejob.jsp" class="btn-secondary" style="padding: 12px 20px;">
                                    Cancel
                                </a>
                            </div>
                        </form>
                    </div>

                    <!-- Live Preview Column -->
                    <div class="preview-panel">
                        <div class="preview-header-label">
                            <i class="bi bi-eye"></i> Real-time Candidate Preview
                        </div>

                        <div class="live-preview-card">
                            <div class="preview-company-badge">
                                <div class="preview-icon-box" id="prevAvatar">
                                    <%= company.length() > 0 ? company.substring(0, 1).toUpperCase() : "C" %>
                                </div>
                                <div>
                                    <div class="preview-company-title" id="prevCompany"><%= company %></div>
                                    <div style="font-size: 12px; color: var(--text-subtle);">Verified Opening #<%= jobId %></div>
                                </div>
                            </div>

                            <div class="preview-job-title" id="prevTitle">
                                <%= title %>
                            </div>

                            <div class="preview-tags-row">
                                <span class="preview-tag" id="prevType">
                                    <i class="bi bi-briefcase"></i> <%= type %>
                                </span>
                                <span class="preview-tag" id="prevLocation">
                                    <i class="bi bi-geo-alt"></i> <%= location %>
                                </span>
                            </div>

                            <div class="preview-salary-box">
                                <span>Updated Compensation</span>
                                <strong id="prevSalary">
                                    <%= salary > 0 ? "Rs. " + NumberFormat.getNumberInstance(Locale.US).format((long)salary) + " / mo" : "Negotiable" %>
                                </strong>
                            </div>

                            <div class="preview-description" id="prevDescription">
                                <%= description %>
                            </div>
                        </div>
                    </div>
                </div>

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

                        prevDesc.textContent = descVal || "Description...";
                    }

                    [inTitle, inCompany, inLocation, inSalary, inType, inDesc].forEach(el => {
                        el.addEventListener('input', updatePreview);
                        el.addEventListener('change', updatePreview);
                    });
                </script>
            <% } %>

        </div>
    </main>

</body>
</html>