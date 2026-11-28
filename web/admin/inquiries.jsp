<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, DAO.DaoInquiry, model.Inquiry" %>
<%
    String username = (String) session.getAttribute("un");
    if (username == null) {
        username = (String) session.getAttribute("username");
    }
    if (username == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // Handle Actions: Status updates & deletion
    String action = request.getParameter("action");
    String idParam = request.getParameter("id");
    if (action != null && idParam != null) {
        try {
            int inqId = Integer.parseInt(idParam);
            if ("markRead".equals(action)) {
                DaoInquiry.updateStatus(inqId, "Read");
                response.sendRedirect("inquiries.jsp?msg=markedRead");
                return;
            } else if ("markReplied".equals(action)) {
                DaoInquiry.updateStatus(inqId, "Replied");
                response.sendRedirect("inquiries.jsp?msg=markedReplied");
                return;
            } else if ("delete".equals(action)) {
                DaoInquiry.deleteInquiry(inqId);
                response.sendRedirect("inquiries.jsp?msg=deleted");
                return;
            }
        } catch (Exception ignored) {}
    }

    List<Inquiry> inquiryList = DaoInquiry.getAllInquiries();
    int totalCount = inquiryList.size();
    int newCount = 0;
    int repliedCount = 0;
    for (Inquiry inq : inquiryList) {
        if ("New".equalsIgnoreCase(inq.getStatus())) {
            newCount++;
        } else if ("Replied".equalsIgnoreCase(inq.getStatus())) {
            repliedCount++;
        }
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Inquiries &amp; Messages &bull; Admin Suite</title>
    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <!-- Bootstrap 5 CSS for Modals -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" crossorigin="anonymous">
    <!-- Admin Design System Link -->
    <link rel="stylesheet" href="<%= request.getContextPath() %>/admin/admin-style.css?v=<%= System.currentTimeMillis() %>">
    <style>
        <%@include file="admin-style.css" %>

        .badge-channel {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 4px 10px;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
        }
        .badge-channel-email { background: #e0f2fe; color: #0369a1; }
        .badge-channel-phone { background: #fef3c7; color: #b45309; }
        .badge-channel-whatsapp { background: #dcfce7; color: #15803d; }

        .badge-status-new {
            background: #fef2f2;
            color: #b91c1c;
            border: 1px solid #fecaca;
            padding: 4px 10px;
            border-radius: 20px;
            font-weight: 700;
            font-size: 0.75rem;
            text-transform: uppercase;
            letter-spacing: 0.04em;
        }
        .badge-status-read {
            background: #f1f5f9;
            color: #475569;
            border: 1px solid #e2e8f0;
            padding: 4px 10px;
            border-radius: 20px;
            font-weight: 600;
            font-size: 0.75rem;
        }
        .badge-status-replied {
            background: #ecfdf5;
            color: #047857;
            border: 1px solid #a7f3d0;
            padding: 4px 10px;
            border-radius: 20px;
            font-weight: 700;
            font-size: 0.75rem;
        }

        .message-preview {
            max-width: 280px;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
            color: #475569;
            font-size: 0.88rem;
        }

        .stat-card-custom {
            background: #ffffff;
            border-radius: var(--radius-lg);
            padding: 22px 24px;
            border: 1px solid var(--border-color);
            display: flex;
            align-items: center;
            justify-content: space-between;
            box-shadow: var(--shadow-sm);
            transition: all var(--transition-smooth);
        }
        .stat-card-custom:hover {
            transform: translateY(-3px);
            box-shadow: var(--shadow-md);
        }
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
            <a href="inquiries.jsp" class="nav-link-item active">
                <i class="bi bi-envelope-paper-fill"></i>
                <span>Inquiries &amp; Messages</span>
                <% if (newCount > 0) { %>
                    <span class="nav-counter" style="background: #ef4444; color: #fff;"><%= newCount %> New</span>
                <% } else { %>
                    <span class="nav-counter"><%= totalCount %></span>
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
            <a href="<%= request.getContextPath() %>/contact.jsp" class="nav-link-item" target="_blank">
                <i class="bi bi-chat-dots-fill"></i>
                <span>Contact Form</span>
            </a>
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
                    <h1 class="topbar-title">Contact Inquiries &amp; Messages</h1>
                    <span class="topbar-subtitle">Real-time user submissions from the public Contact form</span>
                </div>
            </div>

            <div class="topbar-actions">
                <a href="<%= request.getContextPath() %>/contact.jsp" target="_blank" class="live-site-pill">
                    <i class="bi bi-box-arrow-up-right"></i> Open Contact Page
                </a>
                <a href="logout.jsp" class="btn-logout">
                    <i class="bi bi-power"></i> Logout
                </a>
            </div>
        </header>

        <!-- Container -->
        <div class="admin-container">

            <% 
                String msg = request.getParameter("msg");
                if ("markedRead".equals(msg)) { 
            %>
                <div class="alert-banner success" style="background: #eff6ff; border: 1px solid #3b82f6; color: #1d4ed8; padding: 12px 18px; border-radius: var(--radius-md); margin-bottom: 24px; display: flex; align-items: center; gap: 10px;">
                    <i class="bi bi-check-circle-fill"></i>
                    <span>Message status marked as <strong>Read</strong>.</span>
                </div>
            <% } else if ("markedReplied".equals(msg)) { %>
                <div class="alert-banner success" style="background: #ecfdf5; border: 1px solid #10b981; color: #065f46; padding: 12px 18px; border-radius: var(--radius-md); margin-bottom: 24px; display: flex; align-items: center; gap: 10px;">
                    <i class="bi bi-check-circle-fill"></i>
                    <span>Inquiry marked as <strong>Replied / Resolved</strong>.</span>
                </div>
            <% } else if ("deleted".equals(msg)) { %>
                <div class="alert-banner success" style="background: #fef2f2; border: 1px solid #ef4444; color: #991b1b; padding: 12px 18px; border-radius: var(--radius-md); margin-bottom: 24px; display: flex; align-items: center; gap: 10px;">
                    <i class="bi bi-trash3-fill"></i>
                    <span>Inquiry record deleted successfully.</span>
                </div>
            <% } %>

            <!-- Stats Header -->
            <div class="row g-4 mb-4">
                <div class="col-md-4">
                    <div class="stat-card-custom">
                        <div>
                            <div style="font-size: 0.85rem; font-weight: 600; color: #64748b; text-transform: uppercase; letter-spacing: 0.04em;">Total Received</div>
                            <div style="font-size: 2.1rem; font-weight: 800; color: #0f172a; margin-top: 4px;"><%= totalCount %></div>
                        </div>
                        <div style="width: 52px; height: 52px; border-radius: 14px; background: #e0e7ff; color: #4f46e5; display: flex; align-items: center; justify-content: center; font-size: 1.5rem;">
                            <i class="bi bi-inbox-fill"></i>
                        </div>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="stat-card-custom">
                        <div>
                            <div style="font-size: 0.85rem; font-weight: 600; color: #64748b; text-transform: uppercase; letter-spacing: 0.04em;">New / Unread</div>
                            <div style="font-size: 2.1rem; font-weight: 800; color: #dc2626; margin-top: 4px;"><%= newCount %></div>
                        </div>
                        <div style="width: 52px; height: 52px; border-radius: 14px; background: #fee2e2; color: #dc2626; display: flex; align-items: center; justify-content: center; font-size: 1.5rem;">
                            <i class="bi bi-envelope-exclamation-fill"></i>
                        </div>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="stat-card-custom">
                        <div>
                            <div style="font-size: 0.85rem; font-weight: 600; color: #64748b; text-transform: uppercase; letter-spacing: 0.04em;">Replied / Resolved</div>
                            <div style="font-size: 2.1rem; font-weight: 800; color: #16a34a; margin-top: 4px;"><%= repliedCount %></div>
                        </div>
                        <div style="width: 52px; height: 52px; border-radius: 14px; background: #dcfce7; color: #16a34a; display: flex; align-items: center; justify-content: center; font-size: 1.5rem;">
                            <i class="bi bi-check2-circle"></i>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Inquiries Data Card -->
            <div class="data-table-card">
                <div class="table-header-flex" style="padding: 20px 24px; border-bottom: 1px solid var(--border-color); display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 16px;">
                    <div>
                        <h2 style="font-size: 1.25rem; font-weight: 700; color: var(--text-heading); margin-bottom: 4px;">Inbox Messages</h2>
                        <span style="font-size: 0.88rem; color: #64748b;">Click on any message to view the complete content and respond directly.</span>
                    </div>

                    <div style="display: flex; gap: 12px; align-items: center;">
                        <input type="text" id="filterInput" placeholder="Search inquiries..." class="form-control" style="width: 260px; font-size: 0.88rem; border-radius: 8px;">
                    </div>
                </div>

                <div class="table-responsive">
                    <table class="modern-table" id="inquiriesTable">
                        <thead>
                            <tr>
                                <th style="width: 60px;">#ID</th>
                                <th>Sender</th>
                                <th>Contact Channel</th>
                                <th>Message Snippet</th>
                                <th>Date Received</th>
                                <th>Status</th>
                                <th style="width: 170px; text-align: right;">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% if (inquiryList.isEmpty()) { %>
                                <tr>
                                    <td colspan="7" style="text-align: center; padding: 48px 20px; color: #94a3b8;">
                                        <i class="bi bi-chat-square-dots" style="font-size: 3rem; display: block; margin-bottom: 12px; color: #cbd5e1;"></i>
                                        <h5 class="fw-bold text-dark mb-1">No Inquiries Found</h5>
                                        <p class="mb-0">When visitors submit the form on the Contact page, their inquiries will appear here automatically.</p>
                                    </td>
                                </tr>
                            <% } else { %>
                                <% for (Inquiry inq : inquiryList) { 
                                    String ch = inq.getContactMethod() != null ? inq.getContactMethod().toLowerCase() : "email";
                                    String badgeClass = "badge-channel-email";
                                    String chIcon = "bi-envelope";
                                    String chLabel = "Email Reply";
                                    if ("phone".equals(ch)) {
                                        badgeClass = "badge-channel-phone";
                                        chIcon = "bi-telephone";
                                        chLabel = "Phone Call";
                                    } else if ("whatsapp".equals(ch)) {
                                        badgeClass = "badge-channel-whatsapp";
                                        chIcon = "bi-whatsapp";
                                        chLabel = "WhatsApp";
                                    }

                                    String statusClass = "badge-status-new";
                                    if ("Read".equalsIgnoreCase(inq.getStatus())) {
                                        statusClass = "badge-status-read";
                                    } else if ("Replied".equalsIgnoreCase(inq.getStatus())) {
                                        statusClass = "badge-status-replied";
                                    }
                                %>
                                    <tr class="inquiry-row">
                                        <td class="fw-bold" style="color: #64748b;">#<%= inq.getId() %></td>
                                        <td>
                                            <div class="fw-bold text-dark" style="font-size: 0.95rem;"><%= inq.getName() %></div>
                                            <div style="font-size: 0.82rem; color: #64748b;">
                                                <i class="bi bi-envelope me-1"></i><%= inq.getEmail() %>
                                                <% if (inq.getPhone() != null && !inq.getPhone().trim().isEmpty()) { %>
                                                    &bull; <i class="bi bi-telephone ms-1 me-1"></i><%= inq.getPhone() %>
                                                <% } %>
                                            </div>
                                        </td>
                                        <td>
                                            <span class="badge-channel <%= badgeClass %>">
                                                <i class="bi <%= chIcon %>"></i> <%= chLabel %>
                                            </span>
                                        </td>
                                        <td>
                                            <div class="message-preview" title="<%= inq.getMessage() %>">
                                                <%= inq.getMessage() %>
                                            </div>
                                        </td>
                                        <td style="font-size: 0.85rem; color: #64748b; white-space: nowrap;">
                                            <%= inq.getCreatedAt() %>
                                        </td>
                                        <td>
                                            <span class="<%= statusClass %>">
                                                <%= inq.getStatus() %>
                                            </span>
                                        </td>
                                        <td style="text-align: right;">
                                            <div class="d-inline-flex gap-1">
                                                <!-- View Details Button -->
                                                <button type="button" 
                                                        class="btn btn-sm btn-outline-primary"
                                                        title="View Full Message"
                                                        onclick="viewInquiryModal(<%= inq.getId() %>, '<%= inq.getName().replace("'", "\\'") %>', '<%= inq.getEmail().replace("'", "\\'") %>', '<%= (inq.getPhone() != null ? inq.getPhone() : "").replace("'", "\\'") %>', '<%= chLabel %>', '<%= inq.getMessage().replace("'", "\\'").replace("\n", " ").replace("\r", "") %>', '<%= inq.getCreatedAt() %>', '<%= inq.getStatus() %>')">
                                                    <i class="bi bi-eye-fill"></i>
                                                </button>

                                                <!-- Quick Reply via Email -->
                                                <a href="mailto:<%= inq.getEmail() %>?subject=Regarding%20your%20inquiry%20at%20ElevateWorkforce" 
                                                   class="btn btn-sm btn-outline-secondary"
                                                   title="Email Reply"
                                                   target="_blank">
                                                    <i class="bi bi-reply-fill"></i>
                                                </a>

                                                <!-- Quick WhatsApp if phone exists -->
                                                <% if (inq.getPhone() != null && inq.getPhone().trim().length() > 6) { 
                                                    String cleanPhone = inq.getPhone().replaceAll("[^0-9]", "");
                                                %>
                                                    <a href="https://wa.me/<%= cleanPhone %>" 
                                                       class="btn btn-sm btn-outline-success" 
                                                       title="WhatsApp Message" 
                                                       target="_blank">
                                                        <i class="bi bi-whatsapp"></i>
                                                    </a>
                                                <% } %>

                                                <!-- Mark as Replied toggle -->
                                                <% if (!"Replied".equalsIgnoreCase(inq.getStatus())) { %>
                                                    <a href="inquiries.jsp?action=markReplied&id=<%= inq.getId() %>" 
                                                       class="btn btn-sm btn-outline-info"
                                                       title="Mark as Replied">
                                                        <i class="bi bi-check2"></i>
                                                    </a>
                                                <% } %>

                                                <!-- Delete button -->
                                                <a href="inquiries.jsp?action=delete&id=<%= inq.getId() %>" 
                                                   class="btn btn-sm btn-outline-danger" 
                                                   title="Delete Inquiry"
                                                   onclick="return confirm('Are you sure you want to delete this inquiry from <%= inq.getName().replace("'", "\\'") %>?');">
                                                    <i class="bi bi-trash"></i>
                                                </a>
                                            </div>
                                        </td>
                                    </tr>
                                <% } %>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            </div>

        </div>
    </main>

    <!-- Inquiry Details Modal -->
    <div class="modal fade" id="inquiryModal" tabindex="-1" aria-labelledby="inquiryModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered modal-lg">
            <div class="modal-content" style="border-radius: var(--radius-lg); border: none; box-shadow: var(--shadow-xl);">
                <div class="modal-header" style="background: #f8fafc; border-bottom: 1px solid var(--border-color); border-radius: var(--radius-lg) var(--radius-lg) 0 0; padding: 18px 24px;">
                    <div>
                        <h5 class="modal-title fw-bold" id="inquiryModalLabel">
                            <i class="bi bi-envelope-open-fill text-primary me-2"></i>Inquiry Details
                        </h5>
                        <div id="modalSenderSubtitle" style="font-size: 0.85rem; color: #64748b;"></div>
                    </div>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body" style="padding: 24px;">
                    <div class="row g-3 mb-3">
                        <div class="col-sm-6">
                            <label class="form-label text-muted small fw-bold mb-1">Sender Name</label>
                            <div class="fw-bold" id="modalName" style="font-size: 1.05rem;"></div>
                        </div>
                        <div class="col-sm-6">
                            <label class="form-label text-muted small fw-bold mb-1">Email Address</label>
                            <div><a href="#" id="modalEmailLink" class="text-primary fw-semibold text-decoration-none"></a></div>
                        </div>
                        <div class="col-sm-6">
                            <label class="form-label text-muted small fw-bold mb-1">Phone Number</label>
                            <div id="modalPhone" class="fw-semibold"></div>
                        </div>
                        <div class="col-sm-6">
                            <label class="form-label text-muted small fw-bold mb-1">Preferred Channel</label>
                            <div id="modalChannel"></div>
                        </div>
                    </div>

                    <div class="mb-3">
                        <label class="form-label text-muted small fw-bold mb-1">Full Inquiry Message</label>
                        <div id="modalMessage" style="background: #f8fafc; border: 1.5px solid var(--border-color); border-radius: var(--radius-md); padding: 16px; font-size: 0.95rem; line-height: 1.6; white-space: pre-wrap; color: #1e293b;"></div>
                    </div>

                    <div style="font-size: 0.82rem; color: #94a3b8;" id="modalReceivedDate"></div>
                </div>
                <div class="modal-footer" style="border-top: 1px solid var(--border-color); padding: 16px 24px;">
                    <a href="#" id="modalReplyBtn" class="btn btn-primary" target="_blank">
                        <i class="bi bi-reply-fill me-1"></i> Send Email Reply
                    </a>
                    <a href="#" id="modalMarkReadBtn" class="btn btn-outline-secondary">
                        <i class="bi bi-check-circle me-1"></i> Mark as Read
                    </a>
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Bootstrap Bundle JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" crossorigin="anonymous"></script>

    <script>
        // Modal Data Population
        var modalEl = new bootstrap.Modal(document.getElementById('inquiryModal'));

        function viewInquiryModal(id, name, email, phone, channel, message, date, status) {
            document.getElementById('modalName').textContent = name;
            document.getElementById('modalSenderSubtitle').textContent = 'Inquiry #' + id + ' • Received on ' + date;
            
            var emailLink = document.getElementById('modalEmailLink');
            emailLink.textContent = email;
            emailLink.href = 'mailto:' + email + '?subject=Regarding your inquiry at ElevateWorkforce';
            
            document.getElementById('modalPhone').textContent = phone ? phone : 'Not provided';
            document.getElementById('modalChannel').textContent = channel;
            document.getElementById('modalMessage').textContent = message;
            document.getElementById('modalReceivedDate').textContent = 'Timestamp: ' + date + ' | Current Status: ' + status;

            document.getElementById('modalReplyBtn').href = 'mailto:' + email + '?subject=Regarding your inquiry at ElevateWorkforce';
            document.getElementById('modalMarkReadBtn').href = 'inquiries.jsp?action=markRead&id=' + id;

            modalEl.show();
        }

        // Instant Filter Search
        document.getElementById('filterInput').addEventListener('input', function(e) {
            var q = e.target.value.toLowerCase().trim();
            var rows = document.querySelectorAll('.inquiry-row');
            rows.forEach(function(row) {
                var text = row.textContent.toLowerCase();
                row.style.display = text.includes(q) ? '' : 'none';
            });
        });
    </script>
</body>
</html>
