<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Feedvine | Bridging Surplus and Scarcity</title>

    <!-- Tailwind CDN (utility fallback) -->
    <script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Inter:wght@400;500;600&display=swap" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&display=swap" rel="stylesheet"/>

    <!-- Shared Stylesheet -->
     <link rel="stylesheet"href="${pageContext.request.contextPath}/css/Style.css">
</head>
<body>

<!-- ======================================================
     SHARED HEADER
     ====================================================== -->
<header class="site-header">
    <div class="nav-inner">
        <!-- Logo -->
        <a href="${pageContext.request.contextPath}/home.jsp" class="logo">Feedvine</a>

        <!-- Desktop Nav -->
        <nav>
            <a href="${pageContext.request.contextPath}/Home"   class="active">Home</a>
            <a href="${pageContext.request.contextPath}/About"          >About</a>
            <a href="${pageContext.request.contextPath}/Impact"         >Impact</a>
            <a href="#browse"                                               >Browse</a>
        </nav>

        <!-- CTA Buttons -->
       <div class="header-actions">
    <a href="${pageContext.request.contextPath}/login">
        <button class="btn-ghost">Sign In</button>
    </a>
    <a href="${pageContext.request.contextPath}/register">
        <button class="btn-primary">Register</button>
    </a>
</div>
    </div>
</header>


<!-- ======================================================
     MAIN CONTENT
     ====================================================== -->
