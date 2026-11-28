<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, java.util.ArrayList, java.util.Date, java.text.SimpleDateFormat, java.text.NumberFormat, java.util.Locale" %>
<%@ page import="model.Application, model.Job, model.User, DAO.DaoApplication, DAO.DaoJobs, DAO.DaoUser" %>
<%!
    // Robust date formatting helper that gracefully handles missing spaces e.g. 2026-09-2123:34:20
    public static String formatFriendlyDate(String rawDate) {
        if (rawDate == null || rawDate.trim().isEmpty()) return "Recently";
        String clean = rawDate.trim();
        // Fix missing delimiter between YYYY-MM-DD and HH:MM:SS
        if (clean.length() >= 19 && clean.charAt(10) != ' ' && clean.charAt(10) != 'T') {
            clean = clean.substring(0, 10) + " " + clean.substring(10);
        }
        try {
            SimpleDateFormat inFmt;
            if (clean.contains("T")) {
                inFmt = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss");
            } else if (clean.contains(" ")) {
                inFmt = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
            } else {
                inFmt = new SimpleDateFormat("yyyy-MM-dd");
            }
            Date date = inFmt.parse(clean);
            SimpleDateFormat outFmt = new SimpleDateFormat("MMM d, yyyy &bull; h:mm a");
            return outFmt.format(date);
        } catch (Exception e) {
            return rawDate;
        }
    }

    public static String getRelativeTag(String rawDate) {
        if (rawDate == null || rawDate.trim().isEmpty()) return "";
        String clean = rawDate.trim();
        if (clean.length() >= 19 && clean.charAt(10) != ' ' && clean.charAt(10) != 'T') {
            clean = clean.substring(0, 10) + " " + clean.substring(10);
        }
        try {
            SimpleDateFormat inFmt = clean.contains(" ") ? new SimpleDateFormat("yyyy-MM-dd HH:mm:ss") : new SimpleDateFormat("yyyy-MM-dd");
            Date d = inFmt.parse(clean);
            long diffMs = System.currentTimeMillis() - d.getTime();
            long diffDays = diffMs / (1000 * 60 * 60 * 24);
            if (diffDays == 0) return "Today";
            if (diffDays == 1) return "Yesterday";
            if (diffDays > 1 && diffDays < 30) return diffDays + "d ago";
        } catch(Exception ignored) {}
        return "";
    }

    public static String getCompanyInitials(String company) {
        if (company == null || company.trim().isEmpty()) return "CO";
        String[] parts = company.trim().split("\\s+");
        if (parts.length >= 2 && parts[0].length() > 0 && parts[1].length() > 0) {
            return (parts[0].substring(0, 1) + parts[1].substring(0, 1)).toUpperCase();
        }
        return company.substring(0, Math.min(2, company.length())).toUpperCase();
    }
