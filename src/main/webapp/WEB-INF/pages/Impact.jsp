<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Impact | Feedvine Nepal</title>
    <script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Inter:wght@400;500;600&display=swap" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&display=swap" rel="stylesheet"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/Style.css">
    <style>
        .impact-live-grid { display:grid; grid-template-columns:repeat(auto-fit,minmax(220px,1fr)); gap:1rem; margin-top:2rem; }
        .impact-live-card { border-radius:1rem; padding:1.5rem; background:#fff; box-shadow:0 8px 28px rgba(15,23,42,.06); border:1px solid #e5e7eb; }
        .impact-live-card strong { display:block; font-size:2rem; color:var(--primary); font-weight:900; }
        .metric-list { display:grid; gap:.75rem; }
        .metric-row { display:flex; justify-content:space-between; align-items:center; padding:1rem; background:#fff; border:1px solid #e5e7eb; border-radius:.75rem; font-weight:700; }
    </style>
</head>
<body class="impact-page">
<header class="site-header">
    <div class="nav-inner">
        <a href="${pageContext.request.contextPath}/Home" class="logo">Feedvine</a>
        <nav>
            <a href="${pageContext.request.contextPath}/Home">Home</a>
            <a href="${pageContext.request.contextPath}/About">About</a>
            <a href="${pageContext.request.contextPath}/Impact" class="active">Impact</a>
            <a href="${pageContext.request.contextPath}/Browse">Browse</a>
        </nav>
        <div class="header-actions">
            <a href="${pageContext.request.contextPath}/login"><button class="btn-ghost">Sign In</button></a>
            <a href="${pageContext.request.contextPath}/register"><button class="btn-primary">Register</button></a>
        </div>
    </div>
</header>

<main>
    <section class="impact-hero">
        <div class="container">
            <h1 class="text-display-xl text-on-background">Measuring our Collective <em>Growth</em></h1>
            <p class="text-body-lg impact-hero__description">Every number below is pulled from current Feedvine database activity.</p>
            <c:if test="${not empty dbError}"><p class="text-body-md text-outline">${dbError}</p></c:if>
            <div class="impact-live-grid">
                <div class="impact-live-card"><strong>${estimatedMeals}</strong><span>Estimated Meals Shared</span></div>
                <div class="impact-live-card"><strong>${completedKg}</strong><span>Completed Kg</span></div>
                <div class="impact-live-card"><strong>${completedClaims}</strong><span>Completed Claims</span></div>
                <div class="impact-live-card"><strong>${claimedClaims}</strong><span>Claims In Progress</span></div>
                <div class="impact-live-card"><strong>${activeListings}</strong><span>Active Listings</span></div>
            </div>
        </div>
    </section>

    <section class="growth-section">
        <div class="container">
            <div class="growth-grid">
                <div>
                    <h2 class="text-headline-lg" style="margin-bottom:1.5rem;">Live Platform Distribution</h2>
                    <p class="text-body-md text-outline">Impact is calculated from completed donations and active platform participation.</p>
                    <ul class="growth-checklist">
                        <li><span class="material-symbols-outlined">check_circle</span>${donorCount} donors registered</li>
                        <li><span class="material-symbols-outlined">check_circle</span>${shelterCount} shelters registered</li>
                        <li><span class="material-symbols-outlined">check_circle</span>${activeListings} active listings available</li>
                    </ul>
                </div>
                <div class="chart-card">
                    <div class="chart-card__header"><span class="text-headline-md text-on-surface">Users By City</span></div>
                    <div class="metric-list">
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
            </div>
        </div>
    </section>

    <section class="section-py">
        <div class="container">
            <div style="text-align:center;margin-bottom:3rem;">
                <h2 class="text-headline-lg" style="margin-bottom:1rem;">Active Donation Categories</h2>
                <p class="text-body-md text-outline">A live view of what donors are currently offering.</p>
            </div>
            <div class="metric-list" style="max-width:720px;margin:0 auto;">
                <c:choose>
                    <c:when test="${not empty categoryStats}">
                        <c:forEach var="cat" items="${categoryStats}">
                            <div class="metric-row"><span>${cat.label}</span><strong>${cat.count}</strong></div>
                        </c:forEach>
                    </c:when>
                    <c:otherwise><div class="metric-row"><span>No active categories yet</span><strong>0</strong></div></c:otherwise>
                </c:choose>
            </div>
        </div>
    </section>
</main>

<footer class="impact-footer">
    <div class="impact-footer__bottom"><p>&copy; 2024 Feedvine Nepal. Nourishing our communities together.</p></div>
</footer>
</body>
</html>
