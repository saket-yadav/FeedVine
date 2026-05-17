<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Find Food | Feedvine</title>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Inter:wght@400;500;600&display=swap" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&display=swap" rel="stylesheet"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/shelter_dashboard.css"/>
    <style>
        .food-grid { display:grid; grid-template-columns:repeat(auto-fill, minmax(300px, 1fr)); gap:1.25rem; }
        .food-card { background:#fff; border:1px solid #f1f5f9; border-radius:.75rem; overflow:hidden; box-shadow:var(--shadow-card); display:flex; flex-direction:column; }
        .food-img { width:100%; height:160px; object-fit:cover; background:#f1f5f9; }
        .food-body { padding:1.25rem; display:flex; flex-direction:column; gap:.75rem; flex:1; }
        .food-title { font-family:var(--font-display); font-size:1rem; font-weight:800; color:#121c2a; }
        .food-meta { color:#64748b; font-size:.85rem; line-height:1.45; }
        .food-footer { display:flex; align-items:center; justify-content:space-between; gap:.75rem; margin-top:auto; }
        .claim-form { margin:0; }
        .filter-row { display:flex; gap:.75rem; align-items:center; justify-content:space-between; flex-wrap:wrap; margin-bottom:1.25rem; }
        .search-box { border:1px solid #e2e8f0; border-radius:.5rem; padding:.7rem .85rem; min-width:260px; font:inherit; }
    </style>
</head>
<body>
<aside class="sidebar">
    <div class="sidebar-brand">Feedvine Portal</div>
    <nav class="sidebar-nav">
        <a href="${pageContext.request.contextPath}/shelter/dashboard" class="nav-link"><span class="material-symbols-outlined">dashboard</span><span>Dashboard</span></a>
        <a href="${pageContext.request.contextPath}/shelter/find" class="nav-link active"><span class="material-symbols-outlined">search</span><span>Find Food</span></a>
        <a href="${pageContext.request.contextPath}/shelter/claims" class="nav-link"><span class="material-symbols-outlined">inventory_2</span><span>My Claims</span></a>
        <a href="${pageContext.request.contextPath}/shelter/profile" class="nav-link"><span class="material-symbols-outlined">person</span><span>Profile</span></a>
        <a href="${pageContext.request.contextPath}/shelter/settings" class="nav-link"><span class="material-symbols-outlined">settings</span><span>Settings</span></a>
    </nav>
    <div class="sidebar-user-section">
        <img class="sidebar-user-avatar" src="${pageContext.request.contextPath}/images/shelter_avatar.jpg" alt="Shelter Profile"
             onerror="this.src='https://ui-avatars.com/api/?name=${shelterUserName}&background=006b30&color=fff'"/>
        <div>
            <p class="sidebar-user-name">${not empty shelterUserName ? shelterUserName : sessionScope.userName}</p>
            <p class="sidebar-user-role">${not empty shelterName ? shelterName : 'Registered Shelter'}</p>
        </div>
    </div>
    <a href="${pageContext.request.contextPath}/logout" class="nav-link nav-link-logout"><span class="material-symbols-outlined">logout</span><span>Logout</span></a>
</aside>

<div class="main-content">
    <header class="topbar">
        <div>
            <h1 class="topbar-title">Find Food</h1>
            <p class="topbar-subtitle">All active donations currently listed by donors.</p>
        </div>
    </header>

    <div class="page-section">
        <c:if test="${not empty dbError}"><div class="alert error">${dbError}</div></c:if>
        <c:if test="${not empty sessionScope.flashSuccess}">
            <div class="alert success">${sessionScope.flashSuccess}</div>
            <c:remove var="flashSuccess" scope="session"/>
        </c:if>
        <c:if test="${not empty sessionScope.flashError}">
            <div class="alert error">${sessionScope.flashError}</div>
            <c:remove var="flashError" scope="session"/>
        </c:if>

        <div class="filter-row">
            <div>
                <h2 class="section-title"><span class="material-symbols-outlined">restaurant</span>Available Food</h2>
            </div>
            <input class="search-box" id="foodSearch" type="search" placeholder="Search by title, donor, category" oninput="filterFood()"/>
        </div>

        <c:choose>
            <c:when test="${not empty availableDonations}">
                <div class="food-grid" id="foodGrid">
                    <c:forEach var="d" items="${availableDonations}">
                        <article class="food-card" data-search="${d.title} ${d.donorName} ${d.category}">
                            <img class="food-img"
                                 src="${pageContext.request.contextPath}/images/claims/${not empty d.imageFile ? d.imageFile : 'placeholder_food.jpg'}"
                                 alt="${d.title}"
                                 onerror="this.src='https://placehold.co/600x320/dcfce7/006b30?text=Food+Donation'"/>
                            <div class="food-body">
                                <div>
                                    <h3 class="food-title">${d.title}</h3>
                                    <p class="food-meta">Donor: ${d.donorName}</p>
                                    <p class="food-meta">${not empty d.description ? d.description : 'No description provided.'}</p>
                                </div>
                                <div class="claim-tags">
                                    <span class="claim-tag primary">${not empty d.category ? d.category : 'other'}</span>
                                    <span class="claim-tag muted">${d.quantity} ${d.quantityUnit}</span>
                                    <c:if test="${d.perishable}"><span class="claim-tag muted">Expires ${d.expiresIn}</span></c:if>
                                </div>
                                <p class="food-meta">Pickup: ${not empty d.pickupAddress ? d.pickupAddress : 'Address not specified'}</p>
                                <div class="food-footer">
                                    <span class="food-meta">${d.formattedDate}</span>
                                    <form class="claim-form" method="post" action="${pageContext.request.contextPath}/shelter/claim">
                                        <input type="hidden" name="id" value="${d.id}"/>
                                        <button class="btn-collected" type="submit">Claim Food</button>
                                    </form>
                                </div>
                            </div>
                        </article>
                    </c:forEach>
                </div>
            </c:when>
            <c:otherwise>
                <div class="empty-state">
                    <span class="material-symbols-outlined">restaurant</span>
                    <p>No food donations are available right now.</p>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<script>
function filterFood() {
    const query = document.getElementById('foodSearch').value.toLowerCase();
    document.querySelectorAll('#foodGrid .food-card').forEach(card => {
        card.style.display = card.dataset.search.toLowerCase().includes(query) ? '' : 'none';
    });
}
</script>
</body>
</html>