<main>

    <!-- ------------------------------------------------
         HERO SECTION
         ------------------------------------------------ -->
    <section class="hero">
        <!-- Background image + gradient overlay -->
        <div class="hero__bg">
            <img
                src="https://lh3.googleusercontent.com/aida-public/AB6AXuBUyY8-W_uaOQmwzosyKjRyMWDdOkKJCwr5ej6BYD0Rh-dC5Gydu--fMFNTk0gq-ryAWygRsKBOjMO_lWuV4IOFCM0j9qUhPWboz6JGN3KRlJJfQWJxs0OzW_g_RGjP4EUa3XlU-doA9EC_4IOBayZjIgoN8oDB7BBp9arW6g9SN01U1nYuDaZaGKnd6_3x-0Y1wgJ8FJCEMgfjoCdOqqexBeg6Cq_Ibu_tZP15DTomCOXBaXsEHEdxzIaVK1O0-6oVa0dfF5comTii"
                alt="Fresh organic produce in a wooden crate at a community garden"
            />
            <div class="hero__bg-overlay"></div>
        </div>

        <!-- Text content -->
        <div class="container hero__content">
            <div class="hero__text" style="display:flex;flex-direction:column;justify-content:center;">
                <!-- Badge -->
                <div class="hero__badge">
                    <span class="material-symbols-outlined" style="font-size:18px;">volunteer_activism</span>
                    Join the Movement in Nepal
                </div>

                <!-- Headline -->
                <h1 class="hero__title">
                    Bridging the Gap Between
                    <span class="highlight">Surplus</span> and Scarcity
                </h1>

                <!-- Description -->
                <p class="hero__description">
                    Feedvine is a high-efficiency community engine dedicated to reducing food waste and ensuring
                    no one goes hungry. We connect donors directly with those in need.
                </p>

                <!-- CTA Buttons -->
                <div class="hero__actions">
                    <button class="btn-primary btn-primary-lg">
                        Start Donating
                        <span class="material-symbols-outlined">trending_flat</span>
                    </button>
                    <button class="btn-outline-secondary">
                        Find Food
                    </button>
                </div>
            </div>
        </div>
    </section>


    <!-- ------------------------------------------------
         MISSION SECTION
         ------------------------------------------------ -->
    <section class="section-py" style="background:#ffffff;">
        <div class="container">

            <!-- Section header -->
            <div style="text-align:center;max-width:48rem;margin:0 auto 4rem;">
                <h2 class="text-headline-lg text-on-background" style="margin-bottom:1rem;">The Feedvine Mission</h2>
                <p class="text-body-md text-on-surface-variant">
                    Our three-step logistics framework ensures that surplus food from commercial and residential
                    sources reaches local shelters within hours, not days.
                </p>
            </div>

            <!-- Three cards -->
            <div class="mission-cards">

                <!-- Card 1: Donate -->
                <div class="mission-card soft-lift">
                    <div class="mission-card__icon mission-card__icon--green">
                        <span class="material-symbols-outlined" style="font-size:1.875rem;">restaurant</span>
                    </div>
                    <h3 class="text-headline-md text-on-surface" style="margin-bottom:0.75rem;">Donate</h3>
                    <p class="text-body-md text-on-surface-variant">
                        Log your surplus food items via our mobile-ready portal.
                        Restaurants, hotels, or households can list perishables instantly.
                    </p>
                </div>

                <!-- Card 2: Connect -->
                <div class="mission-card soft-lift">
                    <div class="mission-card__icon mission-card__icon--orange">
                        <span class="material-symbols-outlined" style="font-size:1.875rem;">share_location</span>
                    </div>
                    <h3 class="text-headline-md text-on-surface" style="margin-bottom:0.75rem;">Connect</h3>
                    <p class="text-body-md text-on-surface-variant">
                        Our smart logistics engine matches your donation with nearby shelters and
                        community kitchens based on urgency and type.
                    </p>
                </div>

                <!-- Card 3: Deliver -->
                <div class="mission-card soft-lift">
                    <div class="mission-card__icon mission-card__icon--blue">
                        <span class="material-symbols-outlined" style="font-size:1.875rem;">local_shipping</span>
                    </div>
                    <h3 class="text-headline-md text-on-surface" style="margin-bottom:0.75rem;">Deliver</h3>
                    <p class="text-body-md text-on-surface-variant">
                        Volunteers or our logistics partners pick up and deliver the food, completing the
                        vine of nourishment within the community.
                    </p>
                </div>

            </div>
        </div>
    </section>


    <!-- ------------------------------------------------
         IMPACT COUNTER SECTION
         ------------------------------------------------ -->
    <section class="impact-counter">
        <div class="container">
            <div class="impact-counter__grid">

                <!-- Label -->
                <div class="impact-counter__label">
                    <span class="eyebrow">Real-time Impact</span>
                    <h2>The Feedvine Pulse</h2>
                </div>

                <!-- Stat 1 -->
                <div class="stat-card">
                    <div class="stat-card__number">124,500+</div>
                    <p class="stat-card__label">Meals Shared</p>
                </div>

                <!-- Stat 2 -->
                <div class="stat-card">
                    <div class="stat-card__number">850</div>
                    <p class="stat-card__label">Partner Shelters</p>
                </div>

                <!-- Stat 3 -->
                <div class="stat-card">
                    <div class="stat-card__number">12k</div>
                    <p class="stat-card__label">Tons Saved</p>
                </div>

            </div>
        </div>
    </section>


    <!-- ------------------------------------------------
         JOIN THE MOVEMENT – BENTO GRID
         ------------------------------------------------ -->
    <section class="section-py bg-surface-bright" style="overflow:hidden;">
        <div class="container">

            <!-- Header row -->
            <div class="bento-header">
                <div>
                    <h2 class="text-headline-lg text-on-background" style="margin-bottom:1rem;">Join the Movement</h2>
                    <p class="text-body-lg text-on-surface-variant">Every contributor is a vital node in our growing vine of sustainability.</p>
                </div>
                <button class="btn-outline">View All Partners</button>
            </div>

            <!-- Bento grid -->
            <div class="bento-grid">

                <!-- Household Donor Card -->
                <div class="bento-card-household soft-lift">
                    <div style="position:relative;z-index:10;">
                        <span class="bento-badge bento-badge--orange">Households</span>
                        <h3 class="text-headline-md" style="margin-bottom:0.5rem;">Home Kitchen Heroes</h3>
                        <p class="text-body-md text-on-surface-variant">Share family-sized portions of untouched food with neighbors in need.</p>
                    </div>

                    <img
                        class="bento-bg-image"
                        src="https://lh3.googleusercontent.com/aida-public/AB6AXuBWmSThIdnjO7CmMXMAM9SMXIvRmwIt8O9HNyqImCSn9RvFINk5SzQpXf3x7KnVsoSMxkcXwdzi6zTY5Kvc8v-8HShgTpKdjTbNYle7QdLDwbjXxf-X61KnopXBJqpQpGXjcdpC4eKuqoJ--ltuxDJXoyxLQUlCF-9vrmW0_MT64DFCdznlJDaoZI--cIyamc_ylrv1whi2xnPMg2XWUzqRHar25Y2r2uNrLj7OG6H_lRDpqSJGuc7x52isOOjEJt8FGjbc2wnN5Dwb"
                        alt="Family kitchen donation scene"
                    />

                    <button class="btn-ghost" style="display:flex;align-items:center;gap:0.5rem;color:var(--primary);font-weight:700;padding:0;position:relative;z-index:10;margin-top:auto;">
                        Register Household
                        <span class="material-symbols-outlined">chevron_right</span>
                    </button>
                </div>

                <!-- Restaurant / Commercial Card -->
                <div class="bento-card-restaurant soft-lift">
                    <div style="flex:1;display:flex;flex-direction:column;gap:1rem;">
                        <span class="bento-badge bento-badge--green">Establishments</span>
                        <h3 class="text-headline-lg">Commercial Partners</h3>
                        <p class="text-body-lg text-on-surface-variant">
                            Join 200+ Kathmandu restaurants reducing their environmental footprint while feeding the city.
                        </p>
                        <ul class="checklist">
                            <li>
                                <span class="material-symbols-outlined" style="color:var(--primary);">check_circle</span>
                                Automated Logistics
                            </li>
                            <li>
                                <span class="material-symbols-outlined" style="color:var(--primary);">check_circle</span>
                                CSR Impact Reports
                            </li>
                            <li>
                                <span class="material-symbols-outlined" style="color:var(--primary);">check_circle</span>
                                Tax Benefits Documentation
                            </li>
                        </ul>
                        <button class="btn-primary" style="align-self:flex-start;padding:0.75rem 2rem;font-size:1.125rem;border-radius:0.75rem;margin-top:0.5rem;">
                            Partner With Us
                        </button>
                    </div>
                    <div style="flex:1;height:100%;">
                        <img
                            style="width:100%;height:100%;object-fit:cover;border-radius:1rem;"
                            src="https://lh3.googleusercontent.com/aida-public/AB6AXuDMJmkJdHjvsl9XfXNigWRdYd1Bizc1qoYbbrj2Vco8wEKwxl9jTaxgCKyTiUtpgHoC4JE17eHabJn9rPCtgQFkIzs980EhgpoexO6w57AdpN3jAjvwZ71_-ce3AP5XDQ0r50_Yt4vLAnEunl3X2Lmw4QTu8E6UC_UDvj8tpzY57yxw86lAZ_d9ctNpEtpKh5pbeM7z1ASJuAvecoCYVz8mCP27di-HRc0w5A-hVzHqUDL1QidlzyYQGM7nXhiaYZSPb72MzIeZ4yZK"
                            alt="Chef packing surplus meals in restaurant kitchen"
                        />
                    </div>
                </div>

                <!-- Shelters & NGOs Card -->
                <div class="bento-card-shelter">
                    <div style="display:flex;flex-direction:column;gap:1rem;">
                        <h3 class="text-headline-lg" style="color:#ffffff;">For Shelters &amp; NGOs</h3>
                        <p style="color:#cbd5e1;font-size:18px;line-height:1.55;">
                            Access a steady stream of fresh, nutritious food for your community at zero cost.
                            Join our network of certified receivers.
                        </p>
                        <button
                            style="align-self:flex-start;background-color:var(--primary-fixed);color:var(--on-primary-fixed-variant);padding:0.75rem 2rem;border-radius:0.75rem;font-family:var(--font-display);font-weight:700;font-size:1.125rem;border:none;cursor:pointer;transition:filter 0.2s;"
                            onmouseover="this.style.filter='brightness(1.1)'" onmouseout="this.style.filter='brightness(1)'"
                        >
                            Apply to Receive
                        </button>
                    </div>
                    <div style="margin-left:auto;opacity:0.4;">
                        <span class="material-symbols-outlined" style="font-size:7.5rem;color:var(--primary-fixed);">home_health</span>
                    </div>
                </div>

                <!-- Logistics Network Card -->
                <div class="bento-card-logistics">
                    <div style="display:flex;align-items:center;gap:1rem;">
                        <div style="width:3rem;height:3rem;background:#ffffff;border-radius:50%;display:flex;align-items:center;justify-content:center;flex-shrink:0;">
                            <span class="material-symbols-outlined" style="color:var(--tertiary);">local_shipping</span>
                        </div>
                        <h3 class="text-headline-md" style="color:var(--on-tertiary-fixed);">Logistics Network</h3>
                    </div>
                    <p class="text-body-md" style="color:var(--on-tertiary-fixed-variant);">
                        Our fleet of 'Vine Runners' ensures rapid transit across Kathmandu, Patan, and Bhaktapur.
                    </p>
                    <hr style="border-color:rgba(120,116,109,0.20);"/>
                    <div style="display:flex;justify-content:space-between;align-items:center;font-size:0.875rem;font-weight:700;color:var(--on-tertiary-fixed);">
                        <span>Active Runners: 42</span>
                        <a href="#" style="text-decoration:underline;color:var(--on-tertiary-fixed);">Join Fleet</a>
                    </div>
                </div>

            </div><!-- / bento-grid -->
        </div>
    </section>

