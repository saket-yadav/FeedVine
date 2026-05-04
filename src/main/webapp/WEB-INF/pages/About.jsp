<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>About Us | Feedvine</title>

    <!-- Tailwind CDN (utility fallback) -->
    <script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Inter:wght@400;500;600&display=swap" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&display=swap" rel="stylesheet"/>

    <!-- Shared Stylesheet -->
     <link rel="stylesheet"href="${pageContext.request.contextPath}/css/Style.css">

    <style>
        /* Selection highlight for about page */
        ::selection {
            background-color: var(--primary-fixed-dim);
            color: var(--on-primary-fixed);
        }
    </style>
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
            <a href="${pageContext.request.contextPath}/Home"          >Home</a>
            <a href="${pageContext.request.contextPath}/About"  class="active">About</a>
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
         ABOUT HERO
         ------------------------------------------------ -->
    <section class="about-hero">
        <div class="container">
            <div class="about-hero__grid">

                <!-- Left: Text -->
                <div>
                    <span class="about-hero__badge">Nurturing Growth in Nepal</span>

                    <h1 class="text-display-xl text-on-background" style="margin-bottom:2rem;">
                        Bridging the Gap Between
                        <span class="text-gradient">Abundance</span>
                        and
                        <span style="color:var(--secondary);">Scarcity</span>.
                    </h1>

                    <p class="text-body-lg text-on-surface-variant" style="margin-bottom:2.5rem;line-height:1.7;">
                        Feedvine is more than a logistics platform. We are a community engine built to solve the
                        most illogical crisis of our time: people going hungry while perfectly good food goes to waste.
                    </p>

                    <div class="about-hero__stats">
                        <div class="stat-border stat-border--green">
                            <span class="number">40%</span>
                            <span class="label">Food Produced is Wasted</span>
                        </div>
                        <div class="stat-border stat-border--orange">
                            <span class="number">4.6M</span>
                            <span class="label">Nepalis are Food Insecure</span>
                        </div>
                    </div>
                </div>

                <!-- Right: Image with floating card -->
                <div class="about-hero__image-wrapper">
                    <div class="blur-circle"></div>

                    <img
                        class="main-img"
                        src="https://lh3.googleusercontent.com/aida-public/AB6AXuB8nHAeimEA0PdITGLxM-7xjkgwPKX39LG6pR3jgcAVDcgmOHhbkPkhxjUajTDEzcN1bVshJBKjLWElQZcyL0j_Qtee-o_sDXTdhU4mt1Qmn0fg7IXzdhROjeZv_nDgG27h_BiQbktOFbOP9xmiVy3MeM4Zl0ZNhx9RjCI18G-j3f0R56KDcAjijQUrOy9dfRfkem_-QOO6cwXJkBal10x7gnHRMA9IVtoNqZZ19ZD73Qr-qZUloFGHQu7uhXFLPlUqjBO_KbLGRUdb"
                        alt="Community garden volunteers in Nepal at golden hour"
                    />

                    <div class="about-hero__floating-card">
                        <div class="icon-box">
                            <span class="material-symbols-outlined" style="color:var(--primary);">volunteer_activism</span>
                        </div>
                        <p>Driven by community trust and logistics precision.</p>
                    </div>
                </div>

            </div>
        </div>
    </section>


    <!-- ------------------------------------------------
         THE GREAT PARADOX
         ------------------------------------------------ -->
    <section class="paradox-section">
        <div class="container">

            <!-- Section header -->
            <div style="text-align:center;max-width:48rem;margin:0 auto 5rem;">
                <h2 class="text-headline-lg text-on-background" style="margin-bottom:1.5rem;">The Great Paradox</h2>
                <p class="text-body-lg text-on-surface-variant">
                    Our current food system is broken. In Nepal, tons of fresh produce rot in transport or warehouses,
                    while millions of our neighbors wonder where their next meal will come from.
                    This isn't a supply problem — it's a connection problem.
                </p>
            </div>

            <div class="paradox-cards">

                <!-- The Waste -->
                <div class="paradox-card">
                    <div class="paradox-card__icon paradox-card__icon--red">
                        <span class="material-symbols-outlined">delete_forever</span>
                    </div>
                    <h3 class="text-headline-md text-on-background" style="margin-bottom:1rem;">The Waste</h3>
                    <p class="text-body-md text-on-surface-variant" style="line-height:1.65;">
                        Surplus from hotels, events, and farms often ends up in landfills, contributing to environmental
                        decay while local shelters remain empty.
                    </p>
                </div>

                <!-- The Gap -->
                <div class="paradox-card">
                    <div class="paradox-card__icon paradox-card__icon--orange">
                        <span class="material-symbols-outlined">link_off</span>
                    </div>
                    <h3 class="text-headline-md text-on-background" style="margin-bottom:1rem;">The Gap</h3>
                    <p class="text-body-md text-on-surface-variant" style="line-height:1.65;">
                        Donors want to help but lack the time or logistics. Shelters need food but lack the transport
                        to collect it from multiple sources.
                    </p>
                </div>

                <!-- The Solution -->
                <div class="paradox-card">
                    <div class="paradox-card__icon paradox-card__icon--green">
                        <span class="material-symbols-outlined">hub</span>
                    </div>
                    <h3 class="text-headline-md text-on-background" style="margin-bottom:1rem;">The Solution</h3>
                    <p class="text-body-md text-on-surface-variant" style="line-height:1.65;">
                        Feedvine acts as the digital nervous system, orchestrating real-time logistics to move surplus
                        to where it's needed most.
                    </p>
                </div>

            </div>
        </div>
    </section>


    <!-- ------------------------------------------------
         GROWTH JOURNEY TIMELINE
         ------------------------------------------------ -->
    <section class="section-py-lg">
        <div class="container">

            <h2 class="text-headline-lg" style="text-align:center;margin-bottom:6rem;">Our Growth Journey</h2>

            <div class="timeline">
                <!-- Vertical line -->
                <div class="timeline__line"></div>

                <!-- 2021 -->
                <div class="timeline__item">
                    <div class="timeline__content">
                        <span class="year">2021: The Seed</span>
                        <h4 class="text-headline-md" style="margin-bottom:0.75rem;">Kathmandu Roots</h4>
                        <p class="text-body-md text-on-surface-variant">
                            Founded by three logistics tech veterans in Kathmandu, Feedvine started with just
                            5 local partner restaurants and 2 community shelters.
                        </p>
                    </div>
                    <div class="timeline__dot"></div>
                    <div class="timeline__image">
                        <img
                            src="https://lh3.googleusercontent.com/aida-public/AB6AXuBZS35dgTRmCrSo7jAQCtMbRFI_Y9fchdb8rp0wvCjM5j1w8neXvURYLo8Ys1-8WS1CA-5v1hpl2Mob4IRYGZVVh84yA9pLiEG-5az-dZvH7umBpGPBg03Tceg0pIfMFH1fE7i2vu0KoGI7URAMmxAHO3cnKlFiiOy1UXvomT8u-cuBRj0zyOIMqPIvu1I4s15mRZ-ZNT09n9iC-M5ukrFDquhwVvjMadcL-d72zgxAV5avZN5a62NtWzJqPP_LvW-WT_PjvjKegmML"
                            alt="Feedvine office in Kathmandu with logistics team"
                        />
                    </div>
                </div>

                <!-- 2022 -->
                <div class="timeline__item reverse">
                    <div class="timeline__content">
                        <span class="year">2022: Branching Out</span>
                        <h4 class="text-headline-md" style="margin-bottom:0.75rem;">Logistics Expansion</h4>
                        <p class="text-body-md text-on-surface-variant">
                            Partnered with local delivery networks in Pokhara and Lalitpur, introducing our
                            smart-routing algorithm to handle perishable goods faster.
                        </p>
                    </div>
                    <div class="timeline__dot"></div>
                    <div class="timeline__image">
                        <img
                            src="https://lh3.googleusercontent.com/aida-public/AB6AXuBS8NsGWI3jqYW11GeeexVFmCo2ARc5Yt131yuN8Xa9TBGdSHlrd2nBj44K_VHe69Zh-Ac7E0xXld_H_J8Em_90bsWK3GGq8j2AmSEVdsLfN-DvmAD3WvJwjBVLqqCNgztZJWSFSpcWobRHGaMNhG7-toAfVLwxzfNP6K50qBJ6wOB8GFFufjBskkUACFo5JrE0_VAZ4F55cH7BxWdRvI9JaeIogwOZx0LbXS-DIOFK5rbrObBnWA6ezcr3-IsVq_GVIk5LbZ5aA45-"
                            alt="Feedvine delivery van on scenic Nepal road"
                        />
                    </div>
                </div>

                <!-- Present -->
                <div class="timeline__item">
                    <div class="timeline__content">
                        <span class="year">Present: Full Bloom</span>
                        <h4 class="text-headline-md" style="margin-bottom:0.75rem;">1 Million Meals</h4>
                        <p class="text-body-md text-on-surface-variant">
                            Today, Feedvine supports over 400 donors across 7 cities, having redistributed enough food
                            to provide over 1 million meals to those in need.
                        </p>
                    </div>
                    <div class="timeline__dot"></div>
                    <div class="timeline__image">
                        <img
                            src="https://lh3.googleusercontent.com/aida-public/AB6AXuBnAYRDf8gq9KzU96FvrO2O4lSVTkCugy_Jg4hRSnlzPIHZchd3GECkXBg_B6RYPF55ZXuHSILCVPDzl-7VL751ggUYIe-ZqT1IxpdRfCgwS4lE6LpYncWWXgWGej_FqfVqWsR_jPcDTmaHiBXugAruXJDdddqU9F5VFlJh2KS4zKFbOl3XzjjCqn20rF-OMTmSu9ZzoScJdGfjCrpPf5xzy5BNhrCkKtHD36gsjSeTUcE-yS9T458ZgII7pEwXdy2RJEctyd4gVq_q"
                            alt="Community members celebrating a communal meal in Nepal"
                        />
                    </div>
                </div>

            </div><!-- / timeline -->
        </div>
    </section>


    <!-- ------------------------------------------------
         TEAM SECTION
         ------------------------------------------------ -->
    <section class="section-py" style="background:#ffffff;border-top:1px solid #f1f5f9;">
        <div class="container">

            <!-- Header -->
            <div style="text-align:center;margin-bottom:6rem;">
                <h2 class="text-headline-lg" style="margin-bottom:1.5rem;">The Bridge Builders</h2>
                <p class="text-body-lg text-on-surface-variant" style="max-width:40rem;margin:0 auto;">
                    Meet the visionaries, logisticians, and activists working behind the scenes to turn food
                    waste into food security.
                </p>
            </div>

            <div class="team-grid">

                <!-- Team Member 1 -->
                <div class="team-card">
                    <div class="team-card__image-wrapper">
                        <img
                            src="https://lh3.googleusercontent.com/aida-public/AB6AXuCobS0jsofE8CEXNCMm0NRXIZEJC3WZjgvcLOnReBDwGT15kg1dEaMHFQ3zltKYIO-_jLaLzVD5R2L5RkmLGAPlwfZMyNWPlXMkdceEt8dHL587N7dGTkKzZ5QJs5rYhabIwQMZfFxDhYcYjVGkpptUUzptAOoCnu2_ukfh-Ze8qcZKdgjO5laAL6WESDjuQoKplausUeIZXPieJPBLt9h7KMtuyvXh56OMm0s_E-75DgY_j8fe9AYhNOCj25lSQxdF6kybgJlbOS4q"
                            alt="Aaryan Sharma – CEO & Co-Founder"
                        />
                        <div class="team-card__overlay">
                            <div class="share-btn">
                                <span class="material-symbols-outlined" style="font-size:1rem;">share</span>
                            </div>
                        </div>
                    </div>
                    <h4>Aaryan Sharma</h4>
                    <span class="role">CEO &amp; Co-Founder</span>
                    <p>Former supply chain architect for major retail giants, dedicated to redirecting waste streams into social impact.</p>
                </div>

                <!-- Team Member 2 -->
                <div class="team-card">
                    <div class="team-card__image-wrapper">
                        <img
                            src="https://lh3.googleusercontent.com/aida-public/AB6AXuBqHtwuwwqzli3ePh_fsd3WEjZnwSZRta1axUC46TFgqPrLy5aLH80W3g1wslmV3duvtDaI-buh-0I1MEN6ojienHEErvhI8xcp8COuIgAnRqmDaWVQMRDIi4hFyFXViPlEISh8ubIzGv1luSpak9dlwjfVHFaNV92JeOVQcF-Pg_KzXCVnAWFtPotmp7ADyCHivAl5bn0WW0nWMiHUru8k_Jo6UuAjL9CADUFv3XomI0Dgy9YPhNyzW4uYfPRc-XE4nsjQOvykxV8w"
                            alt="Priya Thapa – Head of Operations"
                        />
                        <div class="team-card__overlay">
                            <div class="share-btn">
                                <span class="material-symbols-outlined" style="font-size:1rem;">share</span>
                            </div>
                        </div>
                    </div>
                    <h4>Priya Thapa</h4>
                    <span class="role">Head of Operations</span>
                    <p>Master of city logistics with a passion for optimizing delivery routes to ensure fresh food reaches its destination.</p>
                </div>

                <!-- Team Member 3 -->
                <div class="team-card">
                    <div class="team-card__image-wrapper">
                        <img
                            src="https://lh3.googleusercontent.com/aida-public/AB6AXuDPJbeRAp4cOYkFghauvaCtWSIZ2kmLvTbBDaKqbSMYe2Xy07tEXmMxGLznvIiKG4ECkZlzU4LQpUMuE52BLfpRh9_EVvo1VKEfdzHwcqCoOwGL6pkm4hxPgA5DCegPVvRicPewHnXqATa5yTtvx_mmpewQilFG9t8_SrQGSTmdipMnuhmohwVwT7FGr78d0xjI5zwwLC7QljACv8w28b75vnfv4fu6zMuES_9jAPnaOXTMKSub8iNjzHg7_swu_baIU7W36Gxou6P_"
                            alt="Rohan Karki – CTO"
                        />
                        <div class="team-card__overlay">
                            <div class="share-btn">
                                <span class="material-symbols-outlined" style="font-size:1rem;">share</span>
                            </div>
                        </div>
                    </div>
                    <h4>Rohan Karki</h4>
                    <span class="role">CTO</span>
                    <p>Building the algorithms that power our distribution engine. Believer in code as a tool for radical empathy.</p>
                </div>

                <!-- Team Member 4 -->
                <div class="team-card">
                    <div class="team-card__image-wrapper">
                        <img
                            src="https://lh3.googleusercontent.com/aida-public/AB6AXuAsXsH1mOw37plaKOw68p1iXll1dt-6CDQHEeERV33qle0q9khTtXoXXIc0-GVWoVfDEO7c2JX46jA7O0vfKJxUo30AjhnqFG5wVkpJWlOIxo34qXW3Gu6qOCwosfrJa9imNbjbtNM6hrWA8HeeUp_43kovWlkbv_jzmJQpDeC4WPFumjxicOUPb0BexUBjsBpdpM1BJVNX"
                            alt="Maya Gurung – Community Lead"
                        />
                        <div class="team-card__overlay">
                            <div class="share-btn">
                                <span class="material-symbols-outlined" style="font-size:1rem;">share</span>
                            </div>
                        </div>
                    </div>
                    <h4>Maya Gurung</h4>
                    <span class="role">Community Lead</span>
                    <p>The voice of our partner shelters. Maya ensures that every donation makes a real, tangible impact on human lives.</p>
                </div>

            </div><!-- / team-grid -->
        </div>
    </section>


    <!-- ------------------------------------------------
         CTA SECTION
         ------------------------------------------------ -->
    <section class="about-cta">
        <div class="about-cta__inner">
            <h2 class="text-display-xl" style="margin-bottom:2rem;">Ready to be part of the growth?</h2>
            <p class="text-body-lg" style="opacity:0.9;">
                Whether you're a hotel with surplus, a shelter in need, or a volunteer ready to move,
                there's a place for you at Feedvine.
            </p>
            <div class="about-cta__actions">
                <a href="#" class="btn-white">
                    Join the Movement
                    <span class="material-symbols-outlined">arrow_forward</span>
                </a>
                <a href="${pageContext.request.contextPath}/impact.jsp" class="btn-white-outline">
                    View Our Impact
                </a>
            </div>
        </div>
    </section>

