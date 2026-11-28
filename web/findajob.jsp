<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Job" %>
<%@ page import="DAO.DaoJobs" %>
<%@ page import="java.text.NumberFormat, java.util.Locale" %>

<%!
    // Helper to safely extract structured patterns like "Position Level: Mid Level."
    public String extractPattern(String text, String key) {
        if (text == null) return "";
        int idx = text.indexOf(key);
        if (idx == -1) return "";
        int start = idx + key.length();
        int dotIdx = text.indexOf(".", start);
        int semiIdx = text.indexOf(";", start);
        int end = text.length();
        if (dotIdx != -1 && dotIdx < end) end = dotIdx;
        if (semiIdx != -1 && semiIdx < end) end = semiIdx;
        return text.substring(start, end).trim();
    }

    public String getCleanDescription(String text) {
        if (text == null) return "";
        String clean = text;
        clean = clean.replaceAll("Position Level:[^.;]+[.;]?", "");
        clean = clean.replaceAll("Experience Required:[^.;]+[.;]?", "");
        clean = clean.replaceAll("Education:[^.;]+[.;]?", "");
        clean = clean.replaceAll("Category/Function:[^.;]+[.;]?", "");
        clean = clean.trim();
        if (clean.length() > 170) {
            clean = clean.substring(0, 170) + "...";
        }
        return clean;
    }

    public String[] getAvatarTheme(String company) {
        if (company == null || company.isEmpty()) {
            return new String[]{"linear-gradient(135deg, #e0e7ff 0%, #c7d2fe 100%)", "#4338ca"};
        }
        char c = Character.toUpperCase(company.charAt(0));
        int code = (int) c;
        if (code % 5 == 0) {
            return new String[]{"linear-gradient(135deg, #e0e7ff 0%, #c7d2fe 100%)", "#4338ca"};
        } else if (code % 5 == 1) {
            return new String[]{"linear-gradient(135deg, #ccfbf1 0%, #99f6e4 100%)", "#0f766e"};
        } else if (code % 5 == 2) {
            return new String[]{"linear-gradient(135deg, #fef3c7 0%, #fde68a 100%)", "#b45309"};
        } else if (code % 5 == 3) {
            return new String[]{"linear-gradient(135deg, #fce7f3 0%, #fbcfe8 100%)", "#be185d"};
        } else {
            return new String[]{"linear-gradient(135deg, #e0f2fe 0%, #bae6fd 100%)", "#0369a1"};
        }
    }
%>