</main>


<!-- ======================================================
     SHARED FOOTER
     ====================================================== -->
<footer class="site-footer">
    <div class="footer-grid">

        <!-- Brand Column -->
        <div class="footer-brand" style="grid-column:span 1;">
            <span class="logo">Feedvine</span>
            <p>Nurturing growth across the Kathmandu Valley by eliminating food waste and connecting community resources.</p>
            <div class="social-links">
                <a href="#" aria-label="Website">
                    <span class="material-symbols-outlined">public</span>
                </a>
                <a href="#" aria-label="Chat">
                    <span class="material-symbols-outlined">chat</span>
                </a>
            </div>
        </div>

        <!-- The Vine -->
        <div class="footer-col">
            <h4>The Vine</h4>
            <nav>
                <a href="#">Mission</a>
                <a href="#">Impact Stories</a>
                <a href="#">Browse Map</a>
                <a href="#">FAQ</a>
            </nav>
        </div>

        <!-- Resources -->
        <div class="footer-col">
            <h4>Resources</h4>
            <nav>
                <a href="#">Donation Guide</a>
                <a href="#">Food Safety Protocol</a>
                <a href="#">Privacy Policy</a>
                <a href="#">Terms of Service</a>
            </nav>
        </div>

        <!-- Headquarters -->
        <div class="footer-col">
            <h4>Headquarters</h4>
            <div style="color:#94a3b8;font-size:0.875rem;display:flex;flex-direction:column;gap:0.5rem;">
                <p>Jhamsikhel, Lalitpur 44600</p>
                <p>Kathmandu, Nepal</p>
                <p style="color:#22c55e;font-weight:500;margin-top:0.5rem;">contact@feedvine.np</p>
                <p style="color:#e2e8f0;font-weight:700;">+977 1 4XXXXXX</p>
            </div>
        </div>

    </div>

    <div class="footer-bottom">
        <p>&copy; 2024 Feedvine Platform. All Rights Reserved. Contact: Kathmandu, Nepal.</p>
        <div class="made-in-nepal">
            <img
                src="https://lh3.googleusercontent.com/aida-public/AB6AXuAVCuPKOeSGnrG98QEqzE39dubp3oztB0DE13w185kticN8Fv9FOWrAzNSPFU0wWvD0EdfBx50PzILblv-XRI6uYi2XziaXhnXSoQ79myzUGIuARM4sY5qNAPg_ST2TdurQULXPaQ_8P4NXQwxk9ZZr8CtyA2QGVy30EBR4go0TZ6pIapOD2DF-vbwwGhgz6G6c_zfSuifDUbItj2QhTLQwZV5aSW12r29d8ThHi97W3AILANceHVSYmP3iiDdYx7Fy3-Cj-widry__"
                alt="Nepal Flag"
                style="width:1.5rem;height:1.5rem;"
            />
            <span>Made with &#10084;&#65039; for Nepal</span>
        </div>
    </div>
</footer>

</body>
</html>
