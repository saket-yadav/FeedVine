<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Shelter Dashboard | Feedvine</title>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Inter:wght@400;500;600&display=swap" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&display=swap" rel="stylesheet"/>

    <!-- External CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/shelter_dashboard.css"/>
</head>
<body>

<!-- ===================== SIDEBAR ===================== -->
<aside class="sidebar">
    <div class="sidebar-brand">Feedvine Portal</div>

    <nav class="sidebar-nav">
        <a href="${pageContext.request.contextPath}/shelter/find" class="nav-link">
            <span class="material-symbols-outlined">search</span>
            <span>Find Food</span>
        </a>
        <a href="${pageContext.request.contextPath}/shelter/claims" class="nav-link active">
            <span class="material-symbols-outlined">inventory_2</span>
            <span>My Claims</span>
        </a>
        <a href="${pageContext.request.contextPath}/shelter/profile" class="nav-link">
            <span class="material-symbols-outlined">person</span>
            <span>Profile</span>
        </a>
        <a href="${pageContext.request.contextPath}/shelter/settings" class="nav-link">
            <span class="material-symbols-outlined">settings</span>
            <span>Settings</span>
        </a>
    </nav>

    <!-- Sidebar User Info -->
    <div class="sidebar-user-section">
        <img
            class="sidebar-user-avatar"
            src="${pageContext.request.contextPath}/images/shelter_avatar.jpg"
            alt="Shelter Profile"
            onerror="this.src='https://ui-avatars.com/api/?name=Community+Kitchen&background=006b30&color=fff'"
        />
        <div>
            <!-- Pull from session: ${sessionScope.shelterName} -->
            <p class="sidebar-user-name">${not empty shelterName ? shelterName : 'Community Kitchen'}</p>
            <p class="sidebar-user-role">${not empty shelterTier ? shelterTier : 'Tier 2 Shelter'}</p>
        </div>
    </div>
    <a href="${pageContext.request.contextPath}/logout" class="nav-link nav-link-logout">
    <span class="material-symbols-outlined">logout</span>
    <span>Logout</span>
</a>
</aside>

