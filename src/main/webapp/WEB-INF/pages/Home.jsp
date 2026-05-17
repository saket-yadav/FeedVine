<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Feedvine | Bridging Surplus and Scarcity</title>
    <script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Inter:wght@400;500;600&display=swap" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&display=swap" rel="stylesheet"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/Style.css">
    <style>
        .live-grid { display:grid; grid-template-columns:repeat(auto-fit,minmax(230px,1fr)); gap:1rem; }
        .live-card { background:#fff; border:1px solid #e5e7eb; border-radius:1rem; padding:1.25rem; box-shadow:0 8px 28px rgba(15,23,42,.06); }
        .live-value { font-size:2rem; font-weight:900; color:var(--primary); }
        .listing-grid { display:grid; grid-template-columns:repeat(auto-fit,minmax(280px,1fr)); gap:1.25rem; }
        .listing-card { background:#fff; border:1px solid #e5e7eb; border-radius:1rem; overflow:hidden; box-shadow:0 8px 28px rgba(15,23,42,.06); }
        .listing-card img { width:100%; height:170px; object-fit:cover; background:#dcfce7; }
        .listing-body { padding:1rem; display:flex; flex-direction:column; gap:.55rem; }
        .pill { display:inline-flex; width:max-content; padding:.25rem .65rem; border-radius:999px; background:#dcfce7; color:#166534; font-weight:800; font-size:.75rem; }
        .empty-public { padding:2rem; text-align:center; color:#64748b; background:#fff; border:1px dashed #cbd5e1; border-radius:1rem; }
    </style>
</head>
<body>
<header class="site-header">
    <div class="nav-inner">
        <a href="${pageContext.request.contextPath}/Home" class="logo">Feedvine</a>
        <nav>
            <a href="${pageContext.request.contextPath}/Home" class="active">Home</a>
            <a href="${pageContext.request.contextPath}/About">About</a>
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
    <section class="hero">
        <div class="hero__bg">
            <img src="https://images.unsplash.com/photo-1542838132-92c53300491e?auto=format&fit=crop&w=1600&q=80" alt="Fresh food donation produce"/>
            <div class="hero__bg-overlay"></div>
        </div>
        <div class="container hero__content">
            <div class="hero__text" style="display:flex;flex-direction:column;justify-content:center;">
                <div class="hero__badge"><span class="material-symbols-outlined" style="font-size:18px;">volunteer_activism</span>Live Community Food Rescue</div>
                <h1 class="hero__title">Bridging the Gap Between <span class="highlight">Surplus</span> and Scarcity</h1>
                <p class="hero__description">Feedvine connects donors with shelters using live listings, claims, and logistics data from the platform.</p>
                <div class="hero__actions">
                    <a href="${pageContext.request.contextPath}/register"><button class="btn-primary btn-primary-lg">Start Donating <span class="material-symbols-outlined">trending_flat</span></button></a>
                    <a href="${pageContext.request.contextPath}/Browse"><button class="btn-outline-secondary">Browse Food</button></a>
                </div>
            </div>
        </div>
    </section>

    <section class="section-py" style="background:#ffffff;">
        <div class="container">
            <c:if test="${not empty dbError}"><div class="empty-public">${dbError}</div></c:if>
            <div style="text-align:center;max-width:48rem;margin:0 auto 3rem;">
                <h2 class="text-headline-lg text-on-background" style="margin-bottom:1rem;">The Feedvine Pulse</h2>
                <p class="text-body-md text-on-surface-variant">These numbers are fetched from your database each time the page loads.</p>
            </div>
            <div class="live-grid">
                <div class="live-card"><div class="live-value">${estimatedMeals}</div><p>Estimated Meals Shared</p></div>
                <div class="live-card"><div class="live-value">${completedKg}</div><p>Kg Food Completed</p></div>
                <div class="live-card"><div class="live-value">${donorCount}</div><p>Registered Donors</p></div>
                <div class="live-card"><div class="live-value">${shelterCount}</div><p>Registered Shelters</p></div>
                <div class="live-card"><div class="live-value">${activeListings}</div><p>Active Food Listings</p></div>
            </div>
        </div>
    </section>

    <section class="section-py bg-surface-bright">
        <div class="container">
            <div class="bento-header">
                <div>
                    <h2 class="text-headline-lg text-on-background" style="margin-bottom:1rem;">Available Right Now</h2>
                    <p class="text-body-lg text-on-surface-variant">Newest active donations listed by donors.</p>
                </div>
                <a href="${pageContext.request.contextPath}/Browse"><button class="btn-outline">View All Listings</button></a>
            </div>
            <c:choose>
                <c:when test="${not empty recentDonations}">
                    <div class="listing-grid">
                        <c:forEach var="d" items="${recentDonations}">
                            <article class="listing-card">
                                <img src="${pageContext.request.contextPath}/images/claims/${not empty d.imageFile ? d.imageFile : 'placeholder_food.jpg'}"
                                     alt="${d.title}" onerror="this.src='https://placehold.co/600x340/dcfce7/166534?text=Food+Donation'"/>
                                <div class="listing-body">
                                    <span class="pill">${not empty d.category ? d.category : 'other'}</span>
                                    <h3 class="text-headline-md">${d.title}</h3>
                                    <p class="text-body-md text-on-surface-variant">Donor: ${d.donorName}</p>
                                    <p class="text-body-md text-on-surface-variant">${d.quantity} ${d.quantityUnit} • ${not empty d.shelterName ? d.shelterName : 'Location available after login'}</p>
                                </div>
                            </article>
                        </c:forEach>
                    </div>
                </c:when>
                <c:otherwise><div class="empty-public">No active donations are listed right now.</div></c:otherwise>
            </c:choose>
        </div>
    </section>
</main>

<footer class="site-footer">
    <div class="footer-bottom">
        <p>&copy; 2024 Feedvine Platform. All Rights Reserved.</p>
    </div>
</footer>
</body>
</html>