<%
    // ===== Get parameters =====
    String category = request.getParameter("category") != null ? request.getParameter("category") : "";
    String type = request.getParameter("type") != null ? request.getParameter("type") : "";
    String location = request.getParameter("location") != null ? request.getParameter("location") : "";
    String salaryStr = request.getParameter("salary");
    double maxSalary = 0;
    if(salaryStr != null && !salaryStr.isEmpty()) {
        try { maxSalary = Double.parseDouble(salaryStr); } catch(Exception ignored) {}
    }

    String search = request.getParameter("search") != null ? request.getParameter("search") : "";
    String sortBy = request.getParameter("sortBy") != null ? request.getParameter("sortBy") : "";

    int recordsPerPage = 8;
    int pageNum = 1;
    if(request.getParameter("page") != null) {
        try { pageNum = Integer.parseInt(request.getParameter("page")); } catch(Exception ignored) {}
    }
    int offset = (pageNum - 1) * recordsPerPage;

    // ===== Fetch jobs =====
    List<Job> jobs;
    int totalRecords;

    String effectiveSearch = search;
    if(category != null && !category.isEmpty()) {
        if(effectiveSearch.isEmpty()) {
            effectiveSearch = category;
        }
    }

    // If "View All" clicked, clear filters
    if(request.getParameter("viewAll") != null) {
        jobs = DaoJobs.getJobs(offset, recordsPerPage, "", "", 0, "", "");
        totalRecords = DaoJobs.getJobCount("", "", 0, "");
        category = type = location = search = sortBy = "";
        maxSalary = 0;
    } else {
        jobs = DaoJobs.getJobs(offset, recordsPerPage, type, location, maxSalary, effectiveSearch, sortBy);
        totalRecords = DaoJobs.getJobCount(type, location, maxSalary, effectiveSearch);
    }

    int totalPages = (int) Math.ceil(totalRecords * 1.0 / recordsPerPage);
    if (totalPages == 0) totalPages = 1;

    boolean hasActiveFilters = (!category.isEmpty() || !type.isEmpty() || !location.isEmpty() || maxSalary > 0 || !search.isEmpty());
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Browse Verified Jobs &bull; ElevateWorkforce Nepal</title>
    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <!-- Bootstrap 5.3 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" crossorigin="anonymous">
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <!-- Main Design System with Cache Buster -->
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
        body {
            background-color: #f8fafc;
            background-image: 
                radial-gradient(at 0% 0%, rgba(99, 102, 241, 0.04) 0px, transparent 50%),
                radial-gradient(at 100% 0%, rgba(6, 182, 212, 0.04) 0px, transparent 50%),
                radial-gradient(rgba(148, 163, 184, 0.18) 1px, transparent 1px);
            background-size: 100% 100%, 100% 100%, 28px 28px;
            background-attachment: fixed;
            min-height: 100vh;
            color: #1e293b;
        }

        [data-theme="dark"] body,
        html.dark-mode body {
            background-color: #090d16 !important;
            background-image: 
                radial-gradient(at 0% 0%, rgba(99, 102, 241, 0.08) 0px, transparent 50%),
                radial-gradient(at 100% 0%, rgba(6, 182, 212, 0.06) 0px, transparent 50%),
                radial-gradient(rgba(255, 255, 255, 0.06) 1px, transparent 1px) !important;
            color: #cbd5e1 !important;
        }

        [data-theme="dark"] .modern-job-card,
        html.dark-mode .modern-job-card {
            background: #111827 !important;
            border-color: #1f2937 !important;
            box-shadow: 0 4px 16px rgba(0, 0, 0, 0.3) !important;
        }

        [data-theme="dark"] .modern-job-card:hover,
        html.dark-mode .modern-job-card:hover {
            border-color: #374151 !important;
            box-shadow: 0 12px 30px rgba(0, 0, 0, 0.5) !important;
        }

        [data-theme="dark"] .job-card-title,
        [data-theme="dark"] .job-card-title a,
        html.dark-mode .job-card-title,
        html.dark-mode .job-card-title a {
            color: #f8fafc !important;
        }

        [data-theme="dark"] .job-card-title a:hover,
        html.dark-mode .job-card-title a:hover {
            color: #818cf8 !important;
        }

        [data-theme="dark"] .meta-chip,
        html.dark-mode .meta-chip {
            background: #1e293b !important;
            border-color: #334155 !important;
            color: #cbd5e1 !important;
        }

        [data-theme="dark"] .job-desc-text,
        html.dark-mode .job-desc-text,
        [data-theme="dark"] .job-meta-line,
        html.dark-mode .job-meta-line {
            color: #94a3b8 !important;
        }

        [data-theme="dark"] .job-action-col,
        html.dark-mode .job-action-col {
            border-top-color: #1e293b !important;
        }

        [data-theme="dark"] .filter-panel-card,
        html.dark-mode .filter-panel-card {
            background: #111827 !important;
            border-color: #1f2937 !important;
        }

        [data-theme="dark"] .filter-header-left,
        html.dark-mode .filter-header-left {
            color: #f8fafc !important;
        }

        [data-theme="dark"] .filter-panel-header,
        html.dark-mode .filter-panel-header {
            border-bottom-color: #1f2937 !important;
        }

        [data-theme="dark"] .filter-section-label,
        html.dark-mode .filter-section-label {
            color: #94a3b8 !important;
        }

        [data-theme="dark"] .form-select-modern,
        html.dark-mode .form-select-modern {
            background: #1e293b !important;
            border-color: #334155 !important;
            color: #f8fafc !important;
        }

        [data-theme="dark"] .type-pill-item label,
        html.dark-mode .type-pill-item label {
            background: #1e293b !important;
            border-color: #334155 !important;
            color: #cbd5e1 !important;
        }

        [data-theme="dark"] .type-pill-item label:hover,
        html.dark-mode .type-pill-item label:hover {
            background: #273549 !important;
            color: #ffffff !important;
        }

        [data-theme="dark"] .loc-chip,
        [data-theme="dark"] .salary-preset-btn,
        html.dark-mode .loc-chip,
        html.dark-mode .salary-preset-btn {
            background: #1e293b !important;
            border-color: #334155 !important;
            color: #cbd5e1 !important;
        }

        [data-theme="dark"] .active-filters-bar,
        html.dark-mode .active-filters-bar {
            background: #111827 !important;
            border-color: #1f2937 !important;
        }

        [data-theme="dark"] .active-filter-pill,
        html.dark-mode .active-filter-pill {
            background: #1e293b !important;
            border-color: #334155 !important;
            color: #cbd5e1 !important;
        }

        [data-theme="dark"] .trending-chip,
        html.dark-mode .trending-chip {
            background: #1e293b !important;
            border-color: #334155 !important;
            color: #94a3b8 !important;
        }

        [data-theme="dark"] .btn-reset-filters,
        html.dark-mode .btn-reset-filters {
            border-color: #334155 !important;
            color: #94a3b8 !important;
        }

        [data-theme="dark"] .btn-reset-filters:hover,
        html.dark-mode .btn-reset-filters:hover {
            background: #1e293b !important;
            color: #ffffff !important;
        }

        [data-theme="dark"] .page-link-modern,
        html.dark-mode .page-link-modern {
            background: #1e293b !important;
            border-color: #334155 !important;
            color: #cbd5e1 !important;
        }

        /* Hero Banner */
        .board-header-banner {
            position: relative;
            background: 
                radial-gradient(circle at 18% 25%, rgba(79, 70, 229, 0.42) 0%, transparent 45%),
                radial-gradient(circle at 82% 55%, rgba(6, 182, 212, 0.38) 0%, transparent 45%),
                linear-gradient(180deg, rgba(15, 23, 42, 0.88) 0%, rgba(15, 23, 42, 0.96) 100%),
                url('<%= request.getContextPath() %>/images/pro_hero_bg.jpg') center 35% / cover no-repeat;
            padding: 56px 0 46px;
            color: #ffffff;
            overflow: hidden;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            margin-bottom: 32px;
            box-shadow: 0 12px 32px -8px rgba(15, 23, 42, 0.35);
        }

        .board-header-banner::before {
            content: '';
            position: absolute;
            inset: 0;
            background-image: radial-gradient(rgba(255, 255, 255, 0.12) 1px, transparent 1px);
            background-size: 24px 24px;
            pointer-events: none;
            opacity: 0.5;
        }

        .board-hero-tag {
            background: rgba(99, 102, 241, 0.22);
            color: #c7d2fe;
            border: 1px solid rgba(165, 180, 252, 0.35);
            backdrop-filter: blur(8px);
            padding: 5px 16px;
            border-radius: 9999px;
            font-size: 0.82rem;
            font-weight: 700;
            letter-spacing: 0.06em;
            text-transform: uppercase;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            box-shadow: 0 0 20px rgba(99, 102, 241, 0.25);
            margin-bottom: 14px;
        }

        .pulse-live-dot {
            width: 8px;
            height: 8px;
            border-radius: 50%;
            background: #10b981;
            box-shadow: 0 0 10px #10b981;
            display: inline-block;
            animation: pulseGlow 2s infinite ease-in-out;
        }

        @keyframes pulseGlow {
            0%, 100% { opacity: 1; transform: scale(1); }
            50% { opacity: 0.4; transform: scale(0.85); }
        }

        .board-title {
            font-size: 2.35rem;
            font-weight: 800;
            color: #ffffff;
            letter-spacing: -0.03em;
            line-height: 1.25;
            margin-bottom: 10px;
        }

        .board-title-gradient {
            background: linear-gradient(135deg, #a5b4fc 0%, #38bdf8 50%, #c084fc 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            display: inline-block;
        }

        .board-subtitle {
            color: #cbd5e1;
            font-size: 1rem;
            max-width: 640px;
            margin: 0 auto 20px;
            line-height: 1.55;
        }

        .hero-metric-pill {
            background: rgba(255, 255, 255, 0.08);
            border: 1px solid rgba(255, 255, 255, 0.16);
            backdrop-filter: blur(10px);
            color: #f1f5f9;
            font-size: 0.82rem;
            font-weight: 600;
            padding: 5px 14px;
            border-radius: 9999px;
            display: inline-flex;
            align-items: center;
            gap: 7px;
            transition: all 0.25s ease;
        }

        /* Unified Search Bar */
        .unified-search-card {
            background: #ffffff;
            border: 1px solid rgba(226, 232, 240, 0.9);
            border-radius: 16px;
            padding: 8px 10px;
            box-shadow: 0 4px 20px -2px rgba(15, 23, 42, 0.06);
            margin-bottom: 16px;
            transition: all 0.25s ease;
        }

        .unified-search-card:focus-within {
            border-color: #818cf8;
            box-shadow: 0 8px 24px -4px rgba(99, 102, 241, 0.15);
        }

        .unified-search-form {
            display: flex;
            align-items: center;
            gap: 8px;
            flex-wrap: wrap;
        }

        .search-main-input-wrap {
            position: relative;
            display: flex;
            align-items: center;
            flex: 1 1 320px;
            padding: 0 10px;
        }

        .search-main-icon {
            color: #6366f1;
            font-size: 1.15rem;
            margin-right: 10px;
        }

        .search-main-input {
            border: none;
            background: transparent;
            font-size: 0.95rem;
            font-weight: 500;
            color: #0f172a;
            width: 100%;
            outline: none;
        }

        .search-main-input::placeholder {
            color: #94a3b8;
        }

        .search-clear-btn {
            background: none;
            border: none;
            color: #94a3b8;
            padding: 0;
            cursor: pointer;
            font-size: 1rem;
            transition: color 0.2s ease;
        }

        .search-clear-btn:hover {
            color: #475569;
        }

        .search-separator {
            width: 1px;
            height: 28px;
            background: #e2e8f0;
            display: none;
        }

        @media (min-width: 768px) {
            .search-separator {
                display: block;
            }
        }

        .search-sort-select-wrap {
            display: flex;
            align-items: center;
            gap: 6px;
            padding: 0 8px;
            min-width: 180px;
        }

        .sort-icon {
            color: #64748b;
            font-size: 0.95rem;
        }

        .search-sort-select {
            border: none;
            background: transparent;
            font-size: 0.9rem;
            font-weight: 600;
            color: #475569;
            outline: none;
            cursor: pointer;
            width: 100%;
        }

        .btn-search-primary {
            background: linear-gradient(135deg, #4f46e5 0%, #7c3aed 100%);
            color: #ffffff;
            border: none;
            border-radius: 12px;
            padding: 10px 24px;
            font-weight: 700;
            font-size: 0.92rem;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            cursor: pointer;
            transition: all 0.25s ease;
            box-shadow: 0 4px 14px rgba(79, 70, 229, 0.35);
        }

        .btn-search-primary:hover {
            transform: translateY(-1px);
            box-shadow: 0 6px 18px rgba(124, 58, 237, 0.45);
            color: #ffffff;
        }

        /* Trending Chips */
        .trending-chips-wrap {
            display: flex;
            align-items: center;
            gap: 8px;
            flex-wrap: wrap;
            margin-bottom: 22px;
            font-size: 0.82rem;
        }

        .trending-label {
            color: #64748b;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            gap: 4px;
        }

        .trending-chip {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            color: #475569;
            padding: 4px 12px;
            border-radius: 9999px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.2s ease;
        }

        .trending-chip:hover {
            background: #eef2ff;
            border-color: #c7d2fe;
            color: #4f46e5;
            transform: translateY(-1px);
        }

        .trending-chip.active {
            background: #4f46e5;
            border-color: #4f46e5;
            color: #ffffff;
        }

        /* Active Filter Pills Bar */
        .active-filters-bar {
            display: flex;
            align-items: center;
            gap: 8px;
            flex-wrap: wrap;
            padding: 10px 14px;
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            margin-bottom: 20px;
            font-size: 0.82rem;
        }

        .active-filter-pill {
            background: #f1f5f9;
            border: 1px solid #cbd5e1;
            color: #334155;
            padding: 3px 10px;
            border-radius: 9999px;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 4px;
            font-weight: 600;
            transition: all 0.2s ease;
        }

        .active-filter-pill:hover {
            background: #fee2e2;
            border-color: #fca5a5;
            color: #b91c1c;
        }

        .clear-all-pill-link {
            color: #ef4444;
            font-weight: 700;
            text-decoration: none;
            font-size: 0.8rem;
            margin-left: auto;
            transition: color 0.2s ease;
        }

        .clear-all-pill-link:hover {
            text-decoration: underline;
        }

        /* Filter Panel Sidebar */
        .filter-panel-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            padding: 22px;
            box-shadow: 0 4px 16px -2px rgba(15, 23, 42, 0.04);
            position: sticky;
            top: 86px;
        }

        .filter-panel-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 20px;
            padding-bottom: 14px;
            border-bottom: 1px solid #f1f5f9;
        }

        .filter-header-left {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 1.05rem;
            font-weight: 800;
            color: #0f172a;
        }

        .filter-icon-bubble {
            width: 32px;
            height: 32px;
            border-radius: 10px;
            background: rgba(99, 102, 241, 0.1);
            color: #4f46e5;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1rem;
        }

        .filter-reset-quick {
            font-size: 0.78rem;
            font-weight: 700;
            color: #64748b;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 3px;
            transition: color 0.2s ease;
        }

        .filter-reset-quick:hover {
            color: #ef4444;
        }

        .filter-section-label {
            font-size: 0.76rem;
            font-weight: 800;
            text-transform: uppercase;
            letter-spacing: 0.06em;
            color: #64748b;
            margin-bottom: 10px;
            display: block;
        }

        .form-select-modern {
            border: 1px solid #cbd5e1;
            border-radius: 10px;
            padding: 9px 12px;
            font-size: 0.9rem;
            font-weight: 500;
            color: #1e293b;
            transition: all 0.2s ease;
            box-shadow: 0 1px 2px rgba(0, 0, 0, 0.03);
        }

        .form-select-modern:focus {
            border-color: #818cf8;
            box-shadow: 0 0 0 3px rgba(99, 102, 241, 0.15);
        }

        /* Type Filter Pills */
        .type-pill-item {
            display: inline-block;
            margin-right: 6px;
            margin-bottom: 8px;
        }

        .type-pill-item input[type="radio"] {
            display: none;
        }

        .type-pill-item label {
            cursor: pointer;
            padding: 6px 14px;
            border-radius: 9999px;
            border: 1px solid #cbd5e1;
            background: #ffffff;
            font-size: 0.82rem;
            font-weight: 600;
            color: #475569;
            transition: all 0.2s ease;
            display: inline-flex;
            align-items: center;
            gap: 5px;
        }

        .type-pill-item label:hover {
            border-color: #818cf8;
            color: #4f46e5;
            background: #f8fafc;
        }

        .type-pill-item input[type="radio"]:checked + label {
            background: #4f46e5;
            border-color: #4f46e5;
            color: #ffffff;
            box-shadow: 0 3px 8px rgba(79, 70, 229, 0.3);
        }

        /* Quick Location Chips */
        .quick-location-chips {
            display: flex;
            gap: 5px;
            flex-wrap: wrap;
            margin-top: 8px;
        }

        .loc-chip {
            font-size: 0.72rem;
            font-weight: 600;
            color: #64748b;
            background: #f1f5f9;
            padding: 2px 8px;
            border-radius: 6px;
            cursor: pointer;
            transition: all 0.15s ease;
        }

        .loc-chip:hover {
            background: #e0e7ff;
            color: #4338ca;
        }

        /* Salary Presets */
        .salary-presets {
            display: flex;
            gap: 5px;
            margin-top: 8px;
        }

        .salary-preset-btn {
            font-size: 0.74rem;
            font-weight: 700;
            background: #f1f5f9;
            border: 1px solid #e2e8f0;
            color: #475569;
            padding: 3px 8px;
            border-radius: 6px;
            cursor: pointer;
            transition: all 0.15s ease;
        }

        .salary-preset-btn:hover {
            background: #4f46e5;
            border-color: #4f46e5;
            color: #ffffff;
        }

        .btn-apply-filters {
            background: linear-gradient(135deg, #4f46e5 0%, #7c3aed 100%);
            color: #ffffff;
            border: none;
            border-radius: 12px;
            font-weight: 700;
            font-size: 0.92rem;
            padding: 10px;
            width: 100%;
            transition: all 0.25s ease;
            box-shadow: 0 4px 12px rgba(79, 70, 229, 0.3);
        }

        .btn-apply-filters:hover {
            transform: translateY(-1px);
            box-shadow: 0 6px 18px rgba(124, 58, 237, 0.4);
            color: #ffffff;
        }

        .btn-reset-filters {
            background: transparent;
            border: 1px solid #cbd5e1;
            color: #64748b;
            border-radius: 12px;
            font-weight: 600;
            font-size: 0.88rem;
            padding: 9px;
            width: 100%;
            text-decoration: none;
            display: inline-block;
            text-align: center;
            transition: all 0.2s ease;
        }

        .btn-reset-filters:hover {
            background: #f8fafc;
            color: #0f172a;
            border-color: #94a3b8;
        }

        /* Modern Job Cards */
        .modern-job-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            padding: 22px 24px;
            margin-bottom: 16px;
            transition: all 0.25s cubic-bezier(0.16, 1, 0.3, 1);
            box-shadow: 0 1px 3px rgba(15, 23, 42, 0.04);
            position: relative;
        }

        .modern-job-card:hover {
            border-color: #818cf8;
            transform: translateY(-2px);
            box-shadow: 0 12px 28px -6px rgba(79, 70, 229, 0.12), 0 4px 12px -2px rgba(0, 0, 0, 0.04);
        }

        .job-card-flex {
            display: flex;
            align-items: flex-start;
            justify-content: space-between;
            gap: 20px;
            flex-direction: column;
        }

        @media (min-width: 768px) {
            .job-card-flex {
                flex-direction: row;
                align-items: center;
            }
        }

        .job-card-main-col {
            display: flex;
            align-items: flex-start;
            gap: 16px;
            flex: 1 1 auto;
        }

        .job-company-avatar {
            width: 52px;
            height: 52px;
            min-width: 52px;
            border-radius: 14px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 800;
            font-size: 1.35rem;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.05);
            border: 1px solid rgba(255, 255, 255, 0.8);
            flex-shrink: 0;
        }

        .job-details-col {
            flex: 1;
        }

        .job-title-row {
            display: flex;
            align-items: center;
            gap: 10px;
            flex-wrap: wrap;
            margin-bottom: 4px;
        }

        .job-card-title {
            font-size: 1.15rem;
            font-weight: 800;
            color: #0f172a;
            margin: 0;
            line-height: 1.3;
        }

        .job-card-title a {
            color: #0f172a;
            text-decoration: none;
            transition: color 0.2s ease;
        }

        .job-card-title a:hover {
            color: #4f46e5;
        }

        /* Type Badges */
        .job-pill-badge {
            font-size: 0.7rem;
            font-weight: 700;
            letter-spacing: 0.05em;
            text-transform: uppercase;
            padding: 3px 9px;
            border-radius: 9999px;
            display: inline-flex;
            align-items: center;
            gap: 4px;
            line-height: 1.2;
        }

        .badge-fulltime {
            background: #ecfdf5;
            color: #059669;
            border: 1px solid #a7f3d0;
        }

        .badge-remote {
            background: #f0f9ff;
            color: #0284c7;
            border: 1px solid #bae6fd;
        }

        .badge-parttime {
            background: #fffbeb;
            color: #d97706;
            border: 1px solid #fde68a;
        }

        .badge-internship {
            background: #f5f3ff;
            color: #7c3aed;
            border: 1px solid #ddd6fe;
        }

        /* Company Meta Line */
        .job-meta-line {
            display: flex;
            align-items: center;
            gap: 12px;
            color: #64748b;
            font-size: 0.86rem;
            font-weight: 500;
            margin-bottom: 8px;
            flex-wrap: wrap;
        }

        .job-meta-item {
            display: inline-flex;
            align-items: center;
            gap: 4px;
        }

        .meta-dot {
            color: #cbd5e1;
        }

        .verified-employer-chip {
            color: #2563eb;
            font-weight: 600;
            font-size: 0.78rem;
            background: #eff6ff;
            border: 1px solid #dbeafe;
            padding: 2px 7px;
            border-radius: 6px;
        }

        /* Structured Meta Chips Row */
        .job-chips-grid {
            display: flex;
            gap: 6px;
            flex-wrap: wrap;
            margin-bottom: 6px;
        }

        .meta-chip {
            font-size: 0.75rem;
            font-weight: 600;
            color: #475569;
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            padding: 3px 9px;
            border-radius: 6px;
            display: inline-flex;
            align-items: center;
            gap: 4px;
        }

        .meta-chip-level {
            background: #f8fafc;
            color: #4338ca;
            border-color: #e0e7ff;
        }

        .meta-chip-exp {
            background: #f8fafc;
            color: #0f766e;
            border-color: #ccfbf1;
        }

        .meta-chip-edu {
            background: #f8fafc;
            color: #7c2d12;
            border-color: #ffedd5;
        }

        .job-desc-text {
            color: #64748b;
            font-size: 0.88rem;
            line-height: 1.5;
            margin: 0;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }

        /* Right Column Compensation & CTA */
        .job-action-col {
            display: flex;
            align-items: flex-end;
            justify-content: space-between;
            width: 100%;
            border-top: 1px solid #f1f5f9;
            padding-top: 12px;
            margin-top: 6px;
        }

        @media (min-width: 768px) {
            .job-action-col {
                width: auto;
                flex-direction: column;
                border-top: none;
                padding-top: 0;
                margin-top: 0;
                align-items: flex-end;
                min-width: 170px;
            }
        }

        .salary-badge-box {
            text-align: left;
            margin-bottom: 10px;
        }

        @media (min-width: 768px) {
            .salary-badge-box {
                text-align: right;
            }
        }

        .salary-small-label {
            font-size: 0.72rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            color: #94a3b8;
            margin-bottom: 2px;
        }

        .salary-amount-text {
            font-size: 1.15rem;
            font-weight: 800;
            color: #4f46e5;
            line-height: 1.1;
        }

        .salary-currency {
            font-size: 0.85rem;
            font-weight: 700;
            color: #6366f1;
            margin-right: 2px;
        }

        .salary-period {
            font-size: 0.75rem;
            color: #64748b;
            font-weight: 500;
        }

        .salary-negotiable-badge {
            font-size: 0.92rem;
            font-weight: 700;
            color: #64748b;
            background: #f1f5f9;
            padding: 3px 10px;
            border-radius: 6px;
        }

        .btn-apply-direct {
            background: linear-gradient(135deg, #4f46e5 0%, #6366f1 100%);
            color: #ffffff;
            border: none;
            border-radius: 9999px;
            padding: 8px 20px;
            font-weight: 700;
            font-size: 0.88rem;
            display: inline-flex;
            align-items: center;
            gap: 4px;
            text-decoration: none;
            transition: all 0.25s ease;
            box-shadow: 0 4px 12px rgba(79, 70, 229, 0.3);
            white-space: nowrap;
        }

        .btn-apply-direct:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 18px rgba(79, 70, 229, 0.45);
            color: #ffffff;
        }

        /* Results Status Header */
        .results-status-bar {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 18px;
            font-size: 0.92rem;
            color: #64748b;
        }

        .live-status-indicator {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            font-size: 0.8rem;
            font-weight: 600;
            color: #059669;
            background: #ecfdf5;
            border: 1px solid #a7f3d0;
            padding: 3px 10px;
            border-radius: 9999px;
        }

        /* Pagination Modern */
        .page-link-modern {
            border: 1px solid #e2e8f0;
            color: #334155;
            font-weight: 600;
            font-size: 0.88rem;
            border-radius: 10px !important;
            padding: 8px 16px;
            transition: all 0.2s ease;
            background: #ffffff;
        }

        .page-link-modern:hover {
            background: #eef2ff;
            color: #4f46e5;
            border-color: #c7d2fe;
        }

        .page-item.active .page-link-modern {
            background: #4f46e5 !important;
            border-color: #4f46e5 !important;
            color: #ffffff !important;
            box-shadow: 0 4px 12px rgba(79, 70, 229, 0.35);
        }
    </style>