<!-- ===================== MAIN CONTENT ===================== -->
<div class="main-content">

    <!-- ===================== TOP BAR ===================== -->
    <header class="topbar">
        <div>
            <h1 class="topbar-title">Shelter Dashboard</h1>
            <!-- Pull from controller: ${activeClaimsCount} -->
            <p class="topbar-subtitle">
                Managing ${not empty activeClaimsCount ? activeClaimsCount : '4'} active claims today
            </p>
        </div>

        <div class="topbar-right">
            <div style="position:relative;">
                <button class="notif-btn" title="Notifications">
                    <span class="material-symbols-outlined">notifications</span>
                    <span class="notif-badge"></span>
                </button>
            </div>

            <button class="btn-find-food"
                    onclick="location.href='${pageContext.request.contextPath}/shelter/find'">
                <span class="material-symbols-outlined">add</span>
                Find New Food
            </button>
        </div>
    </header>

    <!-- ===================== PAGE SECTIONS ===================== -->
    <div class="page-section">

        <!-- ---- Current Claims Section ---- -->
        <div>
            <div class="section-head">
                <h2 class="section-title">
                    <span class="material-symbols-outlined">schedule</span>
                    Current Claims
                </h2>
                <span class="urgent-badge">Urgent Pickups</span>
            </div>

            <div class="claims-grid">
                <c:choose>
                    <c:when test="${not empty currentClaims}">
                        <c:forEach var="claim" items="${currentClaims}">
                            <div class="claim-card">
                                <div class="claim-img-wrap">
                                    <img
                                        class="claim-img"
                                        src="${pageContext.request.contextPath}/images/claims/${claim.imageFile}"
                                        alt="${claim.title}"
                                        onerror="this.src='${pageContext.request.contextPath}/images/placeholder_food.jpg'"
                                    />
                                </div>
                                <div class="claim-body">
                                    <div class="claim-header">
                                        <div>
                                            <h3 class="claim-title">${claim.title}</h3>
                                            <p class="claim-donor">Donor: ${claim.donorName}</p>
                                        </div>
                                        <div>
                                            <p class="claim-timer-label">Expires In</p>
                                            <p class="claim-timer-value">${claim.expiresIn}</p>
                                        </div>
                                    </div>
                                    <div class="claim-footer">
                                        <div class="claim-tags">
                                            <span class="claim-tag primary">${claim.category}</span>
                                            <span class="claim-tag muted">${claim.weight} KG</span>
                                        </div>
                                        <button class="btn-collected"
                                                onclick="location.href='${pageContext.request.contextPath}/shelter/claims/collect?id=${claim.id}'">
                                            Mark Collected
                                        </button>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <%-- Static fallback cards --%>

                        <!-- Claim Card 1 -->
                        <div class="claim-card">
                            <div class="claim-img-wrap">
                                <img
                                    class="claim-img"
                                    src="${pageContext.request.contextPath}/images/organic_produce.jpg"
                                    alt="Fresh Vegetables"
                                    onerror="this.src='https://placehold.co/128x128/dcfce7/006b30?text=Produce'"
                                />
                            </div>
                            <div class="claim-body">
                                <div class="claim-header">
                                    <div>
                                        <h3 class="claim-title">Organic Produce Mix</h3>
                                        <p class="claim-donor">Donor: Whole Foods Market</p>
                                    </div>
                                    <div>
                                        <p class="claim-timer-label">Expires In</p>
                                        <p class="claim-timer-value">02:45:12</p>
                                    </div>
                                </div>
                                <div class="claim-footer">
                                    <div class="claim-tags">
                                        <span class="claim-tag primary">Perishable</span>
                                        <span class="claim-tag muted">25 KG</span>
                                    </div>
                                    <button class="btn-collected">Mark Collected</button>
                                </div>
                            </div>
                        </div>

                        <!-- Claim Card 2 -->
                        <div class="claim-card">
                            <div class="claim-img-wrap">
                                <img
                                    class="claim-img"
                                    src="${pageContext.request.contextPath}/images/artisan_breads.jpg"
                                    alt="Assorted Bakery Items"
                                    onerror="this.src='https://placehold.co/128x128/fef9c3/92400e?text=Bakery'"
                                />
                            </div>
                            <div class="claim-body">
                                <div class="claim-header">
                                    <div>
                                        <h3 class="claim-title">Assorted Artisanal Breads</h3>
                                        <p class="claim-donor">Donor: Daily Grains Bakery</p>
                                    </div>
                                    <div>
                                        <p class="claim-timer-label">Expires In</p>
                                        <p class="claim-timer-value">00:52:10</p>
                                    </div>
                                </div>
                                <div class="claim-footer">
                                    <div class="claim-tags">
                                        <span class="claim-tag primary">Bakery</span>
                                        <span class="claim-tag muted">12 KG</span>
                                    </div>
                                    <button class="btn-collected">Mark Collected</button>
                                </div>
                            </div>
                        </div>

                    </c:otherwise>
                </c:choose>
            </div><!-- /claims-grid -->
        </div>

        <!-- ---- Claim History Section ---- -->
        <div>
            <div class="history-section-head">
                <h2 class="history-title">
                    <span class="material-symbols-outlined">history</span>
                    Claim History
                </h2>
                <button class="btn-view-all"
                        onclick="location.href='${pageContext.request.contextPath}/shelter/claims/history'">
                    View All Records
                </button>
            </div>

            <div class="history-table-wrap">
                <table class="data-table">
                    <thead>
                        <tr>
                            <th>Listing Item</th>
                            <th>Donor</th>
                            <th>Completed</th>
                            <th>Weight</th>
                            <th class="text-right">Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${not empty claimHistory}">
                                <c:forEach var="h" items="${claimHistory}">
                                    <tr>
                                        <td>
                                            <div class="item-cell">
                                                <div class="item-icon-wrap ${h.status eq 'CANCELLED' ? 'error-bg' : 'success-bg'}">
                                                    <span class="material-symbols-outlined">
                                                        ${h.status eq 'CANCELLED' ? 'error_outline' : 'inventory'}
                                                    </span>
                                                </div>
                                                <span class="item-name ${h.status eq 'CANCELLED' ? 'muted' : ''}">${h.itemName}</span>
                                            </div>
                                        </td>
                                        <td style="color: ${h.status eq 'CANCELLED' ? '#94a3b8' : '#475569'}; font-size:0.875rem;">
                                            ${h.donorName}
                                        </td>
                                        <td style="color: ${h.status eq 'CANCELLED' ? '#94a3b8' : '#475569'}; font-size:0.875rem;">
                                            ${h.completedDate}
                                        </td>
                                        <td style="color: ${h.status eq 'CANCELLED' ? '#94a3b8' : '#475569'};">
                                            ${h.weight} KG
                                        </td>
                                        <td class="text-right">
                                            <c:choose>
                                                <c:when test="${h.status eq 'SUCCESS'}">
                                                    <span class="status-badge success">
                                                        <span class="material-symbols-outlined">check_circle</span>
                                                        SUCCESS
                                                    </span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="status-badge cancelled">CANCELLED</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <%-- Static fallback rows --%>
                                <tr>
                                    <td>
                                        <div class="item-cell">
                                            <div class="item-icon-wrap success-bg">
                                                <span class="material-symbols-outlined">inventory</span>
                                            </div>
                                            <span class="item-name">Canned Goods Bundle (50ct)</span>
                                        </div>
                                    </td>
                                    <td style="color:#475569;">Local Mart Express</td>
                                    <td style="color:#475569; font-size:0.875rem;">Oct 24, 2024 &bull; 14:30</td>
                                    <td style="color:#475569;">18.5 KG</td>
                                    <td class="text-right">
                                        <span class="status-badge success">
                                            <span class="material-symbols-outlined">check_circle</span>
                                            SUCCESS
                                        </span>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <div class="item-cell">
                                            <div class="item-icon-wrap success-bg">
                                                <span class="material-symbols-outlined">restaurant</span>
                                            </div>
                                            <span class="item-name">Prepared Lunch Trays</span>
                                        </div>
                                    </td>
                                    <td style="color:#475569;">Skyline Catering</td>
                                    <td style="color:#475569; font-size:0.875rem;">Oct 23, 2024 &bull; 11:15</td>
                                    <td style="color:#475569;">42.0 KG</td>
                                    <td class="text-right">
                                        <span class="status-badge success">
                                            <span class="material-symbols-outlined">check_circle</span>
                                            SUCCESS
                                        </span>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <div class="item-cell">
                                            <div class="item-icon-wrap error-bg">
                                                <span class="material-symbols-outlined">error_outline</span>
                                            </div>
                                            <span class="item-name muted">Dairy Surplus Package</span>
                                        </div>
                                    </td>
                                    <td style="color:#94a3b8; font-size:0.875rem;">Fresh Dairy Co.</td>
                                    <td style="color:#94a3b8; font-size:0.875rem;">Oct 22, 2024 &bull; 09:00</td>
                                    <td style="color:#94a3b8;">10.0 KG</td>
                                    <td class="text-right">
                                        <span class="status-badge cancelled">CANCELLED</span>
                                    </td>
                                </tr>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>
        </div><!-- /history section -->

    </div><!-- /page-section -->

