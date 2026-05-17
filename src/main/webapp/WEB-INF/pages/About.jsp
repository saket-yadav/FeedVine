<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>About Us | Feedvine</title>
    <script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Inter:wght@400;500;600&display=swap" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&display=swap" rel="stylesheet"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/Style.css">
    <style>
        .about-live-grid { display:grid; grid-template-columns:repeat(auto-fit,minmax(220px,1fr)); gap:1rem; margin-top:2rem; }
        .about-live-card { background:#fff; border:1px solid #e5e7eb; border-radius:1rem; padding:1.25rem; box-shadow:0 8px 28px rgba(15,23,42,.06); }
        .about-live-card strong { display:block; font-size:2rem; color:var(--primary); font-weight:900; }
        .metric-row { display:flex; justify-content:space-between; align-items:center; padding:1rem; background:#fff; border:1px solid #e5e7eb; border-radius:.75rem; font-weight:700; }
    </style>
</head>
<body>
<header class="site-header">
    <div class="nav-inner">
        <a href="${pageContext.request.contextPath}/Home" class="logo">Feedvine</a>
        <nav>
            <a href="${pageContext.request.contextPath}/Home">Home</a>
            <a href="${pageContext.request.contextPath}/About" class="active">About</a>
            <a href="${pageContext.request.contextPath}/Impact">Impact</a>
            <a href="${pageContext.request.contextPath}/Browse">Browse</a>
        </nav>
        <div class="header-actions">
            <a href="${pageContext.request.contextPath}/login"><button class="btn-ghost">Sign In</button></a>
            <a href="${pageContext.request.contextPath}/register"><button class="btn-primary">Register</button></a>
        </div>
    </div>
</header>

<main>
    <section class="about-hero">
        <div class="container">
            <div class="about-hero__grid">
                <div>
                    <span class="about-hero__badge">Nurturing Growth in Nepal</span>
                    <h1 class="text-display-xl text-on-background" style="margin-bottom:2rem;">A live network connecting <span class="text-gradient">donors</span> and <span style="color:var(--secondary);">shelters</span>.</h1>
                    <p class="text-body-lg text-on-surface-variant" style="margin-bottom:2.5rem;line-height:1.7;">Feedvine moves surplus food from people who can give to organizations that can serve. The platform is powered by real listings, real claims, and real community partners.</p>
                    <div class="about-live-grid">
                        <div class="about-live-card"><strong>${donorCount}</strong><span>Donors</span></div>
                        <div class="about-live-card"><strong>${shelterCount}</strong><span>Shelters</span></div>
                        <div class="about-live-card"><strong>${activeListings}</strong><span>Active Listings</span></div>
                        <div class="about-live-card"><strong>${completedClaims}</strong><span>Completed Claims</span></div>
                    </div>
                </div>
                <div class="about-hero__image-wrapper">
                    <img class="main-img" src="https://images.unsplash.com/photo-1488521787991-ed7bbaae773c?auto=format&fit=crop&w=1200&q=80" alt="Community food support"/>
                    <div class="about-hero__floating-card">
                        <div class="icon-box"><span class="material-symbols-outlined" style="color:var(--primary);">database</span></div>
                        <p>Public pages now reflect current database activity.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section class="paradox-section">
        <div class="container">
            <div style="text-align:center;max-width:48rem;margin:0 auto 4rem;">
                <h2 class="text-headline-lg text-on-background" style="margin-bottom:1.5rem;">How Feedvine Works</h2>
                <p class="text-body-lg text-on-surface-variant">We removed extra static team/timeline sections so this page stays focused on the live platform and what it does.</p>
            </div>
            <div class="paradox-cards">
                <div class="paradox-card"><div class="paradox-card__icon paradox-card__icon--green"><span class="material-symbols-outlined">restaurant</span></div><h3 class="text-headline-md text-on-background" style="margin-bottom:1rem;">Donors List Food</h3><p class="text-body-md text-on-surface-variant">Food donors create listings with quantity, category, pickup window, and expiry details.</p></div>
                <div class="paradox-card"><div class="paradox-card__icon paradox-card__icon--orange"><span class="material-symbols-outlined">home_health</span></div><h3 class="text-headline-md text-on-background" style="margin-bottom:1rem;">Shelters Claim</h3><p class="text-body-md text-on-surface-variant">Shelters browse active donations and claim what their community can use.</p></div>
                <div class="paradox-card"><div class="paradox-card__icon paradox-card__icon--green"><span class="material-symbols-outlined">local_shipping</span></div><h3 class="text-headline-md text-on-background" style="margin-bottom:1rem;">Logistics Complete</h3><p class="text-body-md text-on-surface-variant">Pickup and delivery progress is tracked through the platform until completion.</p></div>
            </div>
        </div>
    </section>

    <section class="section-py" style="background:#ffffff;">
        <div class="container">
            <h2 class="text-headline-lg" style="text-align:center;margin-bottom:2rem;">Where Our Users Are</h2>
            <div style="max-width:720px;margin:0 auto;display:grid;gap:.75rem;">
                <c:choose>
                    <c:when test="${not empty cityStats}">
                        <c:forEach var="city" items="${cityStats}">
                            <div class="metric-row"><span>${city.label}</span><strong>${city.count}</strong></div>
                        </c:forEach>
                    </c:when>
                    <c:otherwise><div class="metric-row"><span>No city data yet</span><strong>0</strong></div></c:otherwise>
                </c:choose>
            </div>
        </div>
    </section>
</main>

<footer class="site-footer">
    <div class="footer-bottom"><p>&copy; 2024 Feedvine Platform. All Rights Reserved.</p></div>
</footer>
</body>
</html>