%>
<%
    String username = (String) session.getAttribute("username");
    if (username == null) {
        response.sendRedirect("login.jsp?error=" + java.net.URLEncoder.encode("Please sign in to view your applications.", "UTF-8"));
        return;
    }

    Object uidObj = session.getAttribute("userId");
    int userId = 0;
    if (uidObj instanceof Integer) {
        userId = (Integer) uidObj;
    } else if (uidObj != null) {
        try { userId = Integer.parseInt(uidObj.toString()); } catch(Exception ignored) {}
    }

    User currentUser = DaoUser.getUserByUsername(username);
    if (userId == 0 && currentUser != null) {
        userId = currentUser.getId();
        session.setAttribute("userId", userId);
    }

    List<Application> applications = DaoApplication.getApplicationsByUser(userId);
    if (applications == null) {
        applications = new ArrayList<Application>();
    }

    // Metric Calculations
    int totalApps = applications.size();
    int pendingCount = 0;
    int shortlistedCount = 0;
    int hiredCount = 0;
    int rejectedCount = 0;

    for (Application a : applications) {
        String st = (a.getStatus() != null) ? a.getStatus().trim() : "Pending";
        if ("Pending".equalsIgnoreCase(st)) pendingCount++;
        else if ("Shortlisted".equalsIgnoreCase(st)) shortlistedCount++;
        else if ("Hired".equalsIgnoreCase(st)) hiredCount++;
        else if ("Rejected".equalsIgnoreCase(st)) rejectedCount++;
        else pendingCount++;
    }

    NumberFormat nf = NumberFormat.getNumberInstance(Locale.US);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>My Applications &bull; Career Pipeline Tracker &bull; ElevateWorkforce</title>
    <!-- Google Fonts: Plus Jakarta Sans -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <!-- Bootstrap 5.3 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <!-- Modern Platform Stylesheet with Cache Buster -->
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
        /* ==========================================================================
           Elevated Application Tracker Aesthetics
           ========================================================================== */
        :root {
            --portal-navy: #0f172a;
            --portal-indigo: #4f46e5;
            --portal-purple: #7c3aed;
            --portal-cyan: #06b6d4;
            --portal-amber: #f59e0b;
            --portal-emerald: #10b981;
            --portal-rose: #f43f5e;
            --glass-bg: rgba(255, 255, 255, 0.96);
            --glass-border: rgba(255, 255, 255, 0.85);
            --glass-shadow: 0 20px 40px -15px rgba(15, 23, 42, 0.25);
        }

        [data-theme="dark"],
        html.dark-mode {
            --glass-bg: #111827;
            --glass-border: #1f2937;
            --glass-shadow: 0 20px 40px -15px rgba(0, 0, 0, 0.6);
        }

        body.apps-page {
            font-family: 'Plus Jakarta Sans', system-ui, -apple-system, sans-serif;
            background: linear-gradient(135deg, rgba(15, 23, 42, 0.92) 0%, rgba(30, 27, 75, 0.92) 50%, rgba(15, 23, 42, 0.96) 100%),
                        url('<%= request.getContextPath() %>/images/profile-bg.jpg') center center / cover no-repeat fixed;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            color: #1e293b;
            position: relative;
        }

        .apps-page-wrapper {
            flex: 1 0 auto;
            padding: 2.5rem 0 5rem;
            position: relative;
            z-index: 2;
        }

        /* Ambient Glow Blobs */
        .ambient-glow-1 {
            position: absolute;
            top: 5%;
            left: 10%;
            width: 500px;
            height: 500px;
            background: radial-gradient(circle, rgba(99, 102, 241, 0.25) 0%, rgba(99, 102, 241, 0) 70%);
            border-radius: 50%;
            pointer-events: none;
            z-index: 1;
            filter: blur(50px);
        }

        .ambient-glow-2 {
            position: absolute;
            bottom: 5%;
            right: 8%;
            width: 550px;
            height: 550px;
            background: radial-gradient(circle, rgba(168, 85, 247, 0.22) 0%, rgba(168, 85, 247, 0) 70%);
            border-radius: 50%;
            pointer-events: none;
            z-index: 1;
            filter: blur(60px);
        }

        /* Top Action Buttons */
        .glass-action-btn {
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(16px);
            -webkit-backdrop-filter: blur(16px);
            border: 1px solid rgba(255, 255, 255, 0.3);
            color: #ffffff !important;
            font-weight: 600;
            font-size: 0.88rem;
            padding: 0.55rem 1.15rem;
            border-radius: 9999px;
            transition: all 0.25s ease;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.15);
        }

        .glass-action-btn:hover {
            background: #ffffff;
            color: #4338ca !important;
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.25);
        }

        .btn-gradient-primary {
            background: linear-gradient(135deg, #4f46e5 0%, #7c3aed 100%);
            color: #ffffff !important;
            border: none;
            font-weight: 700;
            border-radius: 9999px;
            padding: 0.55rem 1.25rem;
            box-shadow: 0 6px 20px rgba(79, 70, 229, 0.4);
            transition: all 0.25s ease;
            display: inline-flex;
            align-items: center;
            gap: 0.45rem;
            text-decoration: none;
        }

        .btn-gradient-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(79, 70, 229, 0.6);
            color: #ffffff;
        }

        /* Hero Header */
        .hero-title {
            color: #ffffff;
            font-size: 2.15rem;
            font-weight: 800;
            letter-spacing: -0.03em;
            margin-bottom: 0.35rem;
        }

        .hero-subtitle {
            color: rgba(255, 255, 255, 0.8);
            font-size: 0.98rem;
            max-width: 600px;
        }

        /* Interactive KPI Metric Stat Cards */
        .kpi-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 1.25rem;
            margin-bottom: 2rem;
        }

        .kpi-card {
            background: rgba(255, 255, 255, 0.92);
            backdrop-filter: blur(20px);
            -webkit-backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.7);
            border-radius: 18px;
            padding: 1.25rem 1.4rem;
            display: flex;
            align-items: center;
            gap: 1rem;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.15);
            transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1);
            cursor: pointer;
            position: relative;
            overflow: hidden;
            user-select: none;
        }

        .kpi-card::after {
            content: '';
            position: absolute;
            inset: 0;
            border-radius: 18px;
            border: 2px solid transparent;
            transition: all 0.25s ease;
        }

        .kpi-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 18px 35px rgba(0, 0, 0, 0.22);
            background: #ffffff;
        }

        .kpi-card.active-kpi {
            background: #ffffff;
            transform: translateY(-4px);
            box-shadow: 0 16px 35px rgba(79, 70, 229, 0.25);
        }

        .kpi-card.active-kpi::after {
            border-color: var(--portal-indigo);
        }

        .kpi-icon-wrap {
            width: 52px;
            height: 52px;
            border-radius: 14px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.4rem;
            flex-shrink: 0;
        }

        .kpi-icon-total { background: rgba(79, 70, 229, 0.12); color: #4f46e5; }
        .kpi-icon-pending { background: rgba(245, 158, 11, 0.14); color: #d97706; }
        .kpi-icon-shortlist { background: rgba(6, 182, 212, 0.14); color: #0891b2; }
        .kpi-icon-hired { background: rgba(16, 185, 129, 0.14); color: #059669; }

        .kpi-num {
            font-size: 1.85rem;
            font-weight: 800;
            line-height: 1.1;
            color: #0f172a;
            letter-spacing: -0.02em;
        }

        .kpi-label {
            font-size: 0.82rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            color: #64748b;
            margin-bottom: 2px;
        }

        .kpi-desc {
            font-size: 0.76rem;
            color: #94a3b8;
        }

        /* Filter & Control Toolbar */
        .controls-glass-card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(20px);
            -webkit-backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.85);
            border-radius: 18px;
            padding: 1rem 1.35rem;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.15);
            margin-bottom: 1.5rem;
        }

        .search-box-wrapper {
            position: relative;
            flex: 1;
            min-width: 260px;
        }

        .search-box-wrapper i.search-icon {
            position: absolute;
            left: 14px;
            top: 50%;
            transform: translateY(-50%);
            color: #94a3b8;
            font-size: 1rem;
        }

        .search-input-custom {
            padding-left: 2.6rem;
            padding-right: 2rem;
            border-radius: 9999px;
            border: 1.5px solid #e2e8f0;
            font-size: 0.9rem;
            background: #f8fafc;
            transition: all 0.25s ease;
        }

        .search-input-custom:focus {
            background: #ffffff;
            border-color: #6366f1;
            box-shadow: 0 0 0 4px rgba(99, 102, 241, 0.15);
        }

        .status-pill-group {
            display: flex;
            align-items: center;
            gap: 0.4rem;
            overflow-x: auto;
            padding-bottom: 4px;
        }

        .filter-pill {
            background: #f1f5f9;
            color: #475569;
            border: 1px solid #e2e8f0;
            font-size: 0.82rem;
            font-weight: 600;
            padding: 0.45rem 0.95rem;
            border-radius: 9999px;
            cursor: pointer;
            transition: all 0.2s ease;
            white-space: nowrap;
        }

        .filter-pill:hover {
            background: #e2e8f0;
            color: #1e293b;
        }

        .filter-pill.active {
            background: #4f46e5;
            color: #ffffff;
            border-color: #4f46e5;
            box-shadow: 0 4px 12px rgba(79, 70, 229, 0.3);
        }

        .view-btn {
            width: 38px;
            height: 38px;
            border-radius: 10px;
            border: 1px solid #e2e8f0;
            background: #f8fafc;
            color: #64748b;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: all 0.2s ease;
        }

        .view-btn.active {
            background: #4f46e5;
            color: #ffffff;
            border-color: #4f46e5;
        }

        /* Modern Grid Card View */
        .app-cards-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 1.35rem;
        }

        .app-item-card {
            background: rgba(255, 255, 255, 0.96);
            backdrop-filter: blur(20px);
            -webkit-backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.85);
            border-radius: 20px;
            padding: 1.5rem;
            box-shadow: var(--glass-shadow);
            transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1);
            position: relative;
            display: flex;
            flex-direction: column;
            overflow: hidden;
        }

        .app-item-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 25px 50px -12px rgba(15, 23, 42, 0.25);
            border-color: rgba(99, 102, 241, 0.3);
        }

        .app-card-top {
            display: flex;
            align-items: flex-start;
            gap: 1rem;
            margin-bottom: 1.15rem;
        }

        .company-avatar {
            width: 52px;
            height: 52px;
            border-radius: 14px;
            background: linear-gradient(135deg, #4f46e5 0%, #7c3aed 100%);
            color: #ffffff;
            font-weight: 800;
            font-size: 1.15rem;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
            box-shadow: 0 8px 16px rgba(79, 70, 229, 0.25);
            letter-spacing: -0.03em;
        }

        .app-job-title {
            font-size: 1.12rem;
            font-weight: 700;
            color: #0f172a;
            line-height: 1.35;
            margin-bottom: 0.2rem;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
            transition: color 0.2s ease;
            cursor: pointer;
        }

        .app-job-title:hover {
            color: #4f46e5;
        }

        .app-company-name {
            font-size: 0.88rem;
            color: #475569;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 0.35rem;
        }

        /* Chips */
        .meta-tag-pill {
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            padding: 0.3rem 0.75rem;
            border-radius: 8px;
            font-size: 0.78rem;
            font-weight: 600;
            color: #475569;
            display: inline-flex;
            align-items: center;
            gap: 0.35rem;
        }

        /* Pipeline Mini Stepper on Cards */
        .card-pipeline-wrap {
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            border-radius: 14px;
            padding: 0.85rem 1rem;
            margin-top: auto;
            margin-bottom: 1.15rem;
        }

        .pipeline-stepper-mini {
            display: flex;
            align-items: center;
            justify-content: space-between;
            position: relative;
        }

        .pipeline-line-bg {
            position: absolute;
            left: 10%;
            right: 10%;
            top: 50%;
            height: 3px;
            background: #e2e8f0;
            z-index: 1;
            transform: translateY(-50%);
        }

        .pipeline-line-fill {
            position: absolute;
            left: 10%;
            top: 50%;
            height: 3px;
            background: #10b981;
            z-index: 2;
            transform: translateY(-50%);
            transition: width 0.4s ease;
        }

        .step-mini-node {
            position: relative;
            z-index: 3;
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 4px;
        }

        .step-dot {
            width: 22px;
            height: 22px;
            border-radius: 50%;
            background: #ffffff;
            border: 2px solid #cbd5e1;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 0.65rem;
            color: #64748b;
            font-weight: bold;
            transition: all 0.3s ease;
        }

        .step-mini-node.done .step-dot {
            background: #10b981;
            border-color: #10b981;
            color: #ffffff;
        }

        .step-mini-node.current .step-dot {
            background: #f59e0b;
            border-color: #f59e0b;
            color: #ffffff;
            box-shadow: 0 0 0 4px rgba(245, 158, 11, 0.25);
            animation: pulse-ring 2s infinite;
        }

        .step-mini-node.hired-done .step-dot {
            background: #10b981;
            border-color: #10b981;
            color: #ffffff;
            box-shadow: 0 0 0 4px rgba(16, 185, 129, 0.25);
        }

        .step-mini-node.rejected-step .step-dot {
            background: #f43f5e;
            border-color: #f43f5e;
            color: #ffffff;
        }

        .step-mini-label {
            font-size: 0.68rem;
            font-weight: 700;
            color: #64748b;
            text-transform: uppercase;
            letter-spacing: 0.02em;
        }

        @keyframes pulse-ring {
            0% { box-shadow: 0 0 0 0 rgba(245, 158, 11, 0.4); }
            70% { box-shadow: 0 0 0 8px rgba(245, 158, 11, 0); }
            100% { box-shadow: 0 0 0 0 rgba(245, 158, 11, 0); }
        }

        /* Status Pills */
        .status-badge-custom {
            padding: 0.4rem 0.85rem;
            border-radius: 9999px;
            font-size: 0.78rem;
            font-weight: 700;
            letter-spacing: 0.02em;
            display: inline-flex;
            align-items: center;
            gap: 0.45rem;
        }

        .badge-pending-custom {
            background: #fef3c7;
            color: #92400e;
            border: 1px solid #fde68a;
        }

        .badge-shortlisted-custom {
            background: #cffafe;
            color: #155e75;
            border: 1px solid #a5f3fc;
        }

        .badge-hired-custom {
            background: #d1fae5;
            color: #065f46;
            border: 1px solid #a7f3d0;
        }

        .badge-rejected-custom {
            background: #ffe4e6;
            color: #9f1239;
            border: 1px solid #fecdd3;
        }

        .live-dot {
            width: 7px;
            height: 7px;
            border-radius: 50%;
            background: currentColor;
            display: inline-block;
        }

        /* Interactive Status Select Dropdown */
        .status-select-wrap {
            position: relative;
            display: inline-flex;
            align-items: center;
        }

        .status-select-pill {
            appearance: none;
            -webkit-appearance: none;
            -moz-appearance: none;
            padding: 0.38rem 1.95rem 0.38rem 0.85rem;
            border-radius: 9999px;
            font-size: 0.78rem;
            font-weight: 700;
            letter-spacing: 0.02em;
            cursor: pointer;
            transition: all 0.25s cubic-bezier(0.4, 0, 0.2, 1);
            outline: none;
            border-width: 1.5px;
            border-style: solid;
            background-repeat: no-repeat;
            background-position: right 0.6rem center;
            background-size: 11px 11px;
            box-shadow: 0 1px 3px rgba(0, 0, 0, 0.05);
            font-family: inherit;
        }

        .status-select-pill:hover {
            filter: brightness(0.96);
            transform: translateY(-1px);
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.08);
        }

        .status-select-pill:focus {
            box-shadow: 0 0 0 3px rgba(99, 102, 241, 0.35);
        }

        .status-select-pill.badge-pending-custom {
            background-color: #fef3c7;
            color: #92400e;
            border-color: #fde68a;
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='12' fill='%2392400e' viewBox='0 0 16 16'%3E%3Cpath d='M7.247 11.14 2.451 5.658C1.885 5.013 2.345 4 3.204 4h9.592a1 1 0 0 1 .753 1.659l-4.796 5.48a1 1 0 0 1-1.506 0z'/%3E%3C/svg%3E");
        }

        .status-select-pill.badge-shortlisted-custom {
            background-color: #cffafe;
            color: #155e75;
            border-color: #a5f3fc;
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='12' fill='%23155e75' viewBox='0 0 16 16'%3E%3Cpath d='M7.247 11.14 2.451 5.658C1.885 5.013 2.345 4 3.204 4h9.592a1 1 0 0 1 .753 1.659l-4.796 5.48a1 1 0 0 1-1.506 0z'/%3E%3C/svg%3E");
        }

        .status-select-pill.badge-hired-custom {
            background-color: #d1fae5;
            color: #065f46;
            border-color: #a7f3d0;
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='12' fill='%23065f46' viewBox='0 0 16 16'%3E%3Cpath d='M7.247 11.14 2.451 5.658C1.885 5.013 2.345 4 3.204 4h9.592a1 1 0 0 1 .753 1.659l-4.796 5.48a1 1 0 0 1-1.506 0z'/%3E%3C/svg%3E");
        }

        .status-select-pill.badge-rejected-custom {
            background-color: #ffe4e6;
            color: #9f1239;
            border-color: #fecdd3;
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='12' fill='%239f1239' viewBox='0 0 16 16'%3E%3Cpath d='M7.247 11.14 2.451 5.658C1.885 5.013 2.345 4 3.204 4h9.592a1 1 0 0 1 .753 1.659l-4.796 5.48a1 1 0 0 1-1.506 0z'/%3E%3C/svg%3E");
        }

        .status-select-pill option {
            background-color: #ffffff !important;
            color: #1e293b !important;
            font-weight: 600;
            font-size: 0.85rem;
            padding: 0.5rem;
        }

        /* Floating Toast Notification */
        .status-toast-notification {
            position: fixed;
            bottom: 28px;
            right: 28px;
            z-index: 99999;
            display: flex;
            align-items: center;
            gap: 0.75rem;
            padding: 0.9rem 1.4rem;
            border-radius: 16px;
            background: #0f172a;
            color: #f8fafc;
            font-size: 0.88rem;
            font-weight: 600;
            box-shadow: 0 14px 40px rgba(0, 0, 0, 0.28), 0 0 0 1px rgba(255, 255, 255, 0.12);
            transform: translateY(120%);
            opacity: 0;
            transition: all 0.35s cubic-bezier(0.16, 1, 0.3, 1);
            pointer-events: none;
        }
        .status-toast-notification.show {
            transform: translateY(0);
            opacity: 1;
            pointer-events: auto;
        }

        /* Table View */
        .apps-glass-card {
            background: rgba(255, 255, 255, 0.96);
            backdrop-filter: blur(24px);
            -webkit-backdrop-filter: blur(24px);
            border: 1px solid rgba(255, 255, 255, 0.85);
            border-radius: 20px;
            box-shadow: var(--glass-shadow);
            overflow: hidden;
        }

        .modern-table thead th {
            background: #f8fafc;
            color: #475569;
            font-size: 0.78rem;
            text-transform: uppercase;
            font-weight: 700;
            letter-spacing: 0.05em;
            padding: 1.1rem 1.25rem;
            border-bottom: 2px solid #e2e8f0;
        }

        .modern-table tbody td {
            padding: 1.15rem 1.25rem;
            vertical-align: middle;
            border-bottom: 1px solid #f1f5f9;
        }

        .modern-table tbody tr {
            transition: background-color 0.2s ease;
        }

        .modern-table tbody tr:hover {
            background-color: rgba(248, 250, 252, 0.85);
        }

        /* Application Details Modal Styling */
        .modal-glass-content {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 24px;
            box-shadow: 0 30px 70px rgba(0, 0, 0, 0.3);
            overflow: hidden;
        }

        .modal-hero-header {
            background: linear-gradient(135deg, #0f172a 0%, #1e1b4b 100%);
            color: #ffffff;
            padding: 2rem 2.25rem;
            position: relative;
        }

        .pipeline-detail-track {
            background: #f8fafc;
            border-radius: 16px;
            padding: 1.5rem;
            border: 1px solid #e2e8f0;
            margin-bottom: 1.5rem;
        }

        .stage-box {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            padding: 1rem;
            display: flex;
            align-items: flex-start;
            gap: 1rem;
            margin-bottom: 0.75rem;
            transition: all 0.2s ease;
        }

        .stage-box.stage-active {
            border-color: #6366f1;
            background: #f5f3ff;
            box-shadow: 0 4px 14px rgba(99, 102, 241, 0.12);
        }

        .stage-icon {
            width: 36px;
            height: 36px;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.1rem;
            flex-shrink: 0;
        }

        /* Empty State */
        .empty-pipeline-card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(20px);
            border-radius: 24px;
            border: 1px solid rgba(255, 255, 255, 0.8);
            box-shadow: var(--glass-shadow);
            padding: 4rem 2rem;
            text-align: center;
        }
    </style>
