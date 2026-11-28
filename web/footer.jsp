<%@page pageEncoding="UTF-8"%>
<%
    String footerCtx = request.getContextPath();
%>
<!-- Modern Professional Footer for ElevateWorkforce Solutions Nepal -->
<footer class="modern-footer">
    <div class="footer-ambient-glow"></div>
    <div class="container position-relative" style="z-index: 2;">
        
        <!-- Main Footer Navigation Grid -->
        <div class="row g-4 pb-2">
            
            <!-- Brand & Mission Column -->
            <div class="col-lg-4 col-md-12 mb-4 mb-lg-0 pe-lg-4">
                <a class="footer-brand-link mb-3 d-inline-flex align-items-center gap-3 text-decoration-none" href="<%= footerCtx %>/index.jsp">
                    <div class="footer-brand-logo-box">
                        <img src="<%= footerCtx %>/images/logo.png" alt="Elevate Workforce Logo" class="footer-brand-logo">
                    </div>
                    <div>
                        <div class="footer-brand-text">Elevate<span class="text-accent-gradient">Workforce</span></div>
                        <div class="footer-brand-subtext">SOLUTIONS &bull; NEPAL</div>
                    </div>
                </a>
                
                <p class="footer-brand-desc mt-3">
                    Nepal's premier career network connecting ambitious talent with verified tech firms, high-growth startups, and global remote opportunities.
                </p>

                <!-- Platform Trust Badges -->
                <div class="footer-trust-chips d-flex align-items-center gap-2 flex-wrap mb-4">
                    <span class="trust-chip"><i class="bi bi-patch-check-fill text-primary"></i> Verified Network</span>
                    <span class="trust-chip"><i class="bi bi-building-check text-info"></i> 500+ Employers</span>
                    <span class="trust-chip"><i class="bi bi-shield-lock-fill text-success"></i> Govt. Reg. #248911</span>
                </div>

                <!-- Sleek Social Badges with Branded Glow -->
                <div class="d-flex align-items-center gap-2 mt-3">
                    <a href="https://www.linkedin.com/in/dhirendra-gupta" target="_blank" rel="noopener noreferrer" class="footer-social-btn social-linkedin" title="LinkedIn • Dhirendra Gupta" aria-label="LinkedIn">
                        <i class="bi bi-linkedin"></i>
                    </a>
                    <a href="https://www.facebook.com/dhirendra.gupta.161214" target="_blank" rel="noopener noreferrer" class="footer-social-btn social-facebook" title="Facebook • Dhirendra Gupta" aria-label="Facebook">
                        <i class="bi bi-facebook"></i>
                    </a>
                    <a href="https://www.instagram.com/knoxs.gupta/" target="_blank" rel="noopener noreferrer" class="footer-social-btn social-instagram" title="Instagram • @knoxs.gupta" aria-label="Instagram">
                        <i class="bi bi-instagram"></i>
                    </a>
                    <a href="https://x.com/knoxs_gupta" target="_blank" rel="noopener noreferrer" class="footer-social-btn social-twitter" title="X (Twitter) • @knoxs_gupta" aria-label="X (Twitter)">
                        <i class="bi bi-twitter-x"></i>
                    </a>
                    <a href="https://wa.me/9779766368222" target="_blank" rel="noopener noreferrer" class="footer-social-btn social-whatsapp" title="WhatsApp • +977 9766368222" aria-label="WhatsApp Support">
                        <i class="bi bi-whatsapp"></i>
                    </a>
                </div>
            </div>

            <!-- Job Seekers Column -->
            <div class="col-lg-2 col-md-4 col-6">
                <div class="footer-col-header">
                    <span class="header-indicator"></span>
                    <h5 class="footer-col-title">For Candidates</h5>
                </div>
                <ul class="footer-links-list list-unstyled">
                    <li>
                        <a href="<%= footerCtx %>/findajob.jsp">
                            <i class="bi bi-arrow-right-short link-arrow"></i>
                            <span>Browse Jobs</span>
                        </a>
                    </li>
                    <li>
                        <a href="<%= footerCtx %>/findajob.jsp?type=Remote">
                            <i class="bi bi-arrow-right-short link-arrow"></i>
                            <span>Remote Roles</span>
                            <span class="footer-pill-tag tag-remote">Remote</span>
                        </a>
                    </li>
                    <li>
                        <a href="<%= footerCtx %>/findajob.jsp?category=IT">
                            <i class="bi bi-arrow-right-short link-arrow"></i>
                            <span>Tech & IT Jobs</span>
                            <span class="footer-pill-tag tag-hot">Hot</span>
                        </a>
                    </li>
                    <li>
                        <a href="<%= footerCtx %>/register.jsp">
                            <i class="bi bi-arrow-right-short link-arrow"></i>
                            <span>Create Profile</span>
                        </a>
                    </li>
                    <li>
                        <a href="<%= footerCtx %>/login.jsp">
                            <i class="bi bi-arrow-right-short link-arrow"></i>
                            <span>Candidate Sign In</span>
                        </a>
                    </li>
                    <li>
                        <a href="<%= footerCtx %>/contact.jsp">
                            <i class="bi bi-arrow-right-short link-arrow"></i>
                            <span>Salary Guide & FAQ</span>
                        </a>
                    </li>
                </ul>
            </div>

            <!-- Employers Column -->
            <div class="col-lg-3 col-md-4 col-6">
                <div class="footer-col-header">
                    <span class="header-indicator"></span>
                    <h5 class="footer-col-title">For Employers</h5>
                </div>
                <ul class="footer-links-list list-unstyled">
                    <li>
                        <a href="<%= footerCtx %>/admin/login.jsp">
                            <i class="bi bi-arrow-right-short link-arrow"></i>
                            <span>Employer Login</span>
                        </a>
                    </li>
                    <li>
                        <a href="<%= footerCtx %>/admin/addnewjob.jsp">
                            <i class="bi bi-arrow-right-short link-arrow"></i>
                            <span>Post a Vacancy</span>
                            <span class="footer-pill-tag tag-hire">Hiring</span>
                        </a>
                    </li>
                    <li>
                        <a href="<%= footerCtx %>/admin/dashboard.jsp">
                            <i class="bi bi-arrow-right-short link-arrow"></i>
                            <span>Admin Suite</span>
                        </a>
                    </li>
                    <li>
                        <a href="<%= footerCtx %>/contact.jsp">
                            <i class="bi bi-arrow-right-short link-arrow"></i>
                            <span>Recruitment Solutions</span>
                        </a>
                    </li>
                    <li>
                        <a href="<%= footerCtx %>/findajob.jsp">
                            <i class="bi bi-arrow-right-short link-arrow"></i>
                            <span>Talent Marketplace</span>
                        </a>
                    </li>
                    <li>
                        <a href="<%= footerCtx %>/contact.jsp">
                            <i class="bi bi-arrow-right-short link-arrow"></i>
                            <span>Enterprise Hiring</span>
                        </a>
                    </li>
                </ul>
            </div>

            <!-- Contact & Offices Column -->
            <div class="col-lg-3 col-md-4">
                <div class="footer-col-header">
                    <span class="header-indicator"></span>
                    <h5 class="footer-col-title">Contact & Hubs</h5>
                </div>
                
                <!-- Office Card -->
                <div class="footer-contact-card mb-3">
                    <div class="contact-icon-bubble">
                        <i class="bi bi-geo-alt-fill"></i>
                    </div>
                    <div>
                        <div class="contact-card-label">Kathmandu Headquarters</div>
                        <div class="contact-card-value">New Baneshwor, Kathmandu, Nepal</div>
                    </div>
                </div>

                <!-- Email Card -->
                <div class="footer-contact-card mb-3">
                    <div class="contact-icon-bubble bubble-cyan">
                        <i class="bi bi-envelope-at-fill"></i>
                    </div>
                    <div>
                        <div class="contact-card-label">Direct Inquiry</div>
                        <a href="mailto:info@elevateworkforce.com" class="contact-card-value contact-card-link">
                            info@elevateworkforce.com
                        </a>
                        <div class="contact-card-meta">Responds in &lt; 2 business hrs</div>
                    </div>
                </div>

                <!-- Phone Card -->
                <div class="footer-contact-card mb-3">
                    <div class="contact-icon-bubble bubble-emerald">
                        <i class="bi bi-telephone-fill"></i>
                    </div>
                    <div>
                        <div class="contact-card-label">Direct Call Support</div>
                        <a href="tel:+9779766368222" class="contact-card-value contact-card-link">
                            +977 9766368222
                        </a>
                        <div class="contact-card-meta">Sun &ndash; Fri &bull; 9AM &ndash; 6PM NPT</div>
                    </div>
                </div>

                <!-- Platform Live Status -->
                <div class="footer-status-badge">
                    <span class="status-pulse-dot"></span>
                    <span>Platform: <strong style="color: #34d399;">All Systems Operational</strong></span>
                </div>
            </div>

        </div>

        <!-- Modern Footer Bottom Bar -->
        <div class="footer-bottom-bar">
            <div class="footer-copy-text">
                &copy; 2026 <strong class="text-white">Elevate Workforce Solutions Pvt. Ltd.</strong> All rights reserved.
                <span class="d-none d-md-inline text-muted ms-2">&bull; Empowering Nepal's Global Workforce</span>
            </div>

            <!-- Legal & Trust Links -->
            <div class="footer-bottom-links d-flex align-items-center gap-3 flex-wrap">
                <a href="<%= footerCtx %>/contact.jsp">Privacy Policy</a>
                <span class="text-muted-bullet">&bull;</span>
                <a href="<%= footerCtx %>/contact.jsp">Terms of Service</a>
                <span class="text-muted-bullet">&bull;</span>
                <a href="<%= footerCtx %>/contact.jsp">Security & Trust</a>
                <span class="text-muted-bullet">&bull;</span>
                <a href="<%= footerCtx %>/contact.jsp">Support</a>
            </div>

            <!-- Badges & Back to Top -->
            <div class="d-flex align-items-center gap-3">
                <span class="footer-ssl-badge">
                    <i class="bi bi-shield-lock-fill text-success"></i>
                    <span>256-Bit SSL Encrypted</span>
                </span>
                <button type="button" class="footer-top-btn" onclick="window.scrollTo({top: 0, behavior: 'smooth'});" title="Back to top" aria-label="Back to top">
                    <i class="bi bi-arrow-up-short fs-5"></i>
                    <span>Top</span>
                </button>
            </div>
        </div>

    </div>
