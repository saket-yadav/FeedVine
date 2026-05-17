<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Browse Food | Feedvine</title>
    <script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Inter:wght@400;500;600&display=swap" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&display=swap" rel="stylesheet"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/Style.css">
    <style>
        .browse-wrap { padding:8rem 0 5rem; background:#f8f9ff; min-height:100vh; }
        .browse-tools { display:flex; justify-content:space-between; align-items:center; gap:1rem; flex-wrap:wrap; margin:2rem 0; }
        .browse-form { display:flex; gap:.75rem; flex-wrap:wrap; }
        .browse-input, .browse-select { border:1px solid #dbe3ef; border-radius:.75rem; padding:.85rem 1rem; background:#fff; min-width:220px; font:inherit; }
        .browse-grid { display:grid; grid-template-columns:repeat(auto-fit,minmax(290px,1fr)); gap:1.25rem; }
        .food-card { background:#fff; border:1px solid #e5e7eb; border-radius:1rem; overflow:hidden; box-shadow:0 8px 28px rgba(15,23,42,.06); display:flex; flex-direction:column; }
        .food-card img { width:100%; height:180px; object-fit:cover; background:#dcfce7; }
        .food-body { padding:1rem; display:flex; flex-direction:column; gap:.65rem; flex:1; }
        .food-title { font-size:1.1rem; font-weight:900; color:#121c2a; }
        .food-meta { color:#64748b; font-size:.9rem; line-height:1.45; }
        .pill { display:inline-flex; width:max-content; padding:.25rem .65rem; border-radius:999px; background:#dcfce7; color:#166534; font-weight:800; font-size:.75rem; }
        .empty-public { padding:2rem; text-align:center; color:#64748b; background:#fff; border:1px dashed #cbd5e1; border-radius:1rem; }
    </style>
</head>
<body>
<header class="site-header">
    <div class="nav-inner">
        <a href="${pageContext.request.contextPath}/Home" class="logo">Feedvine</a>
        <nav>
            <a href="${pageContext.request.contextPath}/Home">Home</a>
            <a href="${pageContext.request.contextPath}/About">About</a>
            <a href="${pageContext.request.contextPath}/Impact">Impact</a>
            <a href="${pageContext.request.contextPath}/Browse" class="active">Browse</a>
        </nav>
        <div class="header-actions">
            <a href="${pageContext.request.contextPath}/login"><button class="btn-ghost">Sign In</button></a>
            <a href="${pageContext.request.contextPath}/register"><button class="btn-primary">Register</button></a>
        </div>
    </div>
</header>

<main class="browse-wrap">
    <div class="container">
        <div>
            <span class="about-hero__badge">Live Donations</span>
            <h1 class="text-display-xl text-on-background" style="margin-top:1rem;">Browse Available Food</h1>
            <p class="text-body-lg text-on-surface-variant" style="margin-top:1rem;max-width:48rem;">These are current active donor listings from the database. Shelters can sign in to claim food.</p>
        </div>

        <div class="browse-tools">
            <div class="stats-bento" style="margin:0;display:flex;gap:.75rem;flex-wrap:wrap;">
                <div class="stats-bento-card stats-bento-card--green" style="min-width:150px;padding:1rem;"><span class="number" style="font-size:1.5rem;">${activeListings}</span><span class="caption">Active</span></div>
                <div class="stats-bento-card stats-bento-card--orange" style="min-width:150px;padding:1rem;"><span class="number" style="font-size:1.5rem;">${donorCount}</span><span class="caption">Donors</span></div>
            </div>
            <form class="browse-form" method="get" action="${pageContext.request.contextPath}/Browse">
                <input class="browse-input" type="search" name="q" value="${q}" placeholder="Search food, donor, city"/>
                <select class="browse-select" name="category">
                    <option value="">All Categories</option>
                    <c:forEach var="cat" items="${categoryStats}">
                        <option value="${cat.label}" ${selectedCategory eq cat.label ? 'selected' : ''}>${cat.label}</option>
                    </c:forEach>
                </select>
                <button class="btn-primary" type="submit">Search</button>
            </form>
        </div>

        <c:if test="${not empty dbError}"><div class="empty-public">${dbError}</div></c:if>
        <c:choose>
            <c:when test="${not empty donations}">
                <div class="browse-grid">
                    <c:forEach var="d" items="${donations}">
                        <article class="food-card">
                            <img src="${pageContext.request.contextPath}/images/claims/${not empty d.imageFile ? d.imageFile : 'placeholder_food.jpg'}"
                                 alt="${d.title}" onerror="this.src='https://placehold.co/600x340/dcfce7/166534?text=Food+Donation'"/>
                            <div class="food-body">
                                <span class="pill">${not empty d.category ? d.category : 'other'}</span>
                                <h2 class="food-title">${d.title}</h2>
                                <p class="food-meta">${not empty d.description ? d.description : 'No description provided.'}</p>
                                <p class="food-meta"><strong>Donor:</strong> ${d.donorName}</p>
                                <p class="food-meta"><strong>Quantity:</strong> ${d.quantity} ${d.quantityUnit}</p>
                                <p class="food-meta"><strong>Expires:</strong> ${d.expiresIn}</p>
                                <a href="${pageContext.request.contextPath}/login" style="margin-top:auto;"><button class="btn-primary" style="width:100%;">Sign In To Claim</button></a>
                            </div>
                        </article>
                    </c:forEach>
                </div>
            </c:when>
            <c:otherwise><div class="empty-public">No active donations match your search.</div></c:otherwise>
        </c:choose>
    </div>
</main>
</body>
</html>
