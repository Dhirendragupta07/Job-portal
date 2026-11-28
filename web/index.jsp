<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, dbHelper.MyConnect, model.Job, java.util.List, java.util.ArrayList, java.text.NumberFormat, java.util.Locale" %>
<%
    int totalJobs = 0;
    List<Job> featuredJobs = new ArrayList<Job>();
    
    Connection conn = null;
    Statement st = null;
    ResultSet rsCount = null;
    ResultSet rsFeatured = null;
    
    try {
        conn = MyConnect.connectDatab();
        if (conn != null) {
            st = conn.createStatement();
            
            // Total active jobs count
            try {
                rsCount = st.executeQuery("SELECT COUNT(*) AS total FROM jobs");
                if (rsCount.next()) {
                    totalJobs = rsCount.getInt("total");
                }
            } catch (Exception ignored) {}
            
            // Featured latest 6 jobs
            try {
                rsFeatured = st.executeQuery("SELECT * FROM jobs ORDER BY id DESC LIMIT 6");
                while (rsFeatured.next()) {
                    Job j = new Job();
                    j.setId(rsFeatured.getInt("id"));
                    j.setTitle(rsFeatured.getString("title"));
                    j.setCompany(rsFeatured.getString("company"));
                    j.setLocation(rsFeatured.getString("location"));
                    j.setSalary(rsFeatured.getDouble("salary"));
                    j.setDescription(rsFeatured.getString("description"));
                    j.setType(rsFeatured.getString("type"));
                    featuredJobs.add(j);
                }
            } catch (Exception ignored) {}
        }
    } catch (Exception e) {
        // Fallback gracefully
    } finally {
        if (rsCount != null) try { rsCount.close(); } catch (Exception ignored) {}
        if (rsFeatured != null) try { rsFeatured.close(); } catch (Exception ignored) {}
        if (st != null) try { st.close(); } catch (Exception ignored) {}
        if (conn != null) try { conn.close(); } catch (Exception ignored) {}
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>ElevateWorkforce &bull; Nepal's Premier Job &amp; Career Marketplace</title>
    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <!-- Bootstrap 5.3 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" crossorigin="anonymous">
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <!-- Design System Stylesheet Cache-Busted -->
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

    <!-- Embedded Guaranteed Horizontal Layout & Hero Background -->
    <style>
        .modern-hero {
            position: relative !important;
            background: 
                radial-gradient(ellipse 75% 70% at 50% 40%, rgba(255, 255, 255, 0.86) 0%, rgba(255, 255, 255, 0.60) 55%, rgba(248, 250, 252, 0.30) 85%, rgba(241, 245, 249, 0.60) 100%),
                url('<%= request.getContextPath() %>/images/hero_professional_bg.jpg') center 28% / cover no-repeat !important;
            padding: 85px 0 115px !important;
            overflow: hidden !important;
            border-bottom: 1px solid #e2e8f0 !important;
        }

        [data-theme="dark"] .modern-hero,
        html.dark-mode .modern-hero {
            background: 
                radial-gradient(ellipse 75% 70% at 50% 40%, rgba(15, 23, 42, 0.92) 0%, rgba(15, 23, 42, 0.95) 55%, rgba(11, 15, 25, 0.98) 100%),
                url('<%= request.getContextPath() %>/images/hero_professional_bg.jpg') center 28% / cover no-repeat !important;
            border-bottom-color: #1f2937 !important;
        }

        [data-theme="dark"] .hero-headline,
        html.dark-mode .hero-headline {
            color: #f8fafc !important;
        }

        [data-theme="dark"] .hero-subtitle,
        html.dark-mode .hero-subtitle {
            color: #94a3b8 !important;
        }

        [data-theme="dark"] .hero-pill-badge,
        html.dark-mode .hero-pill-badge {
            background: rgba(99, 102, 241, 0.2) !important;
            border-color: rgba(99, 102, 241, 0.35) !important;
            color: #c7d2fe !important;
        }

        [data-theme="dark"] .top-employers-container,
        html.dark-mode .top-employers-container {
            background: #111827 !important;
            border-color: #1f2937 !important;
        }

        [data-theme="dark"] .top-employers-badge-label,
        html.dark-mode .top-employers-badge-label {
            background: #111827 !important;
            border-right-color: #1f2937 !important;
        }

        [data-theme="dark"] .top-employers-badge-label h4,
        html.dark-mode .top-employers-badge-label h4 {
            color: #f8fafc !important;
        }

        [data-theme="dark"] .employer-chip,
        html.dark-mode .employer-chip {
            background: #1e293b !important;
            border-color: #334155 !important;
            color: #cbd5e1 !important;
        }

        .hero-backdrop-glow {
            position: absolute !important;
            top: 0 !important;
            left: 0 !important;
            width: 100% !important;
            height: 100% !important;
            background: 
                radial-gradient(circle at 10% 20%, rgba(79, 70, 229, 0.12) 0%, transparent 45%),
                radial-gradient(circle at 90% 25%, rgba(6, 182, 212, 0.12) 0%, transparent 45%) !important;
            filter: blur(35px) !important;
            pointer-events: none !important;
            z-index: 1 !important;
        }

        .hero-headline {
            color: #0f172a !important;
            position: relative !important;
            z-index: 2 !important;
        }

        .hero-headline .hero-gradient-text {
            background: linear-gradient(135deg, #4f46e5 0%, #7c3aed 50%, #2563eb 100%) !important;
            -webkit-background-clip: text !important;
            -webkit-text-fill-color: transparent !important;
            display: inline-block !important;
        }

        .hero-subtitle {
            color: #334155 !important;
            font-weight: 500 !important;
            position: relative !important;
            z-index: 2 !important;
        }

        .top-employers-container {
            background: #ffffff !important;
            border: 1px solid #e2e8f0 !important;
            border-radius: 12px !important;
            box-shadow: 0 4px 20px -4px rgba(15, 23, 42, 0.05) !important;
            padding: 10px 18px !important;
            display: flex !important;
            flex-direction: row !important;
            align-items: center !important;
            flex-wrap: nowrap !important;
            position: relative !important;
            overflow: hidden !important;
            width: 100% !important;
            box-sizing: border-box !important;
        }

        .top-employers-badge-label {
            display: flex !important;
            align-items: center !important;
            padding-right: 22px !important;
            padding-left: 6px !important;
            border-right: 1.5px solid #e2e8f0 !important;
            white-space: nowrap !important;
            flex-shrink: 0 !important;
            z-index: 5 !important;
            background: #ffffff !important;
        }

        .top-employers-badge-label h4 {
            font-size: 1rem !important;
            font-weight: 700 !important;
            color: #1e293b !important;
            letter-spacing: -0.01em !important;
            margin: 0 !important;
            white-space: nowrap !important;
        }

        .top-employers-marquee-viewport {
            flex: 1 !important;
            overflow: hidden !important;
            position: relative !important;
            display: flex !important;
            flex-direction: row !important;
            align-items: center !important;
            flex-wrap: nowrap !important;
            mask-image: linear-gradient(to right, transparent 0%, black 2.5%, black 97.5%, transparent 100%) !important;
            -webkit-mask-image: linear-gradient(to right, transparent 0%, black 2.5%, black 97.5%, transparent 100%) !important;
            padding-left: 14px !important;
            white-space: nowrap !important;
        }

        .top-employers-track {
            display: flex !important;
            flex-direction: row !important;
            align-items: center !important;
            flex-wrap: nowrap !important;
            gap: 16px !important;
            white-space: nowrap !important;
            animation: employersMarquee 38s linear infinite !important;
            will-change: transform !important;
        }

        .top-employers-track:hover {
            animation-play-state: paused !important;
        }

        @keyframes employersMarquee {
            0% {
                transform: translateX(0);
            }
            100% {
                transform: translateX(-50%);
            }
        }

        .employer-brand-item {
            text-decoration: none !important;
            display: inline-flex !important;
            align-items: center !important;
            justify-content: center !important;
            padding: 6px 14px !important;
            height: 48px !important;
            background: #ffffff !important;
            border: 1px solid #e2e8f0 !important;
            border-radius: 10px !important;
            box-shadow: 0 1px 3px rgba(0, 0, 0, 0.03) !important;
            transition: all 0.2s ease !important;
            flex-shrink: 0 !important;
            cursor: pointer !important;
            white-space: nowrap !important;
        }

        .employer-brand-item:hover {
            transform: translateY(-2px) !important;
            box-shadow: 0 6px 16px -2px rgba(15, 23, 42, 0.08) !important;
            border-color: #c7d2fe !important;
            background: #fafafa !important;
        }

        .logo-box {
            display: inline-flex !important;
            align-items: center !important;
            justify-content: center !important;
            height: 100% !important;
        }
    </style>
</head>
<body>

    <!-- Dynamic Header -->
    <jsp:include page="header.jsp" />

    <!-- Hero Section -->
    <header class="modern-hero text-center">
        <div class="hero-backdrop-glow"></div>
        <div class="container position-relative" style="z-index: 2;">
            <div class="hero-pill-badge animate-fade-in">
                <span class="status-dot"></span>
                <span>#1 Modern Career Platform in Nepal</span>
            </div>

            <h1 class="hero-headline animate-fade-in">
                Empowering Careers,<br>
                <span class="hero-gradient-text">Elevating Nepal's Workforce</span>
            </h1>

            <p class="hero-subtitle animate-fade-in">
                Connect directly with verified tech enterprises, fast-growing startups, and high-impact remote opportunities across Kathmandu, Pokhara, and beyond.
            </p>

            <!-- Integrated Search Hub -->
            <form action="findajob.jsp" method="get" class="search-hub-container animate-fade-in">
                <div class="row g-2 align-items-center">
                    <div class="col-lg-5 col-md-12">
                        <div class="search-field-group">
                            <i class="bi bi-search search-icon"></i>
                            <input type="text" name="search" class="search-field-input" placeholder="Job title, skills, or company..." autocomplete="off">
                        </div>
                    </div>
                    <div class="col-lg-3 col-md-6">
                        <div class="search-field-group">
                            <i class="bi bi-geo-alt search-icon"></i>
                            <select name="location" class="search-field-input" style="cursor: pointer;">
                                <option value="">All Locations (Nepal)</option>
                                <option value="Kathmandu">Kathmandu</option>
                                <option value="Pokhara">Pokhara</option>
                                <option value="Lalitpur">Lalitpur</option>
                                <option value="Biratnagar">Biratnagar</option>
                                <option value="Remote">Remote (Anywhere)</option>
                            </select>
                        </div>
                    </div>
                    <div class="col-lg-2 col-md-6">
                        <div class="search-field-group">
                            <i class="bi bi-briefcase search-icon"></i>
                            <select name="type" class="search-field-input" style="cursor: pointer;">
                                <option value="">Any Type</option>
                                <option value="Full-time">Full-time</option>
                                <option value="Part-time">Part-time</option>
                                <option value="Remote">Remote</option>
                                <option value="Internship">Internship</option>
                            </select>
                        </div>
                    </div>
                    <div class="col-lg-2 col-md-12">
                        <button type="submit" class="btn-search-submit">
                            <i class="bi bi-search"></i>
                            <span>Find Jobs</span>
                        </button>
                    </div>
                </div>
            </form>

            <!-- Trending Tags -->
            <div class="trending-tags-wrapper animate-fade-in">
                <span class="trending-label"><i class="bi bi-fire text-danger me-1"></i> Popular Searches:</span>
                <a href="findajob.jsp?search=Developer" class="trend-pill">Software Engineer</a>
                <a href="findajob.jsp?search=UI%2FUX" class="trend-pill">UI/UX Design</a>
                <a href="findajob.jsp?type=Remote" class="trend-pill">Remote Roles</a>
                <a href="findajob.jsp?category=Marketing" class="trend-pill">Digital Marketing</a>
                <a href="findajob.jsp?search=React" class="trend-pill">React / Frontend</a>
                <a href="findajob.jsp?category=Finance" class="trend-pill">Finance &amp; Accounts</a>
            </div>
        </div>
    </header>

    <!-- Floating Metrics Strip -->
    <div class="container position-relative" style="z-index: 5;">
        <div class="metrics-strip">
            <div class="row g-4 text-center text-md-start">
                <div class="col-lg-3 col-sm-6">
                    <div class="metric-item">
                        <div class="metric-icon-box">
                            <i class="bi bi-briefcase-fill"></i>
                        </div>
                        <div>
                            <h3 class="metric-number"><%= totalJobs > 0 ? totalJobs : "120" %>+</h3>
                            <p class="metric-label">Verified Active Jobs</p>
                        </div>
                    </div>
                </div>
                <div class="col-lg-3 col-sm-6">
                    <div class="metric-item">
                        <div class="metric-icon-box" style="background: #f5f3ff; color: #7c3aed;">
                            <i class="bi bi-buildings-fill"></i>
                        </div>
                        <div>
                            <h3 class="metric-number">250+</h3>
                            <p class="metric-label">Registered Companies</p>
                        </div>
                    </div>
                </div>
                <div class="col-lg-3 col-sm-6">
                    <div class="metric-item">
                        <div class="metric-icon-box" style="background: #ecfdf5; color: #10b981;">
                            <i class="bi bi-people-fill"></i>
                        </div>
                        <div>
                            <h3 class="metric-number">18,500+</h3>
                            <p class="metric-label">Placed Candidates</p>
                        </div>
                    </div>
                </div>
                <div class="col-lg-3 col-sm-6">
                    <div class="metric-item">
                        <div class="metric-icon-box" style="background: #fffbeb; color: #f59e0b;">
                            <i class="bi bi-patch-check-fill"></i>
                        </div>
                        <div>
                            <h3 class="metric-number">98.4%</h3>
                            <p class="metric-label">Hiring Match Rate</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- ==========================================================================
         Top Employers Marquee Strip (Hiring Partners)
         ========================================================================== -->
    <section class="mt-4 mb-2">
        <div class="container">
            <div class="top-employers-container">
                <div class="top-employers-badge-label">
                    <h4>Top Employers</h4>
                </div>

                <div class="top-employers-marquee-viewport">
                    <div class="top-employers-track">
                        <!-- Set 1 of Employer Logos -->
                        <a href="findajob.jsp?search=Maker" class="employer-brand-item" title="Maker's">
                            <div class="logo-box">
                                <svg viewBox="0 0 100 32" height="26">
                                    <rect width="32" height="32" rx="6" fill="#00a8ff" />
                                    <path d="M8 23V9h3.5l4.5 7.5L20.5 9H24v14h-3v-8.5l-4 6.5h-2l-4-6.5V23H8z" fill="#fff" />
                                    <text x="38" y="21" font-family="'Plus Jakarta Sans', sans-serif" font-weight="800" font-size="13" fill="#0284c7">maker's</text>
                                </svg>
                            </div>
                        </a>

                        <a href="findajob.jsp?search=Helios" class="employer-brand-item" title="Helios Hospital">
                            <div class="logo-box">
                                <svg viewBox="0 0 130 32" height="26">
                                    <g transform="translate(4, 2)">
                                        <path d="M14 2a12 12 0 1 0 12 12A12 12 0 0 0 14 2zm0 4a8 8 0 1 1-8 8 8 8 0 0 1 8-8z" fill="none" stroke="#00b4d8" stroke-width="2.8" stroke-linecap="round"/>
                                        <circle cx="14" cy="14" r="3.5" fill="#0077b6"/>
                                    </g>
                                    <text x="36" y="16" font-family="'Plus Jakarta Sans', sans-serif" font-weight="800" font-size="13" fill="#0f172a">helios</text>
                                    <text x="36" y="26" font-family="'Plus Jakarta Sans', sans-serif" font-weight="600" font-size="8.5" fill="#64748b" letter-spacing="0.5">HOSPITAL</text>
                                </svg>
                            </div>
                        </a>

                        <a href="findajob.jsp?search=newmew" class="employer-brand-item" title="newmew">
                            <div class="logo-box">
                                <svg viewBox="0 0 100 32" height="24">
                                    <text x="4" y="22" font-family="'Plus Jakarta Sans', sans-serif" font-weight="800" font-size="19" fill="#0284c7" letter-spacing="-0.5">new<tspan fill="#38bdf8">mew</tspan></text>
                                </svg>
                            </div>
                        </a>

                        <a href="findajob.jsp?search=Infodev" class="employer-brand-item" title="INFODEV">
                            <div class="logo-box">
                                <svg viewBox="0 0 115 32" height="26">
                                    <g transform="translate(2, 4)">
                                        <circle cx="4" cy="4" r="2.5" fill="#f59e0b" />
                                        <circle cx="12" cy="4" r="2.5" fill="#f59e0b" />
                                        <circle cx="20" cy="4" r="2.5" fill="#f59e0b" />
                                        <circle cx="4" cy="12" r="2.5" fill="#f59e0b" />
                                        <circle cx="12" cy="12" r="2.5" fill="#d97706" />
                                        <circle cx="20" cy="12" r="2.5" fill="#f59e0b" />
                                        <circle cx="4" cy="20" r="2.5" fill="#f59e0b" />
                                        <circle cx="12" cy="20" r="2.5" fill="#f59e0b" />
                                        <circle cx="20" cy="20" r="2.5" fill="#d97706" />
                                    </g>
                                    <text x="32" y="20" font-family="'Plus Jakarta Sans', sans-serif" font-weight="800" font-size="12" fill="#d97706" letter-spacing="0.5">INFODEV</text>
                                </svg>
                            </div>
                        </a>

                        <a href="findajob.jsp?search=alaya" class="employer-brand-item" title="alaya">
                            <div class="logo-box">
                                <svg viewBox="0 0 95 32" height="24">
                                    <circle cx="40" cy="6" r="2.5" fill="#ec4899" />
                                    <circle cx="34" cy="7.5" r="2" fill="#3b82f6" />
                                    <circle cx="46" cy="7.5" r="2" fill="#10b981" />
                                    <text x="8" y="23" font-family="'Plus Jakarta Sans', sans-serif" font-weight="800" font-size="18" fill="#1e1b4b" letter-spacing="-0.3">alaya</text>
                                </svg>
                            </div>
                        </a>

                        <a href="findajob.jsp?search=RK+Group" class="employer-brand-item" title="RK GROUP">
                            <div class="logo-box">
                                <svg viewBox="0 0 115 32" height="26">
                                    <circle cx="16" cy="16" r="13" fill="none" stroke="#cbd5e1" stroke-width="1.2" />
                                    <text x="8" y="21" font-family="'Times New Roman', Georgia, serif" font-style="italic" font-weight="700" font-size="16" fill="#1e293b">RK</text>
                                    <text x="36" y="20" font-family="'Plus Jakarta Sans', sans-serif" font-weight="700" font-size="11" fill="#475569" letter-spacing="1">GROUP</text>
                                </svg>
                            </div>
                        </a>

                        <a href="findajob.jsp?search=Taanisi" class="employer-brand-item" title="Taanisi">
                            <div class="logo-box">
                                <svg viewBox="0 0 110 32" height="26">
                                    <g transform="translate(4, 6)">
                                        <circle cx="10" cy="10" r="3" fill="#0284c7" />
                                        <circle cx="10" cy="2" r="2.5" fill="#38bdf8" />
                                        <circle cx="18" cy="10" r="2.5" fill="#38bdf8" />
                                        <circle cx="10" cy="18" r="2.5" fill="#38bdf8" />
                                        <circle cx="2" cy="10" r="2.5" fill="#38bdf8" />
                                    </g>
                                    <text x="32" y="16" font-family="'Plus Jakarta Sans', sans-serif" font-weight="800" font-size="12" fill="#0f172a">Taanisi</text>
                                    <text x="32" y="25" font-family="'Plus Jakarta Sans', sans-serif" font-weight="500" font-size="7" fill="#64748b">Health Tech</text>
                                </svg>
                            </div>
                        </a>

                        <a href="findajob.jsp?search=Saurabh" class="employer-brand-item" title="SAURABH GROUP">
                            <div class="logo-box">
                                <svg viewBox="0 0 120 32" height="26">
                                    <rect x="2" y="4" width="24" height="24" rx="4" fill="#fed7aa" />
                                    <path d="M7 21l7-13 7 13h-4l-3-6-3 6H7z" fill="#ea580c" />
                                    <text x="32" y="16" font-family="'Plus Jakarta Sans', sans-serif" font-weight="800" font-size="10.5" fill="#ea580c" letter-spacing="0.5">SAURABH</text>
                                    <text x="32" y="26" font-family="'Plus Jakarta Sans', sans-serif" font-weight="700" font-size="9" fill="#78716c" letter-spacing="1">GROUP</text>
                                </svg>
                            </div>
                        </a>

                        <a href="findajob.jsp?search=Himalayan+Java" class="employer-brand-item" title="Himalayan Java">
                            <div class="logo-box">
                                <svg viewBox="0 0 130 32" height="26">
                                    <path d="M4 24L13 8l6 10 5-7 8 13H4z" fill="#fef3c7" stroke="#b45309" stroke-width="1.2" />
                                    <text x="38" y="16" font-family="'Plus Jakarta Sans', sans-serif" font-weight="800" font-size="11" fill="#78350f">HIMALAYAN</text>
                                    <text x="38" y="26" font-family="'Plus Jakarta Sans', sans-serif" font-weight="600" font-size="8" fill="#92400e" letter-spacing="0.5">JAVA COFFEE</text>
                                </svg>
                            </div>
                        </a>

                        <a href="findajob.jsp?search=Gorkha+Brewery" class="employer-brand-item" title="Gorkha Brewery">
                            <div class="logo-box">
                                <svg viewBox="0 0 135 32" height="26">
                                    <rect x="2" y="3" width="26" height="26" rx="4" fill="#006837" />
                                    <path d="M7 8c3 2 7 6 9 12-2-1-6-3-9-4 1-3 0-6 0-8z" fill="#fff" />
                                    <path d="M23 8c-3 2-7 6-9 12 2-1 6-3 9-4-1-3 0-6 0-8z" fill="#fff" />
                                    <text x="34" y="16" font-family="'Plus Jakarta Sans', sans-serif" font-weight="800" font-size="11" fill="#006837">GORKHA</text>
                                    <text x="34" y="26" font-family="'Plus Jakarta Sans', sans-serif" font-weight="700" font-size="8.5" fill="#475569" letter-spacing="0.8">BREWERY</text>
                                </svg>
                            </div>
                        </a>

                        <a href="findajob.jsp?search=Sterling+Wells" class="employer-brand-item" title="Sterling Wells">
                            <div class="logo-box">
                                <svg viewBox="0 0 135 32" height="26">
                                    <path d="M4 24L12 8l4 8-3 6H9l2-4-3-6-4 10z" fill="#1e3a8a" />
                                    <path d="M16 24L24 8l3 6-5 10h-4l3-6-3-6-3 8z" fill="#dc2626" />
                                    <text x="34" y="16" font-family="'Plus Jakarta Sans', sans-serif" font-weight="800" font-size="11" fill="#1e3a8a">Sterling</text>
                                    <text x="79" y="16" font-family="'Plus Jakarta Sans', sans-serif" font-weight="800" font-size="11" fill="#dc2626">Wells</text>
                                    <text x="34" y="26" font-family="'Plus Jakarta Sans', sans-serif" font-weight="500" font-size="7.5" fill="#64748b">CONSULTING</text>
                                </svg>
                            </div>
                        </a>

                        <a href="findajob.jsp?search=Neptron" class="employer-brand-item" title="Neptron">
                            <div class="logo-box">
                                <svg viewBox="0 0 110 32" height="26">
                                    <path d="M4 16l8-10h6l-8 10 8 10h-6z" fill="#0284c7" />
                                    <path d="M12 16l6-8h4l-6 8 6 8h-4z" fill="#06b6d4" />
                                    <text x="28" y="21" font-family="'Plus Jakarta Sans', sans-serif" font-weight="800" font-size="14" fill="#0f172a" letter-spacing="-0.3">nep<tspan fill="#0284c7">tron</tspan></text>
                                </svg>
                            </div>
                        </a>

                        <a href="findajob.jsp?search=Chaudhary" class="employer-brand-item" title="Chaudhary Group">
                            <div class="logo-box">
                                <svg viewBox="0 0 115 32" height="26">
                                    <rect x="2" y="4" width="24" height="24" rx="4" fill="#dc2626" />
                                    <text x="5" y="21" font-family="'Plus Jakarta Sans', sans-serif" font-weight="900" font-size="14" fill="#ffffff">CG</text>
                                    <text x="32" y="16" font-family="'Plus Jakarta Sans', sans-serif" font-weight="800" font-size="10.5" fill="#1e293b">CHAUDHARY</text>
                                    <text x="32" y="26" font-family="'Plus Jakarta Sans', sans-serif" font-weight="600" font-size="8" fill="#64748b">CORP</text>
                                </svg>
                            </div>
                        </a>

                        <a href="findajob.jsp?search=eSewa" class="employer-brand-item" title="eSewa">
                            <div class="logo-box">
                                <svg viewBox="0 0 100 32" height="26">
                                    <rect x="2" y="4" width="24" height="24" rx="4" fill="#60bb46" />
                                    <text x="9" y="21" font-family="'Plus Jakarta Sans', sans-serif" font-weight="900" font-size="14" fill="#ffffff">e</text>
                                    <text x="32" y="20" font-family="'Plus Jakarta Sans', sans-serif" font-weight="800" font-size="14" fill="#60bb46">eSewa</text>
                                </svg>
                            </div>
                        </a>

                        <a href="findajob.jsp?search=Khalti" class="employer-brand-item" title="Khalti">
                            <div class="logo-box">
                                <svg viewBox="0 0 95 32" height="26">
                                    <rect x="2" y="4" width="24" height="24" rx="4" fill="#5c2d91" />
                                    <text x="9" y="21" font-family="'Plus Jakarta Sans', sans-serif" font-weight="900" font-size="14" fill="#ffffff">K</text>
                                    <text x="32" y="20" font-family="'Plus Jakarta Sans', sans-serif" font-weight="800" font-size="13" fill="#5c2d91">khalti</text>
                                </svg>
                            </div>
                        </a>

                        <!-- Set 2 (Duplicate for Seamless Infinite Marquee Loop) -->
                        <a href="findajob.jsp?search=Maker" class="employer-brand-item" title="Maker's">
                            <div class="logo-box">
                                <svg viewBox="0 0 100 32" height="26">
                                    <rect width="32" height="32" rx="6" fill="#00a8ff" />
                                    <path d="M8 23V9h3.5l4.5 7.5L20.5 9H24v14h-3v-8.5l-4 6.5h-2l-4-6.5V23H8z" fill="#fff" />
                                    <text x="38" y="21" font-family="'Plus Jakarta Sans', sans-serif" font-weight="800" font-size="13" fill="#0284c7">maker's</text>
                                </svg>
                            </div>
                        </a>

                        <a href="findajob.jsp?search=Helios" class="employer-brand-item" title="Helios Hospital">
                            <div class="logo-box">
                                <svg viewBox="0 0 130 32" height="26">
                                    <g transform="translate(4, 2)">
                                        <path d="M14 2a12 12 0 1 0 12 12A12 12 0 0 0 14 2zm0 4a8 8 0 1 1-8 8 8 8 0 0 1 8-8z" fill="none" stroke="#00b4d8" stroke-width="2.8" stroke-linecap="round"/>
                                        <circle cx="14" cy="14" r="3.5" fill="#0077b6"/>
                                    </g>
                                    <text x="36" y="16" font-family="'Plus Jakarta Sans', sans-serif" font-weight="800" font-size="13" fill="#0f172a">helios</text>
                                    <text x="36" y="26" font-family="'Plus Jakarta Sans', sans-serif" font-weight="600" font-size="8.5" fill="#64748b" letter-spacing="0.5">HOSPITAL</text>
                                </svg>
                            </div>
                        </a>

                        <a href="findajob.jsp?search=newmew" class="employer-brand-item" title="newmew">
                            <div class="logo-box">
                                <svg viewBox="0 0 100 32" height="24">
                                    <text x="4" y="22" font-family="'Plus Jakarta Sans', sans-serif" font-weight="800" font-size="19" fill="#0284c7" letter-spacing="-0.5">new<tspan fill="#38bdf8">mew</tspan></text>
                                </svg>
                            </div>
                        </a>

                        <a href="findajob.jsp?search=Infodev" class="employer-brand-item" title="INFODEV">
                            <div class="logo-box">
                                <svg viewBox="0 0 115 32" height="26">
                                    <g transform="translate(2, 4)">
                                        <circle cx="4" cy="4" r="2.5" fill="#f59e0b" />
                                        <circle cx="12" cy="4" r="2.5" fill="#f59e0b" />
                                        <circle cx="20" cy="4" r="2.5" fill="#f59e0b" />
                                        <circle cx="4" cy="12" r="2.5" fill="#f59e0b" />
                                        <circle cx="12" cy="12" r="2.5" fill="#d97706" />
                                        <circle cx="20" cy="12" r="2.5" fill="#f59e0b" />
                                        <circle cx="4" cy="20" r="2.5" fill="#f59e0b" />
                                        <circle cx="12" cy="20" r="2.5" fill="#f59e0b" />
                                        <circle cx="20" cy="20" r="2.5" fill="#d97706" />
                                    </g>
                                    <text x="32" y="20" font-family="'Plus Jakarta Sans', sans-serif" font-weight="800" font-size="12" fill="#d97706" letter-spacing="0.5">INFODEV</text>
                                </svg>
                            </div>
                        </a>

                        <a href="findajob.jsp?search=alaya" class="employer-brand-item" title="alaya">
                            <div class="logo-box">
                                <svg viewBox="0 0 95 32" height="24">
                                    <circle cx="40" cy="6" r="2.5" fill="#ec4899" />
                                    <circle cx="34" cy="7.5" r="2" fill="#3b82f6" />
                                    <circle cx="46" cy="7.5" r="2" fill="#10b981" />
                                    <text x="8" y="23" font-family="'Plus Jakarta Sans', sans-serif" font-weight="800" font-size="18" fill="#1e1b4b" letter-spacing="-0.3">alaya</text>
                                </svg>
                            </div>
                        </a>

                        <a href="findajob.jsp?search=RK+Group" class="employer-brand-item" title="RK GROUP">
                            <div class="logo-box">
                                <svg viewBox="0 0 115 32" height="26">
                                    <circle cx="16" cy="16" r="13" fill="none" stroke="#cbd5e1" stroke-width="1.2" />
                                    <text x="8" y="21" font-family="'Times New Roman', Georgia, serif" font-style="italic" font-weight="700" font-size="16" fill="#1e293b">RK</text>
                                    <text x="36" y="20" font-family="'Plus Jakarta Sans', sans-serif" font-weight="700" font-size="11" fill="#475569" letter-spacing="1">GROUP</text>
                                </svg>
                            </div>
                        </a>

                        <a href="findajob.jsp?search=Taanisi" class="employer-brand-item" title="Taanisi">
                            <div class="logo-box">
                                <svg viewBox="0 0 110 32" height="26">
                                    <g transform="translate(4, 6)">
                                        <circle cx="10" cy="10" r="3" fill="#0284c7" />
                                        <circle cx="10" cy="2" r="2.5" fill="#38bdf8" />
                                        <circle cx="18" cy="10" r="2.5" fill="#38bdf8" />
                                        <circle cx="10" cy="18" r="2.5" fill="#38bdf8" />
                                        <circle cx="2" cy="10" r="2.5" fill="#38bdf8" />
                                    </g>
                                    <text x="32" y="16" font-family="'Plus Jakarta Sans', sans-serif" font-weight="800" font-size="12" fill="#0f172a">Taanisi</text>
                                    <text x="32" y="25" font-family="'Plus Jakarta Sans', sans-serif" font-weight="500" font-size="7" fill="#64748b">Health Tech</text>
                                </svg>
                            </div>
                        </a>

                        <a href="findajob.jsp?search=Saurabh" class="employer-brand-item" title="SAURABH GROUP">
                            <div class="logo-box">
                                <svg viewBox="0 0 120 32" height="26">
                                    <rect x="2" y="4" width="24" height="24" rx="4" fill="#fed7aa" />
                                    <path d="M7 21l7-13 7 13h-4l-3-6-3 6H7z" fill="#ea580c" />
                                    <text x="32" y="16" font-family="'Plus Jakarta Sans', sans-serif" font-weight="800" font-size="10.5" fill="#ea580c" letter-spacing="0.5">SAURABH</text>
                                    <text x="32" y="26" font-family="'Plus Jakarta Sans', sans-serif" font-weight="700" font-size="9" fill="#78716c" letter-spacing="1">GROUP</text>
                                </svg>
                            </div>
                        </a>

                        <a href="findajob.jsp?search=Himalayan+Java" class="employer-brand-item" title="Himalayan Java">
                            <div class="logo-box">
                                <svg viewBox="0 0 130 32" height="26">
                                    <path d="M4 24L13 8l6 10 5-7 8 13H4z" fill="#fef3c7" stroke="#b45309" stroke-width="1.2" />
                                    <text x="38" y="16" font-family="'Plus Jakarta Sans', sans-serif" font-weight="800" font-size="11" fill="#78350f">HIMALAYAN</text>
                                    <text x="38" y="26" font-family="'Plus Jakarta Sans', sans-serif" font-weight="600" font-size="8" fill="#92400e" letter-spacing="0.5">JAVA COFFEE</text>
                                </svg>
                            </div>
                        </a>

                        <a href="findajob.jsp?search=Gorkha+Brewery" class="employer-brand-item" title="Gorkha Brewery">
                            <div class="logo-box">
                                <svg viewBox="0 0 135 32" height="26">
                                    <rect x="2" y="3" width="26" height="26" rx="4" fill="#006837" />
                                    <path d="M7 8c3 2 7 6 9 12-2-1-6-3-9-4 1-3 0-6 0-8z" fill="#fff" />
                                    <path d="M23 8c-3 2-7 6-9 12 2-1 6-3 9-4-1-3 0-6 0-8z" fill="#fff" />
                                    <text x="34" y="16" font-family="'Plus Jakarta Sans', sans-serif" font-weight="800" font-size="11" fill="#006837">GORKHA</text>
                                    <text x="34" y="26" font-family="'Plus Jakarta Sans', sans-serif" font-weight="700" font-size="8.5" fill="#475569" letter-spacing="0.8">BREWERY</text>
                                </svg>
                            </div>
                        </a>

                        <a href="findajob.jsp?search=Sterling+Wells" class="employer-brand-item" title="Sterling Wells">
                            <div class="logo-box">
                                <svg viewBox="0 0 135 32" height="26">
                                    <path d="M4 24L12 8l4 8-3 6H9l2-4-3-6-4 10z" fill="#1e3a8a" />
                                    <path d="M16 24L24 8l3 6-5 10h-4l3-6-3-6-3 8z" fill="#dc2626" />
                                    <text x="34" y="16" font-family="'Plus Jakarta Sans', sans-serif" font-weight="800" font-size="11" fill="#1e3a8a">Sterling</text>
                                    <text x="79" y="16" font-family="'Plus Jakarta Sans', sans-serif" font-weight="800" font-size="11" fill="#dc2626">Wells</text>
                                    <text x="34" y="26" font-family="'Plus Jakarta Sans', sans-serif" font-weight="500" font-size="7.5" fill="#64748b">CONSULTING</text>
                                </svg>
                            </div>
                        </a>

                        <a href="findajob.jsp?search=Neptron" class="employer-brand-item" title="Neptron">
                            <div class="logo-box">
                                <svg viewBox="0 0 110 32" height="26">
                                    <path d="M4 16l8-10h6l-8 10 8 10h-6z" fill="#0284c7" />
                                    <path d="M12 16l6-8h4l-6 8 6 8h-4z" fill="#06b6d4" />
                                    <text x="28" y="21" font-family="'Plus Jakarta Sans', sans-serif" font-weight="800" font-size="14" fill="#0f172a" letter-spacing="-0.3">nep<tspan fill="#0284c7">tron</tspan></text>
                                </svg>
                            </div>
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Explore by Category Section -->
    <section class="py-5 mt-4">
        <div class="container">
            <div class="text-center mb-5">
                <span class="section-tag">Marketplace Sectors</span>
                <h2 class="section-title">Explore by High-Demand Categories</h2>
                <p class="section-subtitle">Discover positions curated across top technical, financial, and digital industries throughout Nepal.</p>
            </div>

            <div class="row g-4">
                <div class="col-lg-4 col-md-6">
                    <a href="findajob.jsp?category=IT" class="category-card">
                        <div class="feature-icon-wrapper blue mb-3" style="width: 52px; height: 52px; font-size: 1.5rem;">
                            <i class="bi bi-code-slash"></i>
                        </div>
                        <h4>Software &amp; Engineering</h4>
                        <p>Frontend, Full-Stack, Python, Java, Mobile App, Cloud &amp; DevOps roles.</p>
                        <span class="category-badge">Explore 45+ Jobs <i class="bi bi-arrow-right"></i></span>
                    </a>
                </div>

                <div class="col-lg-4 col-md-6">
                    <a href="findajob.jsp?category=Design" class="category-card">
                        <div class="feature-icon-wrapper purple mb-3" style="width: 52px; height: 52px; font-size: 1.5rem;">
                            <i class="bi bi-palette-fill"></i>
                        </div>
                        <h4>UI/UX &amp; Creative Design</h4>
                        <p>Product Designers, Design Systems, UX Researchers, Graphic &amp; Motion Artists.</p>
                        <span class="category-badge">Explore 28+ Jobs <i class="bi bi-arrow-right"></i></span>
                    </a>
                </div>

                <div class="col-lg-4 col-md-6">
                    <a href="findajob.jsp?category=Marketing" class="category-card">
                        <div class="feature-icon-wrapper amber mb-3" style="width: 52px; height: 52px; font-size: 1.5rem;">
                            <i class="bi bi-graph-up-arrow"></i>
                        </div>
                        <h4>Growth &amp; Digital Marketing</h4>
                        <p>SEO Specialists, Performance Marketers, Content Strategists &amp; Social Leads.</p>
                        <span class="category-badge">Explore 34+ Jobs <i class="bi bi-arrow-right"></i></span>
                    </a>
                </div>

                <div class="col-lg-4 col-md-6">
                    <a href="findajob.jsp?category=Finance" class="category-card">
                        <div class="feature-icon-wrapper emerald mb-3" style="width: 52px; height: 52px; font-size: 1.5rem;">
                            <i class="bi bi-cash-stack"></i>
                        </div>
                        <h4>Finance &amp; Corporate Accounting</h4>
                        <p>Chartered Accountants, Financial Analysts, Bookkeepers, and Banking Officers.</p>
                        <span class="category-badge">Explore 22+ Jobs <i class="bi bi-arrow-right"></i></span>
                    </a>
                </div>

                <div class="col-lg-4 col-md-6">
                    <a href="findajob.jsp?type=Remote" class="category-card">
                        <div class="feature-icon-wrapper blue mb-3" style="width: 52px; height: 52px; font-size: 1.5rem;">
                            <i class="bi bi-globe-americas"></i>
                        </div>
                        <h4>Global Remote Careers</h4>
                        <p>Work for international tech startups from the comfort of your home in Nepal.</p>
                        <span class="category-badge">Explore 40+ Jobs <i class="bi bi-arrow-right"></i></span>
                    </a>
                </div>

                <div class="col-lg-4 col-md-6">
                    <a href="findajob.jsp" class="category-card">
                        <div class="feature-icon-wrapper purple mb-3" style="width: 52px; height: 52px; font-size: 1.5rem;">
                            <i class="bi bi-mortarboard-fill"></i>
                        </div>
                        <h4>Internships &amp; Entry-Level</h4>
                        <p>Kickstart your career journey with guided mentorship and verified entry-level roles.</p>
                        <span class="category-badge">Explore 19+ Jobs <i class="bi bi-arrow-right"></i></span>
                    </a>
                </div>
            </div>
        </div>
    </section>

    <!-- Featured & Latest Jobs Showcase -->
    <section class="py-5 bg-surface-alt" style="background-color: #f1f5f9; border-top: 1px solid #e2e8f0; border-bottom: 1px solid #e2e8f0;">
        <div class="container">
            <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-end mb-4 gap-3">
                <div>
                    <span class="section-tag">Verified Openings</span>
                    <h2 class="section-title mb-0">Featured Job Opportunities</h2>
                </div>
                <div>
                    <a href="findajob.jsp" class="btn btn-outline-primary fw-bold" style="border-radius: var(--radius-pill); padding: 8px 24px;">
                        View All Listings (<%= totalJobs %>) <i class="bi bi-chevron-right ms-1"></i>
                    </a>
                </div>
            </div>

            <div class="row g-4">
                <%
                    if (!featuredJobs.isEmpty()) {
                        for (Job job : featuredJobs) {
                            String jType = job.getType() != null ? job.getType() : "Full-time";
                            String typeClass = "full-time";
                            if ("Remote".equalsIgnoreCase(jType)) typeClass = "remote";
                            else if ("Part-time".equalsIgnoreCase(jType)) typeClass = "part-time";
                            
                            String compName = job.getCompany() != null ? job.getCompany() : "Company";
                            String compInitial = compName.length() > 0 ? compName.substring(0, 1).toUpperCase() : "C";
                            double salary = job.getSalary();
                %>
                <div class="col-lg-4 col-md-6">
                    <div class="job-card-modern">
                        <div class="job-header">
                            <div class="company-badge-avatar">
                                <%= compInitial %>
                            </div>
                            <span class="job-type-pill <%= typeClass %>"><%= jType %></span>
                        </div>

                        <h3 class="job-title">
                            <a href="findajob.jsp?search=<%= java.net.URLEncoder.encode(job.getTitle(), "UTF-8") %>" style="color: inherit; text-decoration: none;">
                                <%= job.getTitle() %>
                            </a>
                        </h3>
                        <div class="company-name">
                            <i class="bi bi-building"></i> <%= compName %> &bull; <i class="bi bi-geo-alt"></i> <%= job.getLocation() != null ? job.getLocation() : "Nepal" %>
                        </div>

                        <p class="job-desc-snippet">
                            <%= job.getDescription() != null && job.getDescription().length() > 95 ? job.getDescription().substring(0, 95) + "..." : (job.getDescription() != null ? job.getDescription() : "Exciting opportunity with growth potential and collaborative team.") %>
                        </p>

                        <div class="d-flex justify-content-between align-items-center mt-auto pt-3 border-top">
                            <div>
                                <small class="text-muted d-block" style="font-size: 0.75rem;">Compensation</small>
                                <strong style="color: var(--text-title); font-size: 0.95rem;">
                                    <% if (salary > 0) { %>
                                        Rs. <%= NumberFormat.getNumberInstance(Locale.US).format((long)salary) %>
                                    <% } else { %>
                                        Negotiable
                                    <% } %>
                                </strong>
                            </div>
                            <a href="apply.jsp?job_id=<%= job.getId() %>" class="btn btn-sm btn-primary fw-bold" style="border-radius: var(--radius-pill); padding: 6px 18px;">
                                Apply Now <i class="bi bi-arrow-up-right"></i>
                            </a>
                        </div>
                    </div>
                </div>
                <%
                        }
                    } else {
                %>
                <div class="col-12 text-center py-5">
                    <i class="bi bi-inbox fs-1 text-muted d-block mb-3"></i>
                    <h4 class="text-muted">No jobs posted right now.</h4>
                    <p class="text-muted">Be the first to post a new opening!</p>
                    <a href="admin/addnewjob.jsp" class="btn btn-primary mt-2">Post a Job</a>
                </div>
                <%
                    }
                %>
            </div>
        </div>
    </section>

    <!-- How It Works Section -->
    <section class="py-5 my-3">
        <div class="container">
            <div class="text-center mb-5">
                <span class="section-tag">Seamless Journey</span>
                <h2 class="section-title">How ElevateWorkforce Works</h2>
                <p class="section-subtitle">Take control of your professional path with an intuitive, guided hiring workflow.</p>
            </div>

            <div class="row g-4">
                <div class="col-md-4">
                    <div class="step-card">
                        <div class="step-number-badge">1</div>
                        <h4 class="fw-bold mb-2">Build Your Profile</h4>
                        <p class="text-muted" style="font-size: 0.95rem;">Register for free, complete your professional resume, highlight verified skillsets, and set your career preferences.</p>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="step-card">
                        <div class="step-number-badge">2</div>
                        <h4 class="fw-bold mb-2">Browse &amp; One-Click Apply</h4>
                        <p class="text-muted" style="font-size: 0.95rem;">Explore curated verified positions across Nepal or remote markets. Submit direct applications with instant confirmation.</p>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="step-card">
                        <div class="step-number-badge">3</div>
                        <h4 class="fw-bold mb-2">Interview &amp; Get Hired</h4>
                        <p class="text-muted" style="font-size: 0.95rem;">Connect with hiring managers, track application milestones in real-time, negotiate fair pay, and launch your dream role.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Why Choose Us / Value Proposition -->
    <section class="py-5" style="background: #ffffff; border-top: 1px solid #e2e8f0; border-bottom: 1px solid #e2e8f0;">
        <div class="container">
            <div class="row align-items-center g-5">
                <div class="col-lg-6">
                    <div class="position-relative">
                        <img src="images/office.png" alt="Collaborative Workspace" class="img-fluid rounded-4 shadow-lg" style="object-fit: cover; max-height: 480px; width: 100%;">
                        <div style="position: absolute; bottom: -20px; right: 20px; background: rgba(255,255,255,0.95); backdrop-filter: blur(10px); padding: 18px 24px; border-radius: 16px; box-shadow: 0 10px 25px rgba(0,0,0,0.12); border: 1px solid rgba(255,255,255,0.8);">
                            <div class="d-flex align-items-center gap-3">
                                <div style="width: 44px; height: 44px; border-radius: 50%; background: #ecfdf5; color: #10b981; display: flex; align-items: center; justify-content: center; font-size: 1.3rem;">
                                    <i class="bi bi-shield-check"></i>
                                </div>
                                <div>
                                    <strong class="d-block" style="color: #0f172a; font-size: 0.95rem;">100% Verified</strong>
                                    <span style="color: #64748b; font-size: 0.8rem;">Every employer manually audited</span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-lg-6">
                    <span class="section-tag">The Elevate Advantage</span>
                    <h2 class="section-title">Why Job Seekers and Employers Trust Us</h2>
                    <p class="text-muted mb-4" style="font-size: 1rem; line-height: 1.7;">
                        ElevateWorkforce Solutions was built to solve the frustration of outdated job portals in Nepal. We combine clean design, zero fake vacancies, direct employer communication, and rapid candidate reviews.
                    </p>

                    <div class="row g-3">
                        <div class="col-sm-6">
                            <div class="d-flex align-items-start gap-3">
                                <div class="feature-icon-wrapper blue" style="width: 40px; height: 40px; font-size: 1.1rem; flex-shrink: 0;">
                                    <i class="bi bi-patch-check"></i>
                                </div>
                                <div>
                                    <h5 class="fw-bold mb-1" style="font-size: 0.98rem;">No Fake Postings</h5>
                                    <p class="text-muted mb-0" style="font-size: 0.85rem;">Strict vetting ensures genuine vacancies with transparent compensation.</p>
                                </div>
                            </div>
                        </div>

                        <div class="col-sm-6">
                            <div class="d-flex align-items-start gap-3">
                                <div class="feature-icon-wrapper purple" style="width: 40px; height: 40px; font-size: 1.1rem; flex-shrink: 0;">
                                    <i class="bi bi-lightning-charge"></i>
                                </div>
                                <div>
                                    <h5 class="fw-bold mb-1" style="font-size: 0.98rem;">Fast Turnaround</h5>
                                    <p class="text-muted mb-0" style="font-size: 0.85rem;">Average response time under 48 hours for verified applicants.</p>
                                </div>
                            </div>
                        </div>

                        <div class="col-sm-6">
                            <div class="d-flex align-items-start gap-3">
                                <div class="feature-icon-wrapper emerald" style="width: 40px; height: 40px; font-size: 1.1rem; flex-shrink: 0;">
                                    <i class="bi bi-currency-exchange"></i>
                                </div>
                                <div>
                                    <h5 class="fw-bold mb-1" style="font-size: 0.98rem;">Salary Transparency</h5>
                                    <p class="text-muted mb-0" style="font-size: 0.85rem;">Know the benchmark compensation in NPR before spending time applying.</p>
                                </div>
                            </div>
                        </div>

                        <div class="col-sm-6">
                            <div class="d-flex align-items-start gap-3">
                                <div class="feature-icon-wrapper amber" style="width: 40px; height: 40px; font-size: 1.1rem; flex-shrink: 0;">
                                    <i class="bi bi-sliders"></i>
                                </div>
                                <div>
                                    <h5 class="fw-bold mb-1" style="font-size: 0.98rem;">Smart Tracking</h5>
                                    <p class="text-muted mb-0" style="font-size: 0.85rem;">Real-time candidate portal showing submission status and interviews.</p>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="mt-4 pt-2">
                        <a href="contact.jsp" class="btn btn-primary fw-bold" style="border-radius: var(--radius-pill); padding: 10px 28px;">
                            Learn More About Us <i class="bi bi-arrow-right ms-1"></i>
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Dual Audience CTA Banner -->
    <section class="py-5 my-4">
        <div class="container">
            <div class="row g-4">
                <div class="col-lg-6">
                    <div class="audience-banner candidates">
                        <div class="audience-banner-glow"></div>
                        <div class="position-relative" style="z-index: 2;">
                            <span class="badge bg-white text-primary mb-3 px-3 py-2 fw-bold" style="border-radius: var(--radius-pill); font-size: 0.8rem;">FOR TALENT</span>
                            <h3>Ready to Elevate Your Career?</h3>
                            <p>Build a standout profile, upload your resume, and discover verified openings in Kathmandu, Pokhara, or anywhere worldwide.</p>
                        </div>
                        <div class="position-relative mt-4" style="z-index: 2;">
                            <a href="register.jsp" class="btn btn-light fw-bold px-4 py-2" style="border-radius: var(--radius-pill); color: #4338ca;">
                                Create Free Candidate Account <i class="bi bi-arrow-right ms-1"></i>
                            </a>
                        </div>
                    </div>
                </div>

                <div class="col-lg-6">
                    <div class="audience-banner employers">
                        <div class="audience-banner-glow"></div>
                        <div class="position-relative" style="z-index: 2;">
                            <span class="badge bg-white text-dark mb-3 px-3 py-2 fw-bold" style="border-radius: var(--radius-pill); font-size: 0.8rem;">FOR RECRUITERS &amp; COMPANIES</span>
                            <h3>Hire Top Nepali &amp; Remote Talent</h3>
                            <p>Publish your job vacancy in under 2 minutes. Gain access to thousands of qualified candidates and manage submissions seamlessly.</p>
                        </div>
                        <div class="position-relative mt-4" style="z-index: 2;">
                            <a href="admin/login.jsp" class="btn btn-primary fw-bold px-4 py-2" style="border-radius: var(--radius-pill); background: var(--gradient-primary); border: none;">
                                Access Employer Command Center <i class="bi bi-arrow-right ms-1"></i>
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Testimonials Section -->
    <section class="py-5 mb-5 bg-surface-alt" style="background-color: #f8fafc;">
        <div class="container">
            <div class="text-center mb-5">
                <span class="section-tag">Success Stories</span>
                <h2 class="section-title">Trusted by Professionals Across Nepal</h2>
                <p class="section-subtitle">Read firsthand experiences from candidates who accelerated their careers through ElevateWorkforce.</p>
            </div>

            <div class="row g-4">
                <div class="col-lg-4 col-md-6">
                    <div class="testimonial-card">
                        <div class="rating-stars">
                            <i class="bi bi-star-fill"></i>
                            <i class="bi bi-star-fill"></i>
                            <i class="bi bi-star-fill"></i>
                            <i class="bi bi-star-fill"></i>
                            <i class="bi bi-star-fill"></i>
                        </div>
                        <p class="testimonial-quote">
                            "Within two weeks of posting my profile, I had three interviews with Kathmandu tech startups. The transparent salary information made negotiation effortless!"
                        </p>
                        <div class="author-profile">
                            <div class="author-avatar">R</div>
                            <div>
                                <h5 class="author-name">Roshan Mehara</h5>
                                <p class="author-role">Full-Stack Engineer &bull; TechNest Nepal</p>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-lg-4 col-md-6">
                    <div class="testimonial-card">
                        <div class="rating-stars">
                            <i class="bi bi-star-fill"></i>
                            <i class="bi bi-star-fill"></i>
                            <i class="bi bi-star-fill"></i>
                            <i class="bi bi-star-fill"></i>
                            <i class="bi bi-star-fill"></i>
                        </div>
                        <p class="testimonial-quote">
                            "Finding verified remote design opportunities in Nepal used to be so hard. ElevateWorkforce connected me with a Singapore-based SaaS firm offering global compensation."
                        </p>
                        <div class="author-profile">
                            <div class="author-avatar" style="background: linear-gradient(135deg, #ec4899, #8b5cf6);">S</div>
                            <div>
                                <h5 class="author-name">Sabin Mandal</h5>
                                <p class="author-role">Senior Product Designer &bull; Remote</p>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-lg-4 col-md-6">
                    <div class="testimonial-card">
                        <div class="rating-stars">
                            <i class="bi bi-star-fill"></i>
                            <i class="bi bi-star-fill"></i>
                            <i class="bi bi-star-fill"></i>
                            <i class="bi bi-star-fill"></i>
                            <i class="bi bi-star-fill"></i>
                        </div>
                        <p class="testimonial-quote">
                            "As an employer, finding qualified mid-level developers used to take months. The admin portal is lightning fast and the candidate quality is exceptional."
                        </p>
                        <div class="author-profile">
                            <div class="author-avatar" style="background: linear-gradient(135deg, #10b981, #06b6d4);">O</div>
                            <div>
                                <h5 class="author-name">Om Prakash</h5>
                                <p class="author-role">VP of Engineering &bull; CloudKoshi Inc.</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Include Modern Footer -->
    <jsp:include page="footer.jsp" />

    <!-- Bootstrap 5 JS Bundle -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" crossorigin="anonymous"></script>
</body>
</html>