</div><!-- /main-content -->

<!-- ===================== FLOATING NOTIFICATION ===================== -->
<%-- Control visibility from controller: ${showNearbyAlert} --%>
<c:if test="${showNearbyAlert ne 'false'}">
<div class="floating-notifications" id="floatingAlerts">
    <div class="notif-toast" id="nearbyAlert">
        <div class="notif-toast-icon">
            <span class="material-symbols-outlined">distance</span>
        </div>
        <div style="flex:1;">
            <p class="notif-toast-title">New listing near you!</p>
            <p class="notif-toast-desc">
                <%-- Pull from controller: ${nearbyListing} --%>
                "${not empty nearbyListingTitle ? nearbyListingTitle : '15kg Fresh Fruit'}"
                available
                ${not empty nearbyDistance ? nearbyDistance : '0.8 miles'}
                away at ${not empty nearbyDonor ? nearbyDonor : 'Star Grocers'}.
            </p>
            <button class="notif-toast-action"
                    onclick="location.href='${pageContext.request.contextPath}/shelter/find?highlight=${nearbyListingId}'">
                Claim Now
            </button>
        </div>
        <button class="notif-toast-close" onclick="document.getElementById('nearbyAlert').remove()">
            <span class="material-symbols-outlined">close</span>
        </button>
    </div>
</div>
</c:if>

</body>
</html>
