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
    String jobTitle = "", jobCompany = "", jobLocation = "", jobType = "";
    double jobSalary = 0;
    boolean jobTargetFound = false;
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
                    jobTargetFound = true;
                    jobTitle = rs.getString("title");
                    jobCompany = rs.getString("company");
                    jobLocation = rs.getString("location");
                    jobSalary = rs.getDouble("salary");
                    jobType = rs.getString("type");
                    if (jobType == null || jobType.isEmpty()) jobType = "Full-time";
                }
            }

            if (!jobTargetFound) {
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
                    allJobsList.add(j);
                }
            }
        }
    } catch (Exception e) {
        // Handle error gracefully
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
    <title>Prune Job Listing &bull; Admin Suite</title>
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
            <a href="updatejob.jsp" class="nav-link-item">
                <i class="bi bi-pencil-square"></i>
                <span>Modify Listings</span>
            </a>
            <a href="deletejob.jsp" class="nav-link-item active">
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
                    <h1 class="topbar-title">Decommission Job Listing</h1>
                    <span class="topbar-subtitle">
                        <a href="dashboard.jsp" style="color: var(--primary); text-decoration: none;">Dashboard</a> / Prune Postings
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

            <% if ("1".equals(request.getParameter("deleted"))) { %>
                <div class="alert-banner success" style="background: #ecfdf5; border: 1px solid #10b981; color: #065f46; padding: 14px 20px; border-radius: var(--radius-md); margin-bottom: 24px; display: flex; align-items: center; gap: 12px;">
                    <i class="bi bi-check-circle-fill" style="color: #10b981; font-size: 18px;"></i>
                    <span style="font-weight: 600;">Job listing successfully deleted and removed from the active board.</span>
                </div>
            <% } else if ("1".equals(request.getParameter("error"))) { %>
                <div class="alert-banner error" style="background: #fef2f2; border: 1px solid #ef4444; color: #991b1b; padding: 14px 20px; border-radius: var(--radius-md); margin-bottom: 24px; display: flex; align-items: center; gap: 12px;">
                    <i class="bi bi-exclamation-triangle-fill" style="color: #ef4444; font-size: 18px;"></i>
                    <span style="font-weight: 600;">Unable to delete job listing. Please verify the ID or database status.</span>
                </div>
            <% } %>

            <% if (jobTargetFound) { %>
                <!-- Targeted Confirmation Card -->
                <div style="max-width: 650px; margin: 40px auto;">
                    <div class="form-panel" style="border-color: rgba(239, 68, 68, 0.3); box-shadow: 0 12px 30px rgba(239, 68, 68, 0.1);">
                        <div style="text-align: center; margin-bottom: 24px;">
                            <div style="width: 64px; height: 64px; border-radius: 50%; background: var(--danger-bg); color: var(--danger); font-size: 30px; display: inline-flex; align-items: center; justify-content: center; margin-bottom: 16px;">
                                <i class="bi bi-exclamation-triangle-fill"></i>
                            </div>
                            <h2 style="font-size: 22px; font-weight: 800; color: var(--text-heading); margin-bottom: 8px;">
                                Permanent Deletion Confirmation
                            </h2>
                            <p style="color: var(--text-muted); font-size: 14px;">
                                You are about to permanently decommission this opening from Elevate Workforce. This action cannot be reversed.
                            </p>
                        </div>

                        <!-- Target Job Summary Box -->
                        <div style="background: #f8fafc; border: 1px solid var(--border-color); border-radius: var(--radius-md); padding: 20px; margin-bottom: 28px;">
                            <div style="display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 12px;">
                                <div>
                                    <span style="font-size: 11px; font-weight: 700; color: var(--text-muted); text-transform: uppercase;">Job #<%= jobId %></span>
                                    <h3 style="font-size: 18px; font-weight: 700; color: var(--text-heading); margin-top: 2px;"><%= jobTitle %></h3>
                                    <div style="font-size: 14px; color: var(--text-muted);"><%= jobCompany %> &bull; <i class="bi bi-geo-alt"></i> <%= jobLocation %></div>
                                </div>
                                <span class="badge-type full-time"><%= jobType %></span>
                            </div>
                            <div style="font-size: 14px; color: #059669; font-weight: 600;">
                                <%= jobSalary > 0 ? "Rs. " + NumberFormat.getNumberInstance(Locale.US).format((long)jobSalary) : "Negotiable" %>
                            </div>
                        </div>

                        <form action="<%= request.getContextPath() %>/doDeleteJob" method="post">
                            <input type="hidden" name="id" value="<%= jobId %>">

                            <div style="display: flex; gap: 14px; justify-content: center;">
                                <button type="submit" class="btn-danger" style="padding: 12px 28px; font-size: 15px;">
                                    <i class="bi bi-trash3-fill"></i> Yes, Delete Permanently
                                </button>
                                <a href="deletejob.jsp" class="btn-secondary" style="padding: 12px 24px;">
                                    Cancel
                                </a>
                            </div>
                        </form>
                    </div>
                </div>

            <% } else { %>
                <!-- Interactive Selector Table + Quick ID Input -->
                <div class="section-header">
                    <div>
                        <h3><i class="bi bi-trash3 text-danger"></i> Select a Job to Remove</h3>
                        <p style="color: var(--text-muted); font-size: 14px; margin-top: 4px;">Click the delete button on any listing below, or input the reference ID directly.</p>
                    </div>

                    <!-- Direct ID Deletion Form -->
                    <form action="<%= request.getContextPath() %>/doDeleteJob" method="post" style="display: flex; gap: 8px; align-items: center;" onsubmit="return confirm('Permanently delete job ID #' + document.getElementById('quickIdInput').value + '?');">
                        <input type="number" id="quickIdInput" name="id" class="form-control" placeholder="Direct Job ID #" style="width: 160px; padding: 8px 12px;" required>
                        <button type="submit" class="btn-danger" style="padding: 8px 16px; font-size: 13px;">
                            <i class="bi bi-trash"></i> Delete
                        </button>
                    </form>
                </div>

                <div class="table-card">
                    <div class="table-toolbar">
                        <div class="search-box">
                            <i class="bi bi-search"></i>
                            <input type="text" id="delSearchInput" class="search-input" placeholder="Filter jobs to decommission...">
                        </div>
                    </div>

                    <div class="table-responsive">
                        <table class="custom-table" id="delTable">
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
                                        <a href="deletejob.jsp?id=<%= id %>" class="btn-danger" style="padding: 6px 14px; font-size: 13px;">
                                            <i class="bi bi-trash3-fill"></i> Delete
                                        </a>
                                    </td>
                                </tr>
                                <%
                                        }
                                    } else {
                                %>
                                <tr>
                                    <td colspan="7" style="text-align: center; padding: 40px; color: var(--text-muted);">
                                        No active jobs to decommission.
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
                    const delSearch = document.getElementById('delSearchInput');
                    const delRows = document.querySelectorAll('#delTable tbody tr');
                    delSearch.addEventListener('input', function() {
                        const term = this.value.toLowerCase().trim();
                        delRows.forEach(row => {
                            const text = row.textContent.toLowerCase();
                            row.style.display = text.includes(term) ? '' : 'none';
                        });
                    });
                </script>
            <% } %>

        </div>
    </main>

</body>
</html>