</footer>

<!-- Self-Contained High-Performance Scoped Styles for Footer (Guaranteed Display Regardless of Browser CSS Caching) -->
<style>
.modern-footer {
    position: relative;
    background: radial-gradient(130% 120% at 50% 0%, #151d30 0%, #0a0f1d 45%, #050811 100%) !important;
    color: #94a3b8 !important;
    padding: 46px 0 24px !important;
    font-size: 0.92rem;
    overflow: hidden;
    border-top: 1px solid rgba(255, 255, 255, 0.08) !important;
    box-shadow: inset 0 1px 0 0 rgba(99, 102, 241, 0.2) !important;
}

.footer-ambient-glow {
    position: absolute;
    top: 0;
    left: 15%;
    width: 70%;
    height: 140px;
    background: radial-gradient(ellipse at 50% 0%, rgba(99, 102, 241, 0.10) 0%, rgba(6, 182, 212, 0.04) 50%, transparent 80%);
    pointer-events: none;
    z-index: 1;
}

/* Brand Section */
.footer-brand-logo-box {
    width: 44px;
    height: 44px;
    background: rgba(255, 255, 255, 0.08);
    border: 1px solid rgba(255, 255, 255, 0.15);
    border-radius: 12px;
    display: flex;
    align-items: center;
    justify-content: center;
    overflow: hidden;
    padding: 4px;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
}

.footer-brand-logo {
    width: 100%;
    height: 100%;
    object-fit: contain;
    filter: brightness(0) invert(1);
}

.footer-brand-text {
    font-size: 1.35rem;
    font-weight: 800;
    color: #ffffff !important;
    letter-spacing: -0.03em;
    line-height: 1.1;
}

.footer-brand-text .text-accent-gradient {
    background: linear-gradient(135deg, #a78bfa 0%, #38bdf8 100%);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
}

.footer-brand-subtext {
    font-size: 0.7rem;
    font-weight: 700;
    color: #94a3b8;
    letter-spacing: 0.14em;
    text-transform: uppercase;
    margin-top: 2px;
}

.footer-brand-desc {
    color: #94a3b8 !important;
    font-size: 0.92rem;
    line-height: 1.65;
    max-width: 360px;
}

.footer-trust-chips {
    margin-top: 14px;
}

.trust-chip {
    font-size: 0.75rem;
    font-weight: 600;
    color: #cbd5e1;
    background: rgba(255, 255, 255, 0.05);
    border: 1px solid rgba(255, 255, 255, 0.08);
    padding: 4px 10px;
    border-radius: 6px;
    display: inline-flex;
    align-items: center;
    gap: 5px;
}

/* Social Icon Buttons */
.footer-social-btn {
    width: 38px;
    height: 38px;
    border-radius: 12px;
    background: rgba(255, 255, 255, 0.05);
    border: 1px solid rgba(255, 255, 255, 0.08);
    color: #94a3b8 !important;
    display: inline-flex;
    align-items: center;
    justify-content: center;
    text-decoration: none;
    font-size: 1.05rem;
    transition: all 0.25s cubic-bezier(0.4, 0, 0.2, 1);
}

.footer-social-btn:hover {
    transform: translateY(-3px);
    color: #ffffff !important;
}

.social-linkedin:hover {
    background: #0a66c2 !important;
    border-color: #0a66c2 !important;
    box-shadow: 0 6px 18px rgba(10, 102, 194, 0.45);
}

.social-facebook:hover {
    background: #1877f2 !important;
    border-color: #1877f2 !important;
    box-shadow: 0 6px 18px rgba(24, 119, 242, 0.45);
}

.social-instagram:hover {
    background: linear-gradient(45deg, #f09433, #dc2743, #bc1888) !important;
    border-color: transparent !important;
    box-shadow: 0 6px 18px rgba(220, 39, 67, 0.45);
}

.social-twitter:hover {
    background: #000000 !important;
    border-color: rgba(255, 255, 255, 0.4) !important;
    box-shadow: 0 6px 18px rgba(255, 255, 255, 0.2);
}

.social-whatsapp:hover {
    background: #25d366 !important;
    border-color: #25d366 !important;
    box-shadow: 0 6px 18px rgba(37, 211, 102, 0.45);
}

/* Column Headers - Crisp, Bright, High Contrast */
.footer-col-header {
    display: flex;
    align-items: center;
    gap: 8px;
    margin-bottom: 20px;
}

.header-indicator {
    width: 4px;
    height: 18px;
    border-radius: 4px;
    background: linear-gradient(180deg, #6366f1 0%, #06b6d4 100%);
    display: inline-block;
}

.footer-col-title {
    color: #ffffff !important;
    font-size: 1.05rem !important;
    font-weight: 700 !important;
    letter-spacing: -0.01em;
    margin: 0 !important;
}

/* Links List */
.footer-links-list {
    margin: 0;
    padding: 0;
}

.footer-links-list li {
    margin-bottom: 11px;
}

.footer-links-list a {
    color: #94a3b8 !important;
    text-decoration: none !important;
    font-size: 0.92rem;
    display: inline-flex;
    align-items: center;
    gap: 4px;
    transition: all 0.2s cubic-bezier(0.4, 0, 0.2, 1);
    position: relative;
}

.footer-links-list a .link-arrow {
    font-size: 1.25rem;
    color: #64748b;
    transition: transform 0.2s ease, color 0.2s ease;
    margin-left: -4px;
}

.footer-links-list a:hover {
    color: #ffffff !important;
    transform: translateX(4px);
}

.footer-links-list a:hover .link-arrow {
    color: #818cf8;
    transform: translateX(2px);
}

/* Pill Tags next to Links */
.footer-pill-tag {
    font-size: 0.65rem;
    font-weight: 700;
    text-transform: uppercase;
    letter-spacing: 0.06em;
    padding: 2px 7px;
    border-radius: 9999px;
    margin-left: 6px;
    line-height: 1;
}

.tag-remote {
    background: rgba(14, 165, 233, 0.15);
    color: #38bdf8;
    border: 1px solid rgba(14, 165, 233, 0.3);
}

.tag-hot {
    background: rgba(244, 63, 94, 0.15);
    color: #fb7185;
    border: 1px solid rgba(244, 63, 94, 0.3);
}

.tag-hire {
    background: rgba(168, 85, 247, 0.15);
    color: #c084fc;
    border: 1px solid rgba(168, 85, 247, 0.3);
}

/* Contact Cards in Right Column */
.footer-contact-card {
    display: flex;
    align-items: flex-start;
    gap: 12px;
    padding: 9px 12px;
    border-radius: 12px;
    background: rgba(255, 255, 255, 0.03);
    border: 1px solid rgba(255, 255, 255, 0.05);
    transition: all 0.2s ease;
}

.footer-contact-card:hover {
    background: rgba(255, 255, 255, 0.06);
    border-color: rgba(255, 255, 255, 0.1);
    transform: translateY(-2px);
}

.contact-icon-bubble {
    width: 34px;
    height: 34px;
    min-width: 34px;
    border-radius: 10px;
    background: rgba(99, 102, 241, 0.15);
    border: 1px solid rgba(99, 102, 241, 0.3);
    color: #818cf8;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 0.95rem;
}

.contact-icon-bubble.bubble-cyan {
    background: rgba(6, 182, 212, 0.15);
    border-color: rgba(6, 182, 212, 0.3);
    color: #22d3ee;
}

.contact-icon-bubble.bubble-emerald {
    background: rgba(16, 185, 129, 0.15);
    border-color: rgba(16, 185, 129, 0.3);
    color: #34d399;
}

.contact-card-label {
    font-size: 0.72rem;
    font-weight: 700;
    color: #94a3b8;
    text-transform: uppercase;
    letter-spacing: 0.05em;
    margin-bottom: 2px;
}

.contact-card-value {
    font-size: 0.88rem;
    font-weight: 600;
    color: #f1f5f9;
    line-height: 1.35;
}

.contact-card-link {
    text-decoration: none;
    transition: color 0.2s ease;
    display: inline-block;
}

.contact-card-link:hover {
    color: #38bdf8 !important;
}

.contact-card-meta {
    font-size: 0.72rem;
    color: #64748b;
    margin-top: 2px;
}

/* Status Pill */
.footer-status-badge {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    font-size: 0.8rem;
    font-weight: 600;
    color: #cbd5e1;
    background: rgba(16, 185, 129, 0.08);
    border: 1px solid rgba(16, 185, 129, 0.25);
    padding: 6px 14px;
    border-radius: 9999px;
    margin-top: 4px;
}

.status-pulse-dot {
    width: 8px;
    height: 8px;
    border-radius: 50%;
    background: #10b981;
    box-shadow: 0 0 0 0 rgba(16, 185, 129, 0.7);
    animation: pulseStatus 2s infinite;
}

@keyframes pulseStatus {
    0% {
        box-shadow: 0 0 0 0 rgba(16, 185, 129, 0.7);
    }
    70% {
        box-shadow: 0 0 0 6px rgba(16, 185, 129, 0);
    }
    100% {
        box-shadow: 0 0 0 0 rgba(16, 185, 129, 0);
    }
}

/* Bottom Bar */
.footer-bottom-bar {
    border-top: 1px solid rgba(255, 255, 255, 0.08) !important;
    padding-top: 20px;
    margin-top: 32px;
    display: flex;
    align-items: center;
    justify-content: space-between;
    flex-wrap: wrap;
    gap: 16px;
    font-size: 0.85rem;
}

.footer-copy-text {
    color: #94a3b8;
}

.footer-bottom-links a {
    color: #94a3b8 !important;
    text-decoration: none;
    transition: color 0.2s ease;
}

.footer-bottom-links a:hover {
    color: #ffffff !important;
}

.text-muted-bullet {
    color: #475569;
    font-size: 0.8rem;
}

.footer-ssl-badge {
    display: inline-flex;
    align-items: center;
    gap: 6px;
    font-size: 0.76rem;
    font-weight: 600;
    color: #94a3b8;
    background: rgba(255, 255, 255, 0.04);
    border: 1px solid rgba(255, 255, 255, 0.08);
    padding: 5px 12px;
    border-radius: 9999px;
}

.footer-top-btn {
    background: rgba(255, 255, 255, 0.06);
    border: 1px solid rgba(255, 255, 255, 0.12);
    color: #cbd5e1;
    border-radius: 9999px;
    padding: 4px 14px;
    font-size: 0.82rem;
    font-weight: 600;
    display: inline-flex;
    align-items: center;
    gap: 2px;
    cursor: pointer;
    transition: all 0.2s ease;
}

.footer-top-btn:hover {
    background: var(--color-primary, #6366f1);
    color: #ffffff;
    border-color: transparent;
    transform: translateY(-2px);
    box-shadow: 0 4px 12px rgba(99, 102, 241, 0.3);
}

/* Responsive adjustments */
@media (max-width: 991.98px) {
    .modern-footer {
        padding: 40px 0 20px !important;
    }
    .footer-bottom-bar {
        flex-direction: column;
        align-items: flex-start;
        gap: 14px;
    }
}
</style>