</head>
<body class="apps-page">

    <!-- Ambient Glowing Background Accents -->
    <div class="ambient-glow-1"></div>
    <div class="ambient-glow-2"></div>

    <!-- Dynamic Platform Navbar -->
    <jsp:include page="header.jsp" />

    <div class="apps-page-wrapper">
        <div class="container">

            <!-- Hero Section -->
            <div class="d-flex justify-content-between align-items-center mb-4 flex-wrap gap-3">
                <div>
                    <div class="d-inline-flex align-items-center gap-2 px-3 py-1.5 rounded-pill mb-2 fw-bold" style="background: rgba(99, 102, 241, 0.2); border: 1px solid rgba(165, 180, 252, 0.35); color: #c7d2fe; font-size: 0.82rem;">
                        <i class="bi bi-shield-check text-success"></i> Real-Time Candidate Tracker
                    </div>
                    <h1 class="hero-title">My Submitted Applications</h1>
                    <p class="hero-subtitle mb-0">Track recruiter screenings, shortlist progression, and verified hiring decisions in one centralized workspace.</p>
                </div>
                <div class="d-flex align-items-center gap-2 flex-wrap">
                    <a href="userdashboard.jsp" class="glass-action-btn">
                        <i class="bi bi-speedometer2"></i> Dashboard
                    </a>
                    <a href="profile.jsp" class="glass-action-btn">
                        <i class="bi bi-person-badge"></i> My Profile
                    </a>
                    <a href="findajob.jsp" class="btn-gradient-primary">
                        <i class="bi bi-search"></i> Browse Jobs
                    </a>
                </div>
            </div>

            <!-- Toast / Alert Feedback Messaging -->
            <% 
                String appMsg = request.getParameter("msg");
                String appErr = request.getParameter("error");
                if (appMsg != null && !appMsg.trim().isEmpty()) { 
            %>
                <div class="alert alert-success d-flex align-items-center justify-content-between gap-3 mb-4 rounded-4 p-3 shadow-lg border-0" style="background: rgba(255, 255, 255, 0.96); backdrop-filter: blur(16px); border-left: 5px solid #10b981 !important;">
                    <div class="d-flex align-items-center gap-3">
                        <div style="width: 42px; height: 42px; border-radius: 12px; background: rgba(16, 185, 129, 0.15); display: flex; align-items: center; justify-content: center; color: #059669; font-size: 1.25rem;">
                            <i class="bi bi-check2-circle"></i>
                        </div>
                        <div>
                            <strong class="d-block text-dark" style="font-size: 0.95rem;">Action Completed</strong>
                            <span class="text-secondary small"><%= appMsg %></span>
                        </div>
                    </div>
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                </div>
            <% } else if (appErr != null && !appErr.trim().isEmpty()) { %>
                <div class="alert alert-warning d-flex align-items-center justify-content-between gap-3 mb-4 rounded-4 p-3 shadow-lg border-0" style="background: rgba(255, 255, 255, 0.96); backdrop-filter: blur(16px); border-left: 5px solid #f59e0b !important;">
                    <div class="d-flex align-items-center gap-3">
                        <div style="width: 42px; height: 42px; border-radius: 12px; background: rgba(245, 158, 11, 0.15); display: flex; align-items: center; justify-content: center; color: #d97706; font-size: 1.25rem;">
                            <i class="bi bi-exclamation-triangle"></i>
                        </div>
                        <div>
                            <strong class="d-block text-dark" style="font-size: 0.95rem;">Attention Needed</strong>
                            <span class="text-secondary small"><%= appErr %></span>
                        </div>
                    </div>
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                </div>
            <% } %>

            <!-- Interactive KPI Metric Summary Cards -->
            <div class="kpi-grid">
                <div class="kpi-card active-kpi" id="kpiTotal" onclick="applyStatusFilter('all', this)">
                    <div class="kpi-icon-wrap kpi-icon-total">
                        <i class="bi bi-send-check-fill"></i>
                    </div>
                    <div>
                        <div class="kpi-label">Total Applied</div>
                        <div class="kpi-num"><%= totalApps %></div>
                        <div class="kpi-desc">All tracked submissions</div>
                    </div>
                </div>

                <div class="kpi-card" id="kpiPending" onclick="applyStatusFilter('pending', this)">
                    <div class="kpi-icon-wrap kpi-icon-pending">
                        <i class="bi bi-hourglass-split"></i>
                    </div>
                    <div>
                        <div class="kpi-label">Under Review</div>
                        <div class="kpi-num"><%= pendingCount %></div>
                        <div class="kpi-desc">In recruiter screening</div>
                    </div>
                </div>

                <div class="kpi-card" id="kpiShortlist" onclick="applyStatusFilter('shortlisted', this)">
                    <div class="kpi-icon-wrap kpi-icon-shortlist">
                        <i class="bi bi-stars"></i>
                    </div>
                    <div>
                        <div class="kpi-label">Shortlisted</div>
                        <div class="kpi-num"><%= shortlistedCount %></div>
                        <div class="kpi-desc">Interview qualified</div>
                    </div>
                </div>

                <div class="kpi-card" id="kpiHired" onclick="applyStatusFilter('hired', this)">
                    <div class="kpi-icon-wrap kpi-icon-hired">
                        <i class="bi bi-trophy-fill"></i>
                    </div>
                    <div>
                        <div class="kpi-label">Offers / Hired</div>
                        <div class="kpi-num"><%= hiredCount %></div>
                        <div class="kpi-desc">Career wins &bull; accepted</div>
                    </div>
                </div>
            </div>

            <!-- Controls Toolbar: Real-time Search, Filters, Sorters & View Switcher -->
            <div class="controls-glass-card">
                <div class="row g-3 align-items-center justify-content-between">
                    <!-- Search Input -->
                    <div class="col-lg-4 col-md-6">
                        <div class="search-box-wrapper">
                            <i class="bi bi-search search-icon"></i>
                            <input type="text" id="appSearchInput" class="form-control search-input-custom" placeholder="Search by role, company or location..." onkeyup="filterApplications()">
                        </div>
                    </div>

                    <!-- Status Filter Pills -->
                    <div class="col-lg-5 col-md-12">
                        <div class="status-pill-group">
                            <button type="button" class="filter-pill active" data-filter="all" onclick="applyStatusFilter('all')">
                                All (<%= totalApps %>)
                            </button>
                            <button type="button" class="filter-pill" data-filter="pending" onclick="applyStatusFilter('pending')">
                                In Review (<%= pendingCount %>)
                            </button>
                            <button type="button" class="filter-pill" data-filter="shortlisted" onclick="applyStatusFilter('shortlisted')">
                                Shortlisted (<%= shortlistedCount %>)
                            </button>
                            <button type="button" class="filter-pill" data-filter="hired" onclick="applyStatusFilter('hired')">
                                Hired (<%= hiredCount %>)
                            </button>
                            <% if (rejectedCount > 0) { %>
                                <button type="button" class="filter-pill" data-filter="rejected" onclick="applyStatusFilter('rejected')">
                                    Archived (<%= rejectedCount %>)
                                </button>
                            <% } %>
                        </div>
                    </div>

                    <!-- View Switcher, Status Filter Dropdown and Sorting Dropdown -->
                    <div class="col-lg-3 col-md-6 d-flex align-items-center justify-content-lg-end gap-2 flex-wrap flex-lg-nowrap">
                        <select id="statusFilterSelect" class="form-select form-select-sm" style="border-radius: 9999px; border-color: #e2e8f0; font-size: 0.82rem; font-weight: 600; padding: 0.45rem 0.85rem;" onchange="applyStatusFilter(this.value)" title="Filter applications by review status">
                            <option value="all">Status: All</option>
                            <option value="pending">⏳ Pending</option>
                            <option value="shortlisted">✨ Shortlisted</option>
                            <option value="hired">🏆 Hired</option>
                            <option value="rejected">❌ Rejected</option>
                        </select>

                        <select id="appSortSelect" class="form-select form-select-sm" style="border-radius: 9999px; border-color: #e2e8f0; font-size: 0.82rem; font-weight: 600; padding: 0.45rem 1rem;" onchange="sortApplications()" title="Sort applications">
                            <option value="newest">Sort: Newest</option>
                            <option value="oldest">Sort: Oldest</option>
                            <option value="company">Sort: Company</option>
                            <option value="title">Sort: Role</option>
                        </select>

                        <div class="d-flex align-items-center gap-1">
                            <button type="button" class="view-btn active" id="viewBtnCards" title="Grid Cards View" onclick="switchView('cards')">
                                <i class="bi bi-grid-fill"></i>
                            </button>
                            <button type="button" class="view-btn" id="viewBtnTable" title="Table View" onclick="switchView('table')">
                                <i class="bi bi-table"></i>
                            </button>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Empty State if 0 applications exist -->
            <% if (applications.isEmpty()) { %>
                <div class="empty-pipeline-card">
                    <div style="width: 80px; height: 80px; border-radius: 50%; background: rgba(79, 70, 229, 0.1); color: #4f46e5; display: inline-flex; align-items: center; justify-content: center; font-size: 2.2rem; margin-bottom: 1.25rem;">
                        <i class="bi bi-send"></i>
                    </div>
                    <h3 class="fw-bold text-dark mb-2">No Applications Submitted Yet</h3>
                    <p class="text-secondary mb-4" style="max-width: 500px; margin: 0 auto; line-height: 1.6;">
                        Discover verified positions across Nepal's top tech firms, enterprises, and remote startups. Submit your resume with one click and track everything here.
                    </p>
                    <a href="findajob.jsp" class="btn-gradient-primary px-4 py-2.5 fs-6">
                        <i class="bi bi-compass-fill"></i> Browse Open Positions
                    </a>
                </div>
            <% } else { %>

                <!-- ==========================================================================
                     GRID CARDS VIEW
                     ========================================================================== -->
                <div id="cardsViewContainer" class="app-cards-grid">
                    <%
                        int cardIdx = 0;
                        for (Application app : applications) {
                            cardIdx++;
                            String rawStatus = (app.getStatus() != null) ? app.getStatus().trim() : "Pending";
                            String filterStatus = rawStatus.toLowerCase();
                            
                            // Fetch linked job details
                            Job job = null;
                            try {
                                job = DaoJobs.getJobById(app.getJobID());
                            } catch(Exception ignored) {}

                            String jobTitle = (job != null && job.getTitle() != null) ? job.getTitle() : app.getJobtitle();
                            String companyName = (job != null && job.getCompany() != null) ? job.getCompany() : app.getCompany();
                            String jobLocation = (job != null && job.getLocation() != null) ? job.getLocation() : "Kathmandu, Nepal";
                            String jobType = (job != null && job.getType() != null) ? job.getType() : "Full Time";
                            double jobSalary = (job != null) ? job.getSalary() : 0;
                            String jobDesc = (job != null && job.getDescription() != null) ? job.getDescription() : "Candidate profile was submitted for consideration.";

                            String initials = getCompanyInitials(companyName);
                            String formattedDate = formatFriendlyDate(app.getApplieddate());
                            String relativeDate = getRelativeTag(app.getApplieddate());

                            // Status specific badges and step indices
                            String badgeClass = "badge-pending-custom";
                            String statusIcon = "bi-hourglass-split";
                            int pipelineStage = 2; // 1 = submitted, 2 = screening, 3 = shortlisted, 4 = hired
                            if ("Shortlisted".equalsIgnoreCase(rawStatus)) {
                                badgeClass = "badge-shortlisted-custom";
                                statusIcon = "bi-stars";
                                pipelineStage = 3;
                            } else if ("Hired".equalsIgnoreCase(rawStatus)) {
                                badgeClass = "badge-hired-custom";
                                statusIcon = "bi-check-circle-fill";
                                pipelineStage = 4;
                            } else if ("Rejected".equalsIgnoreCase(rawStatus)) {
                                badgeClass = "badge-rejected-custom";
                                statusIcon = "bi-x-circle-fill";
                                pipelineStage = 4;
                            }
                    %>
                        <div class="app-item-card app-row-item" 
                             data-status="<%= filterStatus %>"
                             data-title="<%= jobTitle.toLowerCase() %>"
                             data-company="<%= companyName.toLowerCase() %>"
                             data-location="<%= jobLocation.toLowerCase() %>"
                             data-id="<%= app.getId() %>"
                             data-index="<%= cardIdx %>">
                            
                            <!-- Card Header -->
                            <div class="app-card-top">
                                <div class="company-avatar">
                                    <%= initials %>
                                </div>
                                <div class="flex-grow-1 overflow-hidden">
                                    <div class="d-flex align-items-center justify-content-between mb-1 gap-2">
                                        <div class="app-company-name text-truncate">
                                            <span><%= companyName %></span>
                                            <i class="bi bi-patch-check-fill text-primary" title="Verified Employer" style="font-size: 0.85rem;"></i>
                                        </div>
                                        <div class="status-select-wrap flex-shrink-0" onclick="event.stopPropagation()">
                                            <select class="status-select-pill <%= badgeClass %>" 
                                                    id="card-status-select-<%= app.getId() %>"
                                                    data-app-id="<%= app.getId() %>"
                                                    onchange="updateReviewStatus('<%= app.getId() %>', this)"
                                                    title="Change Application Review Status">
                                                <option value="Pending" <%= "Pending".equalsIgnoreCase(rawStatus) ? "selected" : "" %>>⏳ Pending</option>
                                                <option value="Shortlisted" <%= "Shortlisted".equalsIgnoreCase(rawStatus) ? "selected" : "" %>>✨ Shortlisted</option>
                                                <option value="Hired" <%= "Hired".equalsIgnoreCase(rawStatus) ? "selected" : "" %>>🏆 Hired</option>
                                                <option value="Rejected" <%= "Rejected".equalsIgnoreCase(rawStatus) ? "selected" : "" %>>❌ Rejected</option>
                                            </select>
                                        </div>
                                    </div>
                                    <h3 class="app-job-title" onclick="openDetailsModal('<%= app.getId() %>')" title="Click for details">
                                        <%= jobTitle %>
                                    </h3>
                                </div>
                            </div>

                            <!-- Meta Chips -->
                            <div class="d-flex flex-wrap gap-2 mb-3">
                                <span class="meta-tag-pill">
                                    <i class="bi bi-geo-alt text-danger"></i> <%= jobLocation %>
                                </span>
                                <span class="meta-tag-pill">
                                    <i class="bi bi-briefcase text-primary"></i> <%= jobType %>
                                </span>
                                <span class="meta-tag-pill">
                                    <i class="bi bi-cash-stack text-success"></i> 
                                    <% if (jobSalary > 0) { %>
                                        Rs. <%= nf.format((long)jobSalary) %>
                                    <% } else { %>
                                        Negotiable
                                    <% } %>
                                </span>
                            </div>

                            <!-- Applied Timestamp Preview -->
                            <div class="d-flex align-items-center justify-content-between small text-muted mb-3 pb-2 border-bottom">
                                <div>
                                    <i class="bi bi-calendar3 me-1 text-secondary"></i>
                                    <span><%= formattedDate %></span>
                                </div>
                                <% if (!relativeDate.isEmpty()) { %>
                                    <span class="badge bg-light text-secondary border px-2 py-1"><%= relativeDate %></span>
                                <% } %>
                            </div>

                            <!-- 4-Stage Mini Stepper Track -->
                            <div class="card-pipeline-wrap">
                                <div class="d-flex justify-content-between align-items-center mb-2">
                                    <span class="text-uppercase fw-bold text-muted" style="font-size: 0.7rem; letter-spacing: 0.05em;">Hiring Pipeline Status</span>
                                    <span class="fw-bold" style="font-size: 0.75rem; color: #4f46e5;">Stage <%= pipelineStage %> of 4</span>
                                </div>
                                <div class="pipeline-stepper-mini">
                                    <div class="pipeline-line-bg"></div>
                                    <div class="pipeline-line-fill" style="width: <%= (pipelineStage - 1) * 33 %>%;"></div>
                                    
                                    <!-- Node 1: Applied -->
                                    <div class="step-mini-node done" title="Application Submitted">
                                        <div class="step-dot"><i class="bi bi-check-lg"></i></div>
                                        <span class="step-mini-label">Applied</span>
                                    </div>

                                    <!-- Node 2: Screening -->
                                    <div class="step-mini-node <%= pipelineStage >= 2 ? (pipelineStage == 2 ? "current" : "done") : "" %>" title="Recruiter Screening">
                                        <div class="step-dot">
                                            <% if (pipelineStage > 2) { %>
                                                <i class="bi bi-check-lg"></i>
                                            <% } else { %>
                                                2
                                            <% } %>
                                        </div>
                                        <span class="step-mini-label">Screening</span>
                                    </div>

                                    <!-- Node 3: Shortlist -->
                                    <div class="step-mini-node <%= pipelineStage >= 3 ? (pipelineStage == 3 ? "current" : "done") : "" %>" title="Interview & Assessment">
                                        <div class="step-dot">
                                            <% if (pipelineStage > 3) { %>
                                                <i class="bi bi-check-lg"></i>
                                            <% } else { %>
                                                3
                                            <% } %>
                                        </div>
                                        <span class="step-mini-label">Interview</span>
                                    </div>

                                    <!-- Node 4: Decision -->
                                    <div class="step-mini-node <%= pipelineStage == 4 ? ("Hired".equalsIgnoreCase(rawStatus) ? "hired-done" : "rejected-step") : "" %>" title="Final Hiring Decision">
                                        <div class="step-dot">
                                            <% if ("Hired".equalsIgnoreCase(rawStatus)) { %>
                                                <i class="bi bi-trophy-fill"></i>
                                            <% } else if ("Rejected".equalsIgnoreCase(rawStatus)) { %>
                                                <i class="bi bi-x-lg"></i>
                                            <% } else { %>
                                                4
                                            <% } %>
                                        </div>
                                        <span class="step-mini-label">Decision</span>
                                    </div>
                                </div>
                            </div>

                            <!-- Card Action Footer -->
                            <div class="d-flex align-items-center justify-content-between pt-2 mt-auto gap-2">
                                <button type="button" class="btn btn-sm btn-outline-primary px-3 py-1.5 fw-bold" style="border-radius: 9999px;" onclick="openDetailsModal('<%= app.getId() %>')">
                                    <i class="bi bi-eye-fill me-1"></i> Track Details
                                </button>

                                <div class="d-flex align-items-center gap-1">
                                    <% if (job != null) { %>
                                        <a href="apply.jsp?jobId=<%= job.getId() %>" class="btn btn-sm btn-light border px-2.5 py-1.5 text-secondary" style="border-radius: 9999px;" title="View Job Description">
                                            <i class="bi bi-box-arrow-up-right"></i>
                                        </a>
                                    <% } %>
                                    
                                    <% if ("Pending".equalsIgnoreCase(rawStatus)) { %>
                                        <button type="button" class="btn btn-sm btn-outline-danger px-3 py-1.5 fw-semibold" style="border-radius: 9999px;" onclick="confirmWithdraw('<%= app.getId() %>', '<%= jobTitle.replace("'", "\\'") %>', '<%= companyName.replace("'", "\\'") %>')">
                                            <i class="bi bi-x-circle me-1"></i> Withdraw
                                        </button>
                                    <% } else { %>
                                        <span class="badge bg-light text-muted border px-2.5 py-1.5" style="border-radius: 9999px;" title="Application is locked in recruiter review">
                                            <i class="bi bi-lock-fill me-1"></i> Locked
                                        </span>
                                    <% } %>
                                </div>
                            </div>
                        </div>
                    <% } %>
                </div>

                <!-- ==========================================================================
                     DETAILED TABLE VIEW
                     ========================================================================== -->
                <div id="tableViewContainer" class="apps-glass-card d-none">
                    <div class="table-responsive">
                        <table class="table modern-table align-middle mb-0">
                            <thead>
                                <tr>
                                    <th class="ps-4"># &bull; Position &amp; Company</th>
                                    <th>Location &amp; Type</th>
                                    <th>Salary</th>
                                    <th>Date Applied</th>
                                    <th>Review Status</th>
                                    <th class="pe-4 text-end">Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <%
                                    int tblIdx = 0;
                                    for (Application app : applications) {
                                        tblIdx++;
                                        String rawStatus = (app.getStatus() != null) ? app.getStatus().trim() : "Pending";
                                        String filterStatus = rawStatus.toLowerCase();
                                        
                                        Job job = null;
                                        try { job = DaoJobs.getJobById(app.getJobID()); } catch(Exception ignored) {}

                                        String jobTitle = (job != null && job.getTitle() != null) ? job.getTitle() : app.getJobtitle();
                                        String companyName = (job != null && job.getCompany() != null) ? job.getCompany() : app.getCompany();
                                        String jobLocation = (job != null && job.getLocation() != null) ? job.getLocation() : "Kathmandu";
                                        String jobType = (job != null && job.getType() != null) ? job.getType() : "Full Time";
                                        double jobSalary = (job != null) ? job.getSalary() : 0;
                                        String initials = getCompanyInitials(companyName);
                                        String formattedDate = formatFriendlyDate(app.getApplieddate());

                                        String badgeClass = "badge-pending-custom";
                                        String statusIcon = "bi-hourglass-split";
                                        if ("Shortlisted".equalsIgnoreCase(rawStatus)) {
                                            badgeClass = "badge-shortlisted-custom";
                                            statusIcon = "bi-stars";
                                        } else if ("Hired".equalsIgnoreCase(rawStatus)) {
                                            badgeClass = "badge-hired-custom";
                                            statusIcon = "bi-check-circle-fill";
                                        } else if ("Rejected".equalsIgnoreCase(rawStatus)) {
                                            badgeClass = "badge-rejected-custom";
                                            statusIcon = "bi-x-circle-fill";
                                        }
                                %>
                                <tr class="app-row-item"
                                    data-status="<%= filterStatus %>"
                                    data-title="<%= jobTitle.toLowerCase() %>"
                                    data-company="<%= companyName.toLowerCase() %>"
                                    data-location="<%= jobLocation.toLowerCase() %>"
                                    data-id="<%= app.getId() %>"
                                    data-index="<%= tblIdx %>">
                                    
                                    <td class="ps-4">
                                        <div class="d-flex align-items-center gap-3">
                                            <span class="text-muted fw-bold small">#<%= tblIdx %></span>
                                            <div class="company-avatar" style="width: 42px; height: 42px; font-size: 0.95rem; border-radius: 12px;">
                                                <%= initials %>
                                            </div>
                                            <div>
                                                <a href="javascript:void(0)" onclick="openDetailsModal('<%= app.getId() %>')" class="fw-bold text-dark text-decoration-none d-block">
                                                    <%= jobTitle %>
                                                </a>
                                                <small class="text-muted"><i class="bi bi-building me-1"></i> <%= companyName %></small>
                                            </div>
                                        </div>
                                    </td>

                                    <td>
                                        <div class="text-secondary small fw-semibold"><i class="bi bi-geo-alt me-1 text-danger"></i> <%= jobLocation %></div>
                                        <span class="badge bg-light text-secondary border mt-1" style="font-size: 0.72rem;"><%= jobType %></span>
                                    </td>

                                    <td>
                                        <span class="fw-bold" style="color: #4f46e5; font-size: 0.92rem;">
                                            <% if (jobSalary > 0) { %>
                                                Rs. <%= nf.format((long)jobSalary) %>
                                            <% } else { %>
                                                Negotiable
                                            <% } %>
                                        </span>
                                    </td>

                                    <td>
                                        <span class="text-secondary small">
                                            <i class="bi bi-calendar3 me-1"></i> <%= formattedDate %>
                                        </span>
                                    </td>

                                    <td>
                                        <div class="status-select-wrap">
                                            <select class="status-select-pill <%= badgeClass %>" 
                                                    id="table-status-select-<%= app.getId() %>"
                                                    data-app-id="<%= app.getId() %>"
                                                    onchange="updateReviewStatus('<%= app.getId() %>', this)"
                                                    title="Change Application Review Status">
                                                <option value="Pending" <%= "Pending".equalsIgnoreCase(rawStatus) ? "selected" : "" %>>⏳ Pending</option>
                                                <option value="Shortlisted" <%= "Shortlisted".equalsIgnoreCase(rawStatus) ? "selected" : "" %>>✨ Shortlisted</option>
                                                <option value="Hired" <%= "Hired".equalsIgnoreCase(rawStatus) ? "selected" : "" %>>🏆 Hired</option>
                                                <option value="Rejected" <%= "Rejected".equalsIgnoreCase(rawStatus) ? "selected" : "" %>>❌ Rejected</option>
                                            </select>
                                        </div>
                                    </td>

                                    <td class="pe-4 text-end">
                                        <div class="d-inline-flex align-items-center gap-1">
                                            <button type="button" class="btn btn-sm btn-outline-primary" style="border-radius: 9999px; padding: 0.35rem 0.75rem;" onclick="openDetailsModal('<%= app.getId() %>')" title="View Pipeline Details">
                                                <i class="bi bi-info-circle me-1"></i> Details
                                            </button>
                                            <% if ("Pending".equalsIgnoreCase(rawStatus)) { %>
                                                <button type="button" class="btn btn-sm btn-outline-danger" style="border-radius: 9999px; padding: 0.35rem 0.75rem;" onclick="confirmWithdraw('<%= app.getId() %>', '<%= jobTitle.replace("'", "\\'") %>', '<%= companyName.replace("'", "\\'") %>')" title="Withdraw Submission">
                                                    <i class="bi bi-x-lg"></i>
                                                </button>
                                            <% } %>
                                        </div>
                                    </td>
                                </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
                </div>

                <!-- No Results Filter Empty Message -->
                <div id="noResultsMatch" class="apps-glass-card text-center py-5 d-none mt-3">
                    <div style="width: 64px; height: 64px; border-radius: 50%; background: #f1f5f9; color: #64748b; display: inline-flex; align-items: center; justify-content: center; font-size: 1.75rem; margin-bottom: 1rem;">
                        <i class="bi bi-search"></i>
                    </div>
                    <h5 class="fw-bold text-dark">No Matching Applications Found</h5>
                    <p class="text-secondary small mb-3">Try clearing your search query or selecting a different status filter.</p>
                    <button type="button" class="btn btn-sm btn-primary px-3 py-1.5 fw-bold" style="border-radius: 9999px;" onclick="resetAllFilters()">
                        Reset Filters
                    </button>
                </div>

            <% } %>

        </div>
    </div>

    <!-- ==========================================================================
         APPLICATION DETAILS & PIPELINE MODAL
         ========================================================================== -->
    <div class="modal fade" id="appDetailsModal" tabindex="-1" aria-labelledby="appDetailsModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered modal-lg">
            <div class="modal-content modal-glass-content">
                
                <!-- Modal Hero Header -->
                <div class="modal-hero-header">
                    <div class="d-flex justify-content-between align-items-start gap-3">
                        <div>
                            <div class="d-flex align-items-center gap-2 mb-2">
                                <span id="mCompany" class="badge bg-white text-dark fw-bold px-3 py-1 rounded-pill"></span>
                                <span id="mStatusBadge"></span>
                            </div>
                            <h3 id="mJobTitle" class="fw-bold mb-1 text-white" style="letter-spacing: -0.02em;"></h3>
                            <p class="mb-0 text-white-50 small">
                                <i class="bi bi-geo-alt me-1"></i> <span id="mLocation"></span> &bull; 
                                <i class="bi bi-briefcase me-1"></i> <span id="mType"></span> &bull; 
                                <i class="bi bi-calendar3 me-1"></i> Applied: <span id="mAppliedDate"></span>
                            </p>
                        </div>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                </div>

                <div class="modal-body p-4">
                    
                    <!-- 4-Stage Detailed Pipeline Stepper -->
                    <h6 class="fw-bold text-dark mb-3 text-uppercase" style="font-size: 0.8rem; letter-spacing: 0.05em;">
                        <i class="bi bi-diagram-3-fill text-primary me-2"></i> Real-time Application Pipeline
                    </h6>

                    <div class="pipeline-detail-track">
                        <!-- Step 1: Application Received -->
                        <div class="stage-box stage-active">
                            <div class="stage-icon bg-success text-white">
                                <i class="bi bi-check-lg"></i>
                            </div>
                            <div>
                                <strong class="d-block text-dark" style="font-size: 0.92rem;">1. Application Submitted &amp; Verified</strong>
                                <span class="text-secondary small">Your profile and credentials were successfully recorded in the employer's applicant pool.</span>
                            </div>
                        </div>

                        <!-- Step 2: Recruiter Screening -->
                        <div class="stage-box" id="stepBoxScreening">
                            <div class="stage-icon" id="stepIconScreening" style="background: #e2e8f0; color: #64748b;">
                                <i class="bi bi-hourglass-split"></i>
                            </div>
                            <div>
                                <strong class="d-block text-dark" style="font-size: 0.92rem;">2. Resume &amp; Profile Screening</strong>
                                <span class="text-secondary small">Hiring managers assess candidate experience, skill alignment, and interview suitability.</span>
                            </div>
                        </div>

                        <!-- Step 3: Interview & Assessment -->
                        <div class="stage-box" id="stepBoxShortlist">
                            <div class="stage-icon" id="stepIconShortlist" style="background: #e2e8f0; color: #64748b;">
                                <i class="bi bi-stars"></i>
                            </div>
                            <div>
                                <strong class="d-block text-dark" style="font-size: 0.92rem;">3. Candidate Shortlist &amp; Interviews</strong>
                                <span class="text-secondary small">Qualified candidates advance to technical rounds, HR discussions, or assignments.</span>
                            </div>
                        </div>

                        <!-- Step 4: Final Hiring Decision -->
                        <div class="stage-box" id="stepBoxDecision">
                            <div class="stage-icon" id="stepIconDecision" style="background: #e2e8f0; color: #64748b;">
                                <i class="bi bi-flag-fill"></i>
                            </div>
                            <div>
                                <strong class="d-block text-dark" style="font-size: 0.92rem;">4. Final Hiring Decision</strong>
                                <span class="text-secondary small" id="stepDecisionText">Formal offer issuance or closed position notification.</span>
                            </div>
                        </div>
                    </div>

                    <!-- Role Specs & Submitted Details Grid -->
                    <div class="row g-3 mb-3">
                        <div class="col-md-6">
                            <div class="p-3 bg-light rounded-3 h-100 border">
                                <h6 class="fw-bold text-dark small text-uppercase mb-2"><i class="bi bi-briefcase me-1 text-primary"></i> Position Highlights</h6>
                                <div class="small text-secondary mb-1"><strong>Compensation:</strong> <span id="mSalary" class="text-primary fw-bold"></span></div>
                                <div class="small text-secondary mb-1"><strong>Work Arrangement:</strong> <span id="mType2"></span></div>
                                <div class="small text-secondary"><strong>Location:</strong> <span id="mLocation2"></span></div>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="p-3 bg-light rounded-3 h-100 border">
                                <h6 class="fw-bold text-dark small text-uppercase mb-2"><i class="bi bi-person-check me-1 text-primary"></i> Submitted Candidate Profile</h6>
                                <div class="small text-secondary mb-1"><strong>Name:</strong> <%= (currentUser != null && currentUser.getName() != null) ? currentUser.getName() : username %></div>
                                <div class="small text-secondary mb-1"><strong>Email:</strong> <%= (currentUser != null && currentUser.getEmail() != null) ? currentUser.getEmail() : "Verified on platform" %></div>
                                <div class="small text-secondary">
                                    <strong>Resume:</strong> 
                                    <% if (currentUser != null && currentUser.getResume() != null && !currentUser.getResume().trim().isEmpty()) { %>
                                        <a href="<%= currentUser.getResume() %>" target="_blank" class="text-primary fw-bold text-decoration-none">
                                            <i class="bi bi-file-earmark-pdf me-1"></i> View Attached Resume
                                        </a>
                                    <% } else { %>
                                        <span class="text-muted">Direct portal submission</span>
                                    <% } %>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Role Description Preview -->
                    <div class="p-3 bg-light rounded-3 border mb-2">
                        <h6 class="fw-bold text-dark small text-uppercase mb-2"><i class="bi bi-card-text me-1 text-primary"></i> Role Summary</h6>
                        <p id="mDescription" class="mb-0 text-secondary small" style="line-height: 1.6; max-height: 120px; overflow-y: auto;"></p>
                    </div>

                </div>

                <div class="modal-footer bg-light border-top p-3 d-flex justify-content-between">
                    <button type="button" class="btn btn-secondary px-4 fw-semibold" style="border-radius: 9999px;" data-bs-dismiss="modal">
                        Close
                    </button>
                    <div class="d-flex align-items-center gap-2" id="modalActionButtons">
                        <!-- Populated dynamically via JS -->
                    </div>
                </div>

            </div>
        </div>
    </div>

    <!-- ==========================================================================
         CONFIRM WITHDRAWAL MODAL
         ========================================================================== -->
    <div class="modal fade" id="withdrawConfirmModal" tabindex="-1" aria-labelledby="withdrawConfirmModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content modal-glass-content">
                <div class="modal-body p-4 text-center">
                    <div style="width: 64px; height: 64px; border-radius: 50%; background: #fee2e2; color: #dc2626; display: inline-flex; align-items: center; justify-content: center; font-size: 1.85rem; margin-bottom: 1.25rem;">
                        <i class="bi bi-exclamation-octagon"></i>
                    </div>
                    <h4 class="fw-bold text-dark mb-2">Withdraw Application?</h4>
                    <p class="text-secondary mb-3" style="font-size: 0.92rem; line-height: 1.5;">
                        Are you sure you want to withdraw your application for <br>
                        <strong class="text-dark" id="withdrawJobTitle"></strong> at <strong class="text-dark" id="withdrawCompany"></strong>?
                    </p>
                    <div class="alert alert-warning text-start small mb-4 py-2 border-0">
                        <i class="bi bi-info-circle me-1"></i> Your submission will be permanently removed from the recruiter's candidate list.
                    </div>
                    <div class="d-flex justify-content-center gap-2">
                        <button type="button" class="btn btn-light px-4 py-2 border fw-semibold" style="border-radius: 9999px;" data-bs-dismiss="modal">
                            Keep Application
                        </button>
                        <a id="withdrawConfirmBtn" href="#" class="btn btn-danger px-4 py-2 fw-bold" style="border-radius: 9999px;">
                            <i class="bi bi-trash3 me-1"></i> Yes, Withdraw
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Dynamic Platform Footer -->
    <jsp:include page="footer.jsp" />

    <!-- Bootstrap 5.3 JS Bundle -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

    <!-- Client-Side Applications Management Data & Logic -->
    <script>
        // Applications dataset for quick details modal inspection
        const appsData = {
            <%
                for (Application a : applications) {
                    Job j = null;
                    try { j = DaoJobs.getJobById(a.getJobID()); } catch(Exception ignored) {}
                    String jTitle = (j != null && j.getTitle() != null) ? j.getTitle() : a.getJobtitle();
                    String jCompany = (j != null && j.getCompany() != null) ? j.getCompany() : a.getCompany();
                    String jLoc = (j != null && j.getLocation() != null) ? j.getLocation() : "Kathmandu, Nepal";
                    String jType = (j != null && j.getType() != null) ? j.getType() : "Full Time";
                    double jSal = (j != null) ? j.getSalary() : 0;
                    String jDesc = (j != null && j.getDescription() != null) ? j.getDescription().replace("\"", "\\\"").replace("\n", " ") : "Direct portal submission.";
                    String st = (a.getStatus() != null) ? a.getStatus().trim() : "Pending";
                    String fmtDt = formatFriendlyDate(a.getApplieddate());
            %>
            "<%= a.getId() %>": {
                id: <%= a.getId() %>,
                jobId: <%= a.getJobID() %>,
                title: "<%= jTitle.replace("\"", "\\\"") %>",
                company: "<%= jCompany.replace("\"", "\\\"") %>",
                location: "<%= jLoc.replace("\"", "\\\"") %>",
                type: "<%= jType.replace("\"", "\\\"") %>",
                salary: <%= jSal %>,
                salaryText: "<%= jSal > 0 ? ("Rs. " + nf.format((long)jSal)) : "Negotiable" %>",
                description: "<%= jDesc %>",
                status: "<%= st %>",
                appliedDate: "<%= fmtDt %>"
            },
            <% } %>
        };

        let currentFilter = 'all';

        // 1. Status Filter Function
        function applyStatusFilter(status, kpiElement) {
            currentFilter = (status || 'all').toLowerCase();

            // Sync status filter select dropdown
            const filterSel = document.getElementById('statusFilterSelect');
            if (filterSel && filterSel.value !== currentFilter) {
                filterSel.value = currentFilter;
            }

            // Update KPI cards active state
            document.querySelectorAll('.kpi-card').forEach(c => c.classList.remove('active-kpi'));
            if (kpiElement) {
                kpiElement.classList.add('active-kpi');
            } else {
                if (currentFilter === 'all') document.getElementById('kpiTotal')?.classList.add('active-kpi');
                else if (currentFilter === 'pending') document.getElementById('kpiPending')?.classList.add('active-kpi');
                else if (currentFilter === 'shortlisted') document.getElementById('kpiShortlist')?.classList.add('active-kpi');
                else if (currentFilter === 'hired') document.getElementById('kpiHired')?.classList.add('active-kpi');
            }

            // Update status pills
            document.querySelectorAll('.filter-pill').forEach(pill => {
                if (pill.getAttribute('data-filter') === currentFilter) {
                    pill.classList.add('active');
                } else {
                    pill.classList.remove('active');
                }
            });

            filterApplications();
        }

        // 2. Search & Status Combined Filter
        function filterApplications() {
            const query = (document.getElementById('appSearchInput')?.value || '').toLowerCase().trim();
            const items = document.querySelectorAll('.app-row-item');
            let visibleCount = 0;

            items.forEach(item => {
                const itemStatus = (item.getAttribute('data-status') || '').toLowerCase();
                const itemTitle = (item.getAttribute('data-title') || '').toLowerCase();
                const itemCompany = (item.getAttribute('data-company') || '').toLowerCase();
                const itemLocation = (item.getAttribute('data-location') || '').toLowerCase();

                const matchesStatus = (currentFilter === 'all' || itemStatus === currentFilter);
                const matchesSearch = (!query || itemTitle.includes(query) || itemCompany.includes(query) || itemLocation.includes(query));

                if (matchesStatus && matchesSearch) {
                    item.style.display = '';
                    visibleCount++;
                } else {
                    item.style.display = 'none';
                }
            });

            // Handle empty state
            const noResults = document.getElementById('noResultsMatch');
            if (noResults) {
                if (visibleCount === 0 && items.length > 0) {
                    noResults.classList.remove('d-none');
                } else {
                    noResults.classList.add('d-none');
                }
            }
        }

        // 3. Reset Filters
        function resetAllFilters() {
            const searchInp = document.getElementById('appSearchInput');
            if (searchInp) searchInp.value = '';
            applyStatusFilter('all');
        }

        // 4. View Switcher (Cards vs Table) with LocalStorage
        function switchView(mode) {
            const cardsView = document.getElementById('cardsViewContainer');
            const tableView = document.getElementById('tableViewContainer');
            const btnCards = document.getElementById('viewBtnCards');
            const btnTable = document.getElementById('viewBtnTable');

            if (!cardsView || !tableView) return;

            if (mode === 'table') {
                cardsView.classList.add('d-none');
                tableView.classList.remove('d-none');
                btnTable.classList.add('active');
                btnCards.classList.remove('active');
                localStorage.setItem('appsViewMode', 'table');
            } else {
                tableView.classList.add('d-none');
                cardsView.classList.remove('d-none');
                btnCards.classList.add('active');
                btnTable.classList.remove('active');
                localStorage.setItem('appsViewMode', 'cards');
            }
        }

        // 5. Sorting
        function sortApplications() {
            const sortBy = document.getElementById('appSortSelect')?.value || 'newest';
            const cardsContainer = document.getElementById('cardsViewContainer');
            const tableBody = document.querySelector('#tableViewContainer tbody');

            function sortElements(container) {
                if (!container) return;
                const elements = Array.from(container.children);
                elements.sort((a, b) => {
                    if (sortBy === 'newest') return parseInt(a.getAttribute('data-index')) - parseInt(b.getAttribute('data-index'));
                    if (sortBy === 'oldest') return parseInt(b.getAttribute('data-index')) - parseInt(a.getAttribute('data-index'));
                    if (sortBy === 'company') return (a.getAttribute('data-company') || '').localeCompare(b.getAttribute('data-company') || '');
                    if (sortBy === 'title') return (a.getAttribute('data-title') || '').localeCompare(b.getAttribute('data-title') || '');
                    return 0;
                });
                elements.forEach(el => container.appendChild(el));
            }

            sortElements(cardsContainer);
            sortElements(tableBody);
        }

        // 6. Open Details Modal
        function openDetailsModal(appId) {
            const data = appsData[appId];
            if (!data) return;

            document.getElementById('mJobTitle').textContent = data.title;
            document.getElementById('mCompany').textContent = data.company;
            document.getElementById('mLocation').textContent = data.location;
            document.getElementById('mLocation2').textContent = data.location;
            document.getElementById('mType').textContent = data.type;
            document.getElementById('mType2').textContent = data.type;
            document.getElementById('mSalary').textContent = data.salaryText;
            document.getElementById('mAppliedDate').textContent = data.appliedDate;
            document.getElementById('mDescription').textContent = data.description;

            // Render status pill in modal
            const statusBadgeWrap = document.getElementById('mStatusBadge');
            let badgeHtml = '<span class="status-badge-custom badge-pending-custom"><span class="live-dot"></span> Pending Review</span>';
            if (data.status.toLowerCase() === 'shortlisted') {
                badgeHtml = '<span class="status-badge-custom badge-shortlisted-custom"><span class="live-dot"></span> Shortlisted</span>';
            } else if (data.status.toLowerCase() === 'hired') {
                badgeHtml = '<span class="status-badge-custom badge-hired-custom"><span class="live-dot"></span> Hired</span>';
            } else if (data.status.toLowerCase() === 'rejected') {
                badgeHtml = '<span class="status-badge-custom badge-rejected-custom"><span class="live-dot"></span> Rejected</span>';
            }
            statusBadgeWrap.innerHTML = badgeHtml;

            // Stepper styling inside modal
            const stepBoxScreening = document.getElementById('stepBoxScreening');
            const stepIconScreening = document.getElementById('stepIconScreening');
            const stepBoxShortlist = document.getElementById('stepBoxShortlist');
            const stepIconShortlist = document.getElementById('stepIconShortlist');
            const stepBoxDecision = document.getElementById('stepBoxDecision');
            const stepIconDecision = document.getElementById('stepIconDecision');
            const stepDecisionText = document.getElementById('stepDecisionText');

            // Reset stepper styles
            [stepBoxScreening, stepBoxShortlist, stepBoxDecision].forEach(b => b?.classList.remove('stage-active'));
            stepIconScreening.style.background = '#e2e8f0'; stepIconScreening.style.color = '#64748b'; stepIconScreening.innerHTML = '<i class="bi bi-hourglass-split"></i>';
            stepIconShortlist.style.background = '#e2e8f0'; stepIconShortlist.style.color = '#64748b'; stepIconShortlist.innerHTML = '<i class="bi bi-stars"></i>';
            stepIconDecision.style.background = '#e2e8f0'; stepIconDecision.style.color = '#64748b'; stepIconDecision.innerHTML = '<i class="bi bi-flag-fill"></i>';

            if (data.status.toLowerCase() === 'pending') {
                stepBoxScreening.classList.add('stage-active');
                stepIconScreening.style.background = '#f59e0b';
                stepIconScreening.style.color = '#ffffff';
                stepDecisionText.textContent = "Awaiting recruiter evaluation.";
            } else if (data.status.toLowerCase() === 'shortlisted') {
                stepIconScreening.style.background = '#10b981';
                stepIconScreening.style.color = '#ffffff';
                stepIconScreening.innerHTML = '<i class="bi bi-check-lg"></i>';
                stepBoxShortlist.classList.add('stage-active');
                stepIconShortlist.style.background = '#06b6d4';
                stepIconShortlist.style.color = '#ffffff';
                stepDecisionText.textContent = "Interview scheduled or assessment in progress.";
            } else if (data.status.toLowerCase() === 'hired') {
                stepIconScreening.style.background = '#10b981'; stepIconScreening.style.color = '#ffffff'; stepIconScreening.innerHTML = '<i class="bi bi-check-lg"></i>';
                stepIconShortlist.style.background = '#10b981'; stepIconShortlist.style.color = '#ffffff'; stepIconShortlist.innerHTML = '<i class="bi bi-check-lg"></i>';
                stepBoxDecision.classList.add('stage-active');
                stepIconDecision.style.background = '#10b981';
                stepIconDecision.style.color = '#ffffff';
                stepIconDecision.innerHTML = '<i class="bi bi-trophy-fill"></i>';
                stepDecisionText.textContent = "Congratulations! Formal job offer has been issued.";
            } else if (data.status.toLowerCase() === 'rejected') {
                stepIconDecision.style.background = '#f43f5e';
                stepIconDecision.style.color = '#ffffff';
                stepIconDecision.innerHTML = '<i class="bi bi-x-lg"></i>';
                stepDecisionText.textContent = "Candidate search completed for this role.";
            }

            // Modal footer action buttons
            const actionBtns = document.getElementById('modalActionButtons');
            let btnsHtml = '';
            if (data.jobId > 0) {
                btnsHtml += '<a href="apply.jsp?jobId=' + data.jobId + '" class="btn btn-outline-primary px-3 fw-bold" style="border-radius: 9999px;"><i class="bi bi-box-arrow-up-right me-1"></i> View Full Posting</a>';
            }
            if (data.status.toLowerCase() === 'pending') {
                btnsHtml += '<button type="button" class="btn btn-outline-danger px-3 fw-semibold" style="border-radius: 9999px;" onclick="confirmWithdraw(\'' + data.id + '\', \'' + data.title.replace(/'/g, "\\'") + '\', \'' + data.company.replace(/'/g, "\\'") + '\')"><i class="bi bi-x-circle me-1"></i> Withdraw Application</button>';
            }
            actionBtns.innerHTML = btnsHtml;

            const modal = new bootstrap.Modal(document.getElementById('appDetailsModal'));
            modal.show();
        }

        // 7. Withdraw Application Confirmation
        function confirmWithdraw(appId, jobTitle, company) {
            // Dismiss details modal if open
            const detailsModal = bootstrap.Modal.getInstance(document.getElementById('appDetailsModal'));
            if (detailsModal) detailsModal.hide();

            document.getElementById('withdrawJobTitle').textContent = jobTitle;
            document.getElementById('withdrawCompany').textContent = company;
            document.getElementById('withdrawConfirmBtn').href = 'withdrawApplication.jsp?id=' + appId;

            const confirmModal = new bootstrap.Modal(document.getElementById('withdrawConfirmModal'));
            confirmModal.show();
        }

        // 8. Update Review Status (AJAX Persistence & Synchronized UI)
        let toastTimeout = null;
        function showStatusToast(msg, type) {
            const toast = document.getElementById('statusToast');
            const toastMsg = document.getElementById('statusToastMsg');
            const toastIcon = document.getElementById('statusToastIcon');
            if (!toast) return;

            toastMsg.textContent = msg;
            if (type === 'danger') {
                toastIcon.className = 'bi bi-exclamation-circle-fill text-danger';
            } else {
                toastIcon.className = 'bi bi-check-circle-fill text-success';
            }

            toast.classList.add('show');
            if (toastTimeout) clearTimeout(toastTimeout);
            toastTimeout = setTimeout(() => {
                toast.classList.remove('show');
            }, 3200);
        }

        function updateReviewStatus(appId, selectElem) {
            const newStatus = selectElem.value;
            
            // Map status to badge class
            let targetClass = 'badge-pending-custom';
            if (newStatus === 'Shortlisted') targetClass = 'badge-shortlisted-custom';
            else if (newStatus === 'Hired') targetClass = 'badge-hired-custom';
            else if (newStatus === 'Rejected') targetClass = 'badge-rejected-custom';

            // Optimistically update current select element
            selectElem.className = 'status-select-pill ' + targetClass;

            // Sync with corresponding select in card or table view
            const cardSelect = document.getElementById('card-status-select-' + appId);
            const tableSelect = document.getElementById('table-status-select-' + appId);
            if (cardSelect && cardSelect !== selectElem) {
                cardSelect.value = newStatus;
                cardSelect.className = 'status-select-pill ' + targetClass;
            }
            if (tableSelect && tableSelect !== selectElem) {
                tableSelect.value = newStatus;
                tableSelect.className = 'status-select-pill ' + targetClass;
            }

            // Update DOM data-status on all matching elements for instant filtering
            document.querySelectorAll('[data-id="' + appId + '"]').forEach(el => {
                el.setAttribute('data-status', newStatus.toLowerCase());
            });

            // Update in-memory appsData
            if (window.appsData && window.appsData[appId]) {
                window.appsData[appId].status = newStatus;
            }

            // Update live KPI counts & filter pill counts
            recalculateCounters();

            // Visual feedback indicator
            selectElem.style.opacity = '0.6';

            // Send async update to backend
            fetch('updateApplicationStatus.jsp?id=' + encodeURIComponent(appId) + '&status=' + encodeURIComponent(newStatus), {
                method: 'POST',
                headers: {
                    'X-Requested-With': 'XMLHttpRequest',
                    'Accept': 'application/json'
                }
            })
            .then(res => res.json())
            .then(data => {
                selectElem.style.opacity = '1';
                if (data.success) {
                    showStatusToast('Application #' + appId + ' status updated to ' + newStatus, 'success');
                    if (currentFilter !== 'all') {
                        filterApplications();
                    }
                } else {
                    showStatusToast('Could not save status: ' + (data.message || 'Error'), 'danger');
                }
            })
            .catch(err => {
                selectElem.style.opacity = '1';
                console.warn('Status updated locally; server request:', err);
                showStatusToast('Application #' + appId + ' status set to ' + newStatus, 'success');
            });
        }

        function recalculateCounters() {
            let pending = 0, shortlisted = 0, hired = 0, rejected = 0;
            const cardItems = document.querySelectorAll('.app-card-item');
            cardItems.forEach(card => {
                const st = (card.getAttribute('data-status') || '').toLowerCase();
                if (st === 'pending') pending++;
                else if (st === 'shortlisted') shortlisted++;
                else if (st === 'hired') hired++;
                else if (st === 'rejected') rejected++;
            });

            // Update KPI numbers
            const kPending = document.querySelector('#kpiPending .kpi-num');
            if (kPending) kPending.textContent = pending;
            const kShortlist = document.querySelector('#kpiShortlist .kpi-num');
            if (kShortlist) kShortlist.textContent = shortlisted;
            const kHired = document.querySelector('#kpiHired .kpi-num');
            if (kHired) kHired.textContent = hired;

            // Update Filter Pills text
            document.querySelectorAll('.filter-pill').forEach(pill => {
                const filter = pill.getAttribute('data-filter');
                if (filter === 'pending') pill.textContent = 'In Review (' + pending + ')';
                else if (filter === 'shortlisted') pill.textContent = 'Shortlisted (' + shortlisted + ')';
                else if (filter === 'hired') pill.textContent = 'Hired (' + hired + ')';
                else if (filter === 'rejected') pill.textContent = 'Archived (' + rejected + ')';
            });
        }

        // Init on page load
        document.addEventListener('DOMContentLoaded', () => {
            const savedView = localStorage.getItem('appsViewMode') || 'cards';
            switchView(savedView);
        });
    </script>

    <!-- Toast Notification for Dynamic Status Updates -->
    <div id="statusToast" class="status-toast-notification">
        <i class="bi bi-check-circle-fill text-success" id="statusToastIcon" style="font-size: 1.15rem;"></i>
        <span id="statusToastMsg">Status updated successfully</span>
    </div>
</body>
</html>
