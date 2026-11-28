<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="DAO.DaoUser, DAO.DaoJobs, model.User, model.Job, java.text.NumberFormat, java.util.Locale" %>
<%
    String username = (String) session.getAttribute("username");
    if (username == null) {
        response.sendRedirect("login.jsp?error=" + java.net.URLEncoder.encode("Please sign in to apply for this position.", "UTF-8"));
        return;
    }

    String paramId = request.getParameter("jobId");
    if (paramId == null) paramId = request.getParameter("job_id");
    int jobId = 0;
    try {
        if (paramId != null) jobId = Integer.parseInt(paramId);
    } catch (Exception ignored) {}

    Job job = DaoJobs.getJobById(jobId);
    if (job == null) {
        response.sendRedirect("findajob.jsp");
        return;
    }

    User user = DaoUser.getUserByUsername(username);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Apply for <%= job.getTitle() %> &bull; ElevateWorkforce</title>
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
        .apply-card {
            background: #ffffff;
            border: 1.5px solid var(--border-light);
            border-radius: var(--radius-xl);
            padding: 38px;
            box-shadow: var(--shadow-lg);
        }

        .job-meta-pill {
            background: #f8fafc;
            border: 1px solid var(--border-light);
            padding: 8px 16px;
            border-radius: var(--radius-md);
            display: inline-flex;
            align-items: center;
            gap: 8px;
            font-size: 0.9rem;
            color: var(--text-body);
        }

        [data-theme="dark"] .apply-card,
        html.dark-mode .apply-card {
            background: #111827 !important;
            border-color: #1f2937 !important;
            color: #cbd5e1 !important;
        }

        [data-theme="dark"] .job-meta-pill,
        html.dark-mode .job-meta-pill {
            background: #1e293b !important;
            border-color: #334155 !important;
            color: #cbd5e1 !important;
        }

        [data-theme="dark"] .apply-card .border-bottom,
        html.dark-mode .apply-card .border-bottom {
            border-bottom-color: #1f2937 !important;
        }
    </style>
</head>
<body>

    <!-- Dynamic Header -->
    <jsp:include page="header.jsp" />

    <div class="container py-5">
        <div class="row justify-content-center">
            <div class="col-lg-8 col-md-10">
                <div class="apply-card">
                    <!-- Header -->
                    <div class="d-flex align-items-center justify-content-between pb-4 mb-4 border-bottom flex-wrap gap-3">
                        <div>
                            <span class="badge bg-primary px-3 py-2 fw-bold mb-2" style="border-radius: var(--radius-pill);"><%= job.getType() %></span>
                            <h2 class="fw-bold mb-1" style="color: var(--text-title); font-size: 1.8rem;"><%= job.getTitle() %></h2>
                            <p class="text-muted mb-0"><i class="bi bi-building me-1"></i> <%= job.getCompany() %> &bull; <i class="bi bi-geo-alt me-1"></i> <%= job.getLocation() %></p>
                        </div>
                        <div class="text-md-end">
                            <small class="text-muted d-block">Compensation</small>
                            <strong style="color: var(--color-primary); font-size: 1.25rem;">
                                <% if(job.getSalary() > 0) { %>
                                    Rs. <%= NumberFormat.getNumberInstance(Locale.US).format((long)job.getSalary()) %>
                                <% } else { %>
                                    Negotiable
                                <% } %>
                            </strong>
                        </div>
                    </div>

                    <!-- Role summary -->
                    <div class="mb-4 p-3 bg-light rounded-3">
                        <h6 class="fw-bold text-muted text-uppercase mb-2" style="font-size: 0.78rem;">Role Description</h6>
                        <p class="mb-0 text-secondary" style="font-size: 0.92rem; line-height: 1.6;">
                            <%= job.getDescription() %>
                        </p>
                    </div>

                    <!-- Application Form -->
                    <h5 class="fw-bold mb-3" style="color: var(--text-title);"><i class="bi bi-person-check-fill text-primary me-2"></i> Confirm Candidate Details</h5>
                    
                    <form action="doApplyJob" method="post">
                        <input type="hidden" name="jobId" value="<%= job.getId() %>">
                        <input type="hidden" name="userId" value="<%= user.getId() %>">

                        <div class="row g-3 mb-3">
                            <div class="col-md-6">
                                <label class="form-label fw-bold small text-muted">Full Name</label>
                                <input type="text" class="form-control py-2" value="<%= user.getName() %>" readonly style="background: #f1f5f9;">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-bold small text-muted">Email Address</label>
                                <input type="email" class="form-control py-2" value="<%= user.getEmail() %>" readonly style="background: #f1f5f9;">
                            </div>
                        </div>

                        <div class="row g-3 mb-4">
                            <div class="col-md-6">
                                <label class="form-label fw-bold small text-muted">Phone Number</label>
                                <input type="text" class="form-control py-2" value="<%= user.getPhone() != null ? user.getPhone() : "Not provided" %>" readonly style="background: #f1f5f9;">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-bold small text-muted">Candidate Resume</label>
                                <div>
                                    <% if (user.getResume() != null && !user.getResume().isEmpty()) { %>
                                        <a href="<%= user.getResume() %>" target="_blank" class="btn btn-outline-primary py-2 w-100" style="font-size: 0.9rem;">
                                            <i class="bi bi-file-earmark-pdf me-1"></i> View Attached Resume
                                        </a>
                                    <% } else { %>
                                        <div class="d-flex align-items-center gap-2">
                                            <span class="text-warning small"><i class="bi bi-exclamation-triangle"></i> No resume attached.</span>
                                            <a href="profile.jsp" class="btn btn-sm btn-outline-secondary">Upload in Profile</a>
                                        </div>
                                    <% } %>
                                </div>
                            </div>
                        </div>

                        <div class="d-grid gap-2">
                            <button type="submit" class="btn btn-primary fw-bold py-3" style="border-radius: var(--radius-md); font-size: 1.05rem; background: var(--gradient-primary); border: none;">
                                <i class="bi bi-send-fill me-2"></i> Submit Application to <%= job.getCompany() %>
                            </button>
                            <a href="findajob.jsp" class="btn btn-outline-secondary py-2 text-center" style="border-radius: var(--radius-md);">
                                Back to Job Board
                            </a>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <!-- Dynamic Footer -->
    <jsp:include page="footer.jsp" />

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
