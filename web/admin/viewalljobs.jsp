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

    List<Job> allJobsList = new ArrayList<Job>();
    Connection conn = null;
    Statement st = null;
    ResultSet rs = null;
    try {
        conn = MyConnect.connectDatab();
        if (conn != null) {
            st = conn.createStatement();
            rs = st.executeQuery("SELECT * FROM jobs ORDER BY id DESC");
            while (rs.next()) {
                Job j = new Job();
                j.setId(rs.getInt("id"));
                j.setTitle(rs.getString("title"));
                j.setCompany(rs.getString("company"));
                j.setLocation(rs.getString("location"));
                j.setSalary(rs.getDouble("salary"));
                j.setType(rs.getString("type"));
                j.setDescription(rs.getString("description"));
                allJobsList.add(j);
            }
        }
    } catch (Exception e) {
        // Handle gracefully
    } finally {
        if (rs != null) try { rs.close(); } catch (Exception ignored) {}
        if (st != null) try { st.close(); } catch (Exception ignored) {}
        if (conn != null) try { conn.close(); } catch (Exception ignored) {}
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>All Job Listings &bull; Admin Suite</title>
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
            <a href="viewalljobs.jsp" class="nav-link-item active">
                <i class="bi bi-card-checklist"></i>
                <span>All Job Listings</span>
                <span class="nav-counter"><%= allJobsList.size() %></span>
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
                    <h1 class="topbar-title">All Job Listings</h1>
                    <span class="topbar-subtitle">
                        <a href="dashboard.jsp" style="color: var(--primary); text-decoration: none;">Dashboard</a> / Active Openings
                    </span>
                </div>
            </div>

            <div class="topbar-actions">
                <a href="addnewjob.jsp" class="btn-primary" style="padding: 8px 18px;">
                    <i class="bi bi-plus-lg"></i> Post New Job
                </a>
                <a href="logout.jsp" class="btn-secondary" style="padding: 8px 14px;">
                    <i class="bi bi-power"></i> Logout
                </a>
            </div>
        </header>

        <!-- Container -->
        <div class="admin-container">

            <div class="table-card">
                <!-- Toolbar with instant search and filter pills -->
                <div class="table-toolbar">
                    <div class="search-box">
                        <i class="bi bi-search"></i>
                        <input type="text" id="liveSearchInput" class="search-input" placeholder="Search by title, company, location, or #ID...">
                    </div>

                    <div class="filter-pills">
                        <button type="button" class="filter-btn active" data-filter="all">All Types</button>
                        <button type="button" class="filter-btn" data-filter="full-time">Full-time</button>
                        <button type="button" class="filter-btn" data-filter="part-time">Part-time</button>
                        <button type="button" class="filter-btn" data-filter="remote">Remote</button>
                        <button type="button" class="filter-btn" data-filter="internship">Internship</button>
                    </div>
                </div>

                <div class="table-responsive">
                    <table class="custom-table" id="jobsMasterTable">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Job Title</th>
                                <th>Company</th>
                                <th>Location</th>
                                <th>Employment Type</th>
                                <th>Salary (NPR)</th>
                                <th style="text-align: right;">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                if (!allJobsList.isEmpty()) {
                                    for (Job j : allJobsList) {
                                        int id = j.getId();
                                        String title = j.getTitle() != null ? j.getTitle() : "";
                                        String company = j.getCompany() != null ? j.getCompany() : "";
                                        String location = j.getLocation() != null ? j.getLocation() : "";
                                        double salary = j.getSalary();
                                        String type = j.getType();
                                        if (type == null || type.isEmpty()) type = "Full-time";

                                        String badgeClass = "full-time";
                                        if ("Part-time".equalsIgnoreCase(type)) badgeClass = "part-time";
                                        else if ("Internship".equalsIgnoreCase(type)) badgeClass = "internship";
                                        else if ("Remote".equalsIgnoreCase(type)) badgeClass = "remote";
                            %>
                            <tr data-type="<%= type.toLowerCase() %>">
                                <td>
                                    <span style="font-weight: 700; color: var(--text-muted);">#<%= id %></span>
                                </td>
                                <td>
                                    <strong><%= title %></strong>
                                </td>
                                <td>
                                    <div class="company-cell">
                                        <div class="company-avatar">
                                            <%= company.length() > 0 ? company.substring(0, 1).toUpperCase() : "C" %>
                                        </div>
                                        <span><%= company %></span>
                                    </div>
                                </td>
                                <td>
                                    <i class="bi bi-geo-alt text-muted me-1"></i><%= location %>
                                </td>
                                <td>
                                    <span class="badge-type <%= badgeClass %>">
                                        <%= type %>
                                    </span>
                                </td>
                                <td>
                                    <span class="salary-tag">
                                        <% if (salary > 0) { %>
                                            Rs. <%= NumberFormat.getNumberInstance(Locale.US).format((long)salary) %>
                                        <% } else { %>
                                            Negotiable
                                        <% } %>
                                    </span>
                                </td>
                                <td style="text-align: right;">
                                    <div class="table-actions" style="justify-content: flex-end;">
                                        <a href="updatejob.jsp?id=<%= id %>" class="btn-icon" title="Edit Job">
                                            <i class="bi bi-pencil"></i>
                                        </a>
                                        <a href="deletejob.jsp?id=<%= id %>" class="btn-icon danger" title="Delete Job">
                                            <i class="bi bi-trash"></i>
                                        </a>
                                    </div>
                                </td>
                            </tr>
                            <%
                                    }
                                } else {
                            %>
                            <tr id="emptyRow">
                                <td colspan="7" style="text-align: center; padding: 48px;">
                                    <i class="bi bi-inbox" style="font-size: 36px; color: var(--text-subtle); display: block; margin-bottom: 12px;"></i>
                                    <h4 style="font-size: 16px; font-weight: 600; color: var(--text-heading); margin-bottom: 6px;">No Job Openings Found</h4>
                                    <p style="color: var(--text-muted); font-size: 14px; margin-bottom: 18px;">Start by adding your first verified listing to the portal.</p>
                                    <a href="addnewjob.jsp" class="btn-primary">
                                        <i class="bi bi-plus-lg"></i> Post New Job
                                    </a>
                                </td>
                            </tr>
                            <%
                                }
                            %>
                            <tr id="noFilterMatchRow" style="display: none;">
                                <td colspan="7" style="text-align: center; padding: 40px; color: var(--text-muted);">
                                    <i class="bi bi-search" style="font-size: 28px; display: block; margin-bottom: 8px;"></i>
                                    No listings match your search criteria.
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>

        </div>
    </main>

    <!-- Interactive Filtering & Search Script -->
    <script>
        const searchInput = document.getElementById('liveSearchInput');
        const filterBtns = document.querySelectorAll('.filter-btn');
        const tableRows = document.querySelectorAll('#jobsMasterTable tbody tr[data-type]');
        const noMatchRow = document.getElementById('noFilterMatchRow');
        let currentFilter = 'all';

        function applyFilters() {
            const searchTerm = searchInput.value.toLowerCase().trim();
            let visibleCount = 0;

            tableRows.forEach(row => {
                const rowType = row.getAttribute('data-type');
                const rowText = row.textContent.toLowerCase();

                const matchesFilter = (currentFilter === 'all' || rowType === currentFilter);
                const matchesSearch = (!searchTerm || rowText.includes(searchTerm));

                if (matchesFilter && matchesSearch) {
                    row.style.display = '';
                    visibleCount++;
                } else {
                    row.style.display = 'none';
                }
            });

            if (noMatchRow) {
                noMatchRow.style.display = (visibleCount === 0 && tableRows.length > 0) ? '' : 'none';
            }
        }

        searchInput.addEventListener('input', applyFilters);

        filterBtns.forEach(btn => {
            btn.addEventListener('click', function() {
                filterBtns.forEach(b => b.classList.remove('active'));
                this.classList.add('active');
                currentFilter = this.getAttribute('data-filter');
                applyFilters();
            });
        });
    </script>
</body>
</html>