</main>


<!-- ======================================================
     SHARED FOOTER
     ====================================================== -->
<footer class="site-footer">
    <div class="footer-grid">

        <!-- Brand -->
        <div class="footer-brand">
            <span class="logo">Feedvine</span>
            <p>Nurturing growth and bridging the gap between abundance and hunger in the heart of Nepal.</p>
            <div class="social-links">
                <a href="#" aria-label="Website">
                    <span class="material-symbols-outlined">public</span>
                </a>
                <a href="#" aria-label="Email">
                    <span class="material-symbols-outlined">alternate_email</span>
                </a>
            </div>
        </div>

        <!-- Platform -->
        <div class="footer-col">
            <h5>Platform</h5>
            <nav>
                <a href="#">Mission</a>
                <a href="#">Browse Food</a>
                <a href="#">For Shelters</a>
                <a href="#">For Donors</a>
            </nav>
        </div>

        <!-- Support -->
        <div class="footer-col">
            <h5>Support</h5>
            <nav>
                <a href="#">FAQ</a>
                <a href="#">Contact Us</a>
                <a href="#">Help Center</a>
            </nav>
        </div>

        <!-- Legal -->
        <div class="footer-col">
            <h5>Legal</h5>
            <nav>
                <a href="#">Privacy Policy</a>
                <a href="#">Terms of Service</a>
            </nav>
        </div>

    </div>

    <div class="footer-bottom">
        <p>&copy; 2024 Feedvine Platform. All Rights Reserved. Contact: Kathmandu, Nepal.</p>
    </div>
</footer>

</body>
</html>