</head>
<body>

    <!-- Dynamic Header -->
    <jsp:include page="header.jsp" />

    <!-- Sub-hero Banner -->
    <div class="board-header-banner text-center position-relative">
        <div class="container position-relative" style="z-index: 2;">
            <div class="board-hero-tag">
                <span class="pulse-live-dot"></span>
                <span><i class="bi bi-compass"></i> Live Job Board &bull; Nepal</span>
            </div>
            <h1 class="board-title">
                Explore Verified <span class="board-title-gradient">Job Openings</span> in Nepal
            </h1>
            <p class="board-subtitle">
                Browse tech startups, enterprise vacancies, and remote positions tailored to your career aspirations.
            </p>
            <div class="d-flex flex-wrap justify-content-center align-items-center gap-3">
                <div class="hero-metric-pill">
                    <i class="bi bi-briefcase-fill text-info"></i>
                    <span><%= totalRecords %> Active Openings</span>
                </div>
                <div class="hero-metric-pill">
                    <i class="bi bi-patch-check-fill text-success"></i>
                    <span>100% Verified Employers</span>
                </div>
                <div class="hero-metric-pill">
                    <i class="bi bi-clock-history text-warning"></i>
                    <span>Updated Daily</span>
                </div>
            </div>
        </div>
    </div>

    <!-- Main Board Workspace -->
    <div class="container pb-5">
        <div class="row g-4">
            
            <!-- Left Filter Sidebar -->
            <div class="col-lg-3 col-md-4">
                <div class="filter-panel-card">
                    <form method="get" action="findajob.jsp" id="filterForm">
                        <div class="filter-panel-header">
                            <div class="filter-header-left">
                                <div class="filter-icon-bubble">
                                    <i class="bi bi-sliders"></i>
                                </div>
                                <span>Filter Positions</span>
                            </div>
                            <% if (hasActiveFilters) { %>
                                <a href="findajob.jsp?viewAll=true" class="filter-reset-quick" title="Clear all active filters">
                                    <i class="bi bi-arrow-counterclockwise"></i> Reset
                                </a>
                            <% } %>
                        </div>

                        <!-- Search & Sort Preservation -->
                        <% if(search != null && !search.isEmpty()) { %>
                            <input type="hidden" name="search" value="<%= search %>">
                        <% } %>
                        <% if(sortBy != null && !sortBy.isEmpty()) { %>
                            <input type="hidden" name="sortBy" value="<%= sortBy %>">
                        <% } %>

                        <!-- Job Category -->
                        <div class="mb-4">
                            <label class="filter-section-label">Industry Category</label>
                            <select name="category" class="form-select form-select-modern" onchange="document.getElementById('filterForm').submit()">
                                <option value="">All Categories</option>
                                <option value="IT" <%= "IT".equalsIgnoreCase(category) ? "selected" : "" %>>Software &amp; IT</option>
                                <option value="Design" <%= "Design".equalsIgnoreCase(category) ? "selected" : "" %>>UI/UX &amp; Creative</option>
                                <option value="Marketing" <%= "Marketing".equalsIgnoreCase(category) ? "selected" : "" %>>Growth &amp; Marketing</option>
                                <option value="Finance" <%= "Finance".equalsIgnoreCase(category) ? "selected" : "" %>>Finance &amp; Banking</option>
                            </select>
                        </div>

                        <!-- Employment Type Pills with Icons -->
                        <div class="mb-4">
                            <label class="filter-section-label">Employment Type</label>
                            <div>
                                <% 
                                    String[] types = {"Full-time", "Part-time", "Remote", "Internship"}; 
                                    String[] typeIcons = {"bi-briefcase", "bi-clock", "bi-laptop", "bi-mortarboard"};
                                    for(int idx = 0; idx < types.length; idx++) { 
                                        String t = types[idx];
                                        String iconClass = typeIcons[idx];
                                        boolean isSelected = t.equalsIgnoreCase(type);
                                %>
                                    <div class="type-pill-item">
                                        <input type="radio" id="type_<%= t %>" name="type" value="<%= t %>" 
                                               <%= isSelected ? "checked" : "" %> 
                                               onclick="handleTypeToggle('<%= t %>')">
                                        <label for="type_<%= t %>">
                                            <i class="bi <%= iconClass %>"></i> <%= t %>
                                        </label>
                                    </div>
                                <% } %>
                            </div>
                        </div>

                        <!-- Target Location -->
                        <div class="mb-4">
                            <label class="filter-section-label">Target Location</label>
                            <select name="location" id="locationSelect" class="form-select form-select-modern" onchange="document.getElementById('filterForm').submit()">
                                <option value="">All Locations</option>
                                <option value="Kathmandu" <%= "Kathmandu".equalsIgnoreCase(location) ? "selected" : "" %>>Kathmandu</option>
                                <option value="Pokhara" <%= "Pokhara".equalsIgnoreCase(location) ? "selected" : "" %>>Pokhara</option>
                                <option value="Lalitpur" <%= "Lalitpur".equalsIgnoreCase(location) ? "selected" : "" %>>Lalitpur</option>
                                <option value="Biratnagar" <%= "Biratnagar".equalsIgnoreCase(location) ? "selected" : "" %>>Biratnagar</option>
                                <option value="Remote" <%= "Remote".equalsIgnoreCase(location) ? "selected" : "" %>>Remote</option>
                            </select>
                            
                            <!-- Quick Location Chips -->
                            <div class="quick-location-chips">
                                <span class="loc-chip" onclick="quickSelectLocation('Kathmandu')">Kathmandu</span>
                                <span class="loc-chip" onclick="quickSelectLocation('Remote')">Remote</span>
                                <span class="loc-chip" onclick="quickSelectLocation('Pokhara')">Pokhara</span>
                            </div>
                        </div>

                        <!-- Max Salary -->
                        <div class="mb-4">
                            <label class="filter-section-label">Max Salary (NPR / Month)</label>
                            <div class="input-group">
                                <span class="input-group-text bg-light text-muted border-end-0 fw-semibold" style="font-size: 0.85rem;">Rs.</span>
                                <input type="number" id="salaryInput" class="form-control border-start-0" name="salary" placeholder="e.g. 80000" value="<%= maxSalary > 0 ? (long)maxSalary : "" %>">
                            </div>
                            <!-- Salary Quick Preset Buttons -->
                            <div class="salary-presets">
                                <span class="salary-preset-btn" onclick="quickSelectSalary(30000)">30k</span>
                                <span class="salary-preset-btn" onclick="quickSelectSalary(50000)">50k</span>
                                <span class="salary-preset-btn" onclick="quickSelectSalary(100000)">100k+</span>
                                <span class="salary-preset-btn" onclick="quickSelectSalary('')">Any</span>
                            </div>
                        </div>

                        <button type="submit" class="btn btn-apply-filters mb-2">
                            <i class="bi bi-funnel-fill me-1"></i> Apply Filters
                        </button>
                        <a href="findajob.jsp?viewAll=true" class="btn-reset-filters">
                            <i class="bi bi-arrow-clockwise me-1"></i> Reset All Filters
                        </a>
                    </form>
                </div>
            </div>

            <!-- Right Job Listings Column -->
            <div class="col-lg-9 col-md-8">
                
                <!-- Unified Sleek Search & Sorting Bar -->
                <div class="unified-search-card">
                    <form method="get" action="findajob.jsp" class="unified-search-form">
                        <input type="hidden" name="category" value="<%= category %>">
                        <input type="hidden" name="type" value="<%= type %>">
                        <input type="hidden" name="location" value="<%= location %>">
                        <input type="hidden" name="salary" value="<%= maxSalary > 0 ? (long)maxSalary : "" %>">

                        <div class="search-main-input-wrap">
                            <i class="bi bi-search search-main-icon"></i>
                            <input type="text" class="search-main-input" name="search" placeholder="Search by role title, tech stack, company..." value="<%= search %>">
                            <% if (search != null && !search.isEmpty()) { %>
                                <a href="findajob.jsp?category=<%= category %>&type=<%= type %>&location=<%= location %>&salary=<%= maxSalary > 0 ? (long)maxSalary : "" %>&sortBy=<%= sortBy %>" class="search-clear-btn" title="Clear keyword search">
                                    <i class="bi bi-x-circle-fill"></i>
                                </a>
                            <% } %>
                        </div>

                        <div class="search-separator"></div>

                        <div class="search-sort-select-wrap">
                            <i class="bi bi-arrow-down-up sort-icon"></i>
                            <select class="search-sort-select" name="sortBy" onchange="this.form.submit()">
                                <option value="">Sort: Default</option>
                                <option value="Newest" <%= "Newest".equals(sortBy) ? "selected" : "" %>>Newest Listed</option>
                                <option value="Oldest" <%= "Oldest".equals(sortBy) ? "selected" : "" %>>Oldest Listed</option>
                                <option value="Salary: High to Low" <%= "Salary: High to Low".equals(sortBy) ? "selected" : "" %>>Salary: High to Low</option>
                                <option value="Salary: Low to High" <%= "Salary: Low to High".equals(sortBy) ? "selected" : "" %>>Salary: Low to High</option>
                            </select>
                        </div>

                        <button type="submit" class="btn-search-primary ms-auto">
                            <span>Search</span>
                        </button>
                    </form>
                </div>

                <!-- Trending / Popular Quick Filter Chips -->
                <div class="trending-chips-wrap">
                    <span class="trending-label"><i class="bi bi-lightning-charge-fill text-warning"></i> Trending:</span>
                    <a href="findajob.jsp?type=Remote" class="trending-chip <%= "Remote".equalsIgnoreCase(type) ? "active" : "" %>">
                        <i class="bi bi-laptop me-1"></i> Remote
                    </a>
                    <a href="findajob.jsp?category=IT" class="trending-chip <%= "IT".equalsIgnoreCase(category) ? "active" : "" %>">
                        <i class="bi bi-code-slash me-1"></i> Software & IT
                    </a>
                    <a href="findajob.jsp?location=Kathmandu" class="trending-chip <%= "Kathmandu".equalsIgnoreCase(location) ? "active" : "" %>">
                        <i class="bi bi-geo-alt me-1"></i> Kathmandu
                    </a>
                    <a href="findajob.jsp?category=Marketing" class="trending-chip <%= "Marketing".equalsIgnoreCase(category) ? "active" : "" %>">
                        <i class="bi bi-graph-up-arrow me-1"></i> Marketing
                    </a>
                    <a href="findajob.jsp?type=Internship" class="trending-chip <%= "Internship".equalsIgnoreCase(type) ? "active" : "" %>">
                        <i class="bi bi-mortarboard me-1"></i> Internships
                    </a>
                </div>

                <!-- Active Filters Row (if any) -->
                <% if (hasActiveFilters) { %>
                    <div class="active-filters-bar">
                        <span class="fw-bold text-dark"><i class="bi bi-funnel me-1"></i> Filters:</span>
                        <% if (!category.isEmpty()) { %>
                            <a href="findajob.jsp?type=<%= type %>&location=<%= location %>&salary=<%= maxSalary > 0 ? (long)maxSalary : "" %>&search=<%= search %>&sortBy=<%= sortBy %>" class="active-filter-pill">
                                Category: <%= category %> <i class="bi bi-x-circle ms-1"></i>
                            </a>
                        <% } %>
                        <% if (!type.isEmpty()) { %>
                            <a href="findajob.jsp?category=<%= category %>&location=<%= location %>&salary=<%= maxSalary > 0 ? (long)maxSalary : "" %>&search=<%= search %>&sortBy=<%= sortBy %>" class="active-filter-pill">
                                Type: <%= type %> <i class="bi bi-x-circle ms-1"></i>
                            </a>
                        <% } %>
                        <% if (!location.isEmpty()) { %>
                            <a href="findajob.jsp?category=<%= category %>&type=<%= type %>&salary=<%= maxSalary > 0 ? (long)maxSalary : "" %>&search=<%= search %>&sortBy=<%= sortBy %>" class="active-filter-pill">
                                Location: <%= location %> <i class="bi bi-x-circle ms-1"></i>
                            </a>
                        <% } %>
                        <% if (maxSalary > 0) { %>
                            <a href="findajob.jsp?category=<%= category %>&type=<%= type %>&location=<%= location %>&search=<%= search %>&sortBy=<%= sortBy %>" class="active-filter-pill">
                                Max: Rs. <%= NumberFormat.getNumberInstance(Locale.US).format((long)maxSalary) %> <i class="bi bi-x-circle ms-1"></i>
                            </a>
                        <% } %>
                        <% if (!search.isEmpty()) { %>
                            <a href="findajob.jsp?category=<%= category %>&type=<%= type %>&location=<%= location %>&salary=<%= maxSalary > 0 ? (long)maxSalary : "" %>&sortBy=<%= sortBy %>" class="active-filter-pill">
                                Keyword: "<%= search %>" <i class="bi bi-x-circle ms-1"></i>
                            </a>
                        <% } %>
                        <a href="findajob.jsp?viewAll=true" class="clear-all-pill-link">
                            <i class="bi bi-trash3 me-1"></i> Clear All
                        </a>
                    </div>
                <% } %>

                <!-- Result Status Header -->
                <div class="results-status-bar">
                    <div>
                        Showing <strong class="text-dark"><%= totalRecords %></strong> verified positions
                        <% if(search != null && !search.isEmpty()) { %> for "<em><%= search %></em>"<% } %>
                    </div>
                    <div class="live-status-indicator">
                        <span class="pulse-live-dot" style="width: 6px; height: 6px;"></span>
                        <span>Verified Database Openings</span>
                    </div>
                </div>

                <!-- Job Listings List -->
                <% if (jobs == null || jobs.isEmpty()) { %>
                    <div class="text-center py-5 bg-white rounded-4 border p-4 shadow-sm">
                        <div class="d-inline-flex align-items-center justify-content-center p-3 rounded-circle bg-light text-primary mb-3" style="width: 68px; height: 68px;">
                            <i class="bi bi-search fs-2"></i>
                        </div>
                        <h4 class="fw-bold text-dark mb-1">No Jobs Found Matching Criteria</h4>
                        <p class="text-muted mb-4" style="max-width: 480px; margin: 0 auto 20px;">
                            Try widening your filter selections, adjusting your salary range, or exploring our trending categories.
                        </p>
                        <a href="findajob.jsp?viewAll=true" class="btn btn-primary fw-bold px-4 py-2" style="border-radius: 9999px;">
                            <i class="bi bi-arrow-clockwise me-1"></i> View All Openings
                        </a>
                    </div>
                <% } else {
                    for(Job j : jobs) {
                        String jType = j.getType() != null ? j.getType() : "Full-time";
                        String typeBadgeClass = "badge-fulltime";
                        String typeIcon = "bi-briefcase-fill";
                        if("Remote".equalsIgnoreCase(jType)) {
                            typeBadgeClass = "badge-remote";
                            typeIcon = "bi-laptop-fill";
                        } else if("Part-time".equalsIgnoreCase(jType)) {
                            typeBadgeClass = "badge-parttime";
                            typeIcon = "bi-clock-fill";
                        } else if("Internship".equalsIgnoreCase(jType)) {
                            typeBadgeClass = "badge-internship";
                            typeIcon = "bi-mortarboard-fill";
                        }
                        
                        String compName = j.getCompany() != null ? j.getCompany() : "Company";
                        String compInitial = compName.length() > 0 ? compName.substring(0, 1).toUpperCase() : "C";
                        double sal = j.getSalary();
                        String[] avatarTheme = getAvatarTheme(compName);

                        // Parse structured tags from description
                        String rawDesc = j.getDescription();
                        String levelBadge = extractPattern(rawDesc, "Position Level:");
                        String expBadge = extractPattern(rawDesc, "Experience Required:");
                        String eduBadge = extractPattern(rawDesc, "Education:");
                        String cleanDesc = getCleanDescription(rawDesc);
                %>
                    <div class="modern-job-card">
                        <div class="job-card-flex">
                            
                            <!-- Left: Avatar + Job Info -->
                            <div class="job-card-main-col">
                                <div class="job-company-avatar" style="background: <%= avatarTheme[0] %>; color: <%= avatarTheme[1] %>;">
                                    <%= compInitial %>
                                </div>
                                <div class="job-details-col">
                                    <div class="job-title-row">
                                        <h3 class="job-card-title">
                                            <a href="apply.jsp?job_id=<%= j.getId() %>&jobId=<%= j.getId() %>">
                                                <%= j.getTitle() %>
                                            </a>
                                        </h3>
                                        <span class="job-pill-badge <%= typeBadgeClass %>">
                                            <i class="bi <%= typeIcon %>"></i> <%= jType %>
                                        </span>
                                    </div>
                                    
                                    <div class="job-meta-line">
                                        <span class="job-meta-item">
                                            <i class="bi bi-building text-secondary"></i> <%= compName %>
                                        </span>
                                        <span class="meta-dot">&bull;</span>
                                        <span class="job-meta-item">
                                            <i class="bi bi-geo-alt-fill text-danger"></i> <%= j.getLocation() != null ? j.getLocation() : "Nepal" %>
                                        </span>
                                        <span class="meta-dot">&bull;</span>
                                        <span class="verified-employer-chip">
                                            <i class="bi bi-patch-check-fill text-primary"></i> Verified
                                        </span>
                                    </div>

                                    <!-- Structured Meta Chips (Level, Experience, Education) -->
                                    <% if (!levelBadge.isEmpty() || !expBadge.isEmpty() || !eduBadge.isEmpty()) { %>
                                        <div class="job-chips-grid">
                                            <% if (!levelBadge.isEmpty()) { %>
                                                <span class="meta-chip meta-chip-level">
                                                    <i class="bi bi-bar-chart-fill"></i> <%= levelBadge %>
                                                </span>
                                            <% } %>
                                            <% if (!expBadge.isEmpty()) { %>
                                                <span class="meta-chip meta-chip-exp">
                                                    <i class="bi bi-award-fill"></i> <%= expBadge %>
                                                </span>
                                            <% } %>
                                            <% if (!eduBadge.isEmpty()) { %>
                                                <span class="meta-chip meta-chip-edu">
                                                    <i class="bi bi-mortarboard-fill"></i> <%= eduBadge %>
                                                </span>
                                            <% } %>
                                        </div>
                                    <% } %>

                                    <% if (!cleanDesc.isEmpty()) { %>
                                        <p class="job-desc-text">
                                            <%= cleanDesc %>
                                        </p>
                                    <% } %>
                                </div>
                            </div>

                            <!-- Right: Salary + Apply Button -->
                            <div class="job-action-col">
                                <div class="salary-badge-box">
                                    <div class="salary-small-label">Compensation</div>
                                    <% if(sal > 0) { %>
                                        <div class="salary-amount-text">
                                            <span class="salary-currency">NPR</span><%= NumberFormat.getNumberInstance(Locale.US).format((long)sal) %>
                                            <span class="salary-period">/mo</span>
                                        </div>
                                    <% } else { %>
                                        <span class="salary-negotiable-badge">Negotiable</span>
                                    <% } %>
                                </div>
                                
                                <a href="apply.jsp?job_id=<%= j.getId() %>&jobId=<%= j.getId() %>" class="btn-apply-direct">
                                    <span>Apply Now</span>
                                    <i class="bi bi-arrow-right-short fs-5"></i>
                                </a>
                            </div>

                        </div>
                    </div>
                <%  }
                } %>

                <!-- Pagination -->
                <% if(totalPages > 1) { 
                    int startPage = Math.max(1, pageNum - 2);
                    int endPage = Math.min(totalPages, pageNum + 2);
                    if (pageNum <= 3) {
                        endPage = Math.min(totalPages, 5);
                    }
                    if (pageNum >= totalPages - 2) {
                        startPage = Math.max(1, totalPages - 4);
                    }
                %>
                <nav class="mt-5" aria-label="Job listings pagination">
                    <ul class="pagination justify-content-center flex-wrap gap-2">
                        <% if(pageNum > 1) { %>
                            <li class="page-item">
                                <a class="page-link page-link-modern" href="findajob.jsp?page=<%= pageNum-1 %>&category=<%= category %>&type=<%= type %>&location=<%= location %>&salary=<%= maxSalary > 0 ? (long)maxSalary : "" %>&search=<%= search %>&sortBy=<%= sortBy %>">
                                    <i class="bi bi-chevron-left me-1"></i> Prev
                                </a>
                            </li>
                        <% } %>

                        <% if (startPage > 1) { %>
                            <li class="page-item <%= (1 == pageNum) ? "active" : "" %>">
                                <a class="page-link page-link-modern" href="findajob.jsp?page=1&category=<%= category %>&type=<%= type %>&location=<%= location %>&salary=<%= maxSalary > 0 ? (long)maxSalary : "" %>&search=<%= search %>&sortBy=<%= sortBy %>">1</a>
                            </li>
                            <% if (startPage > 2) { %>
                                <li class="page-item disabled"><span class="page-link page-link-modern border-0 bg-transparent text-muted">&hellip;</span></li>
                            <% } %>
                        <% } %>

                        <% for(int i = startPage; i <= endPage; i++) { %>
                            <li class="page-item <%= (i == pageNum) ? "active" : "" %>">
                                <a class="page-link page-link-modern" href="findajob.jsp?page=<%= i %>&category=<%= category %>&type=<%= type %>&location=<%= location %>&salary=<%= maxSalary > 0 ? (long)maxSalary : "" %>&search=<%= search %>&sortBy=<%= sortBy %>"><%= i %></a>
                            </li>
                        <% } %>

                        <% if (endPage < totalPages) { %>
                            <% if (endPage < totalPages - 1) { %>
                                <li class="page-item disabled"><span class="page-link page-link-modern border-0 bg-transparent text-muted">&hellip;</span></li>
                            <% } %>
                            <li class="page-item <%= (totalPages == pageNum) ? "active" : "" %>">
                                <a class="page-link page-link-modern" href="findajob.jsp?page=<%= totalPages %>&category=<%= category %>&type=<%= type %>&location=<%= location %>&salary=<%= maxSalary > 0 ? (long)maxSalary : "" %>&search=<%= search %>&sortBy=<%= sortBy %>"><%= totalPages %></a>
                            </li>
                        <% } %>

                        <% if(pageNum < totalPages) { %>
                            <li class="page-item">
                                <a class="page-link page-link-modern" href="findajob.jsp?page=<%= pageNum+1 %>&category=<%= category %>&type=<%= type %>&location=<%= location %>&salary=<%= maxSalary > 0 ? (long)maxSalary : "" %>&search=<%= search %>&sortBy=<%= sortBy %>">
                                    Next <i class="bi bi-chevron-right ms-1"></i>
                                </a>
                            </li>
                        <% } %>
                    </ul>
                </nav>
                <% } %>
            </div>
        </div>
    </div>

    <!-- Dynamic Footer -->
    <jsp:include page="footer.jsp" />

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

    <script>
        function handleTypeToggle(selectedType) {
            let params = new URLSearchParams(window.location.search);
            if(params.get('type') === selectedType) {
                params.delete('type');
            } else {
                params.set('type', selectedType);
            }
            params.set('page', '1');
            window.location.href = "findajob.jsp?" + params.toString();
        }

        function quickSelectLocation(loc) {
            var sel = document.getElementById('locationSelect');
            if (sel) {
                sel.value = loc;
                document.getElementById('filterForm').submit();
            }
        }

        function quickSelectSalary(amt) {
            var inp = document.getElementById('salaryInput');
            if (inp) {
                inp.value = amt;
                document.getElementById('filterForm').submit();
            }
        }
    </script>
</body>
</html>
