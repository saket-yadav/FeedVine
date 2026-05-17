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
        <a href="${pageContext.request.contextPath}/shelter/dashboard" class="nav-link active">
            <span class="material-symbols-outlined">dashboard</span>
            <span>Dashboard</span>
        </a>
        <a href="${pageContext.request.contextPath}/shelter/find" class="nav-link">
            <span class="material-symbols-outlined">search</span>
            <span>Find Food</span>
        </a>
        <a href="${pageContext.request.contextPath}/shelter/claims" class="nav-link">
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
            <p class="sidebar-user-name">${not empty shelterUserName ? shelterUserName : sessionScope.userName}</p>
            <p class="sidebar-user-role">${not empty shelterName ? shelterName : 'Registered Shelter'}</p>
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
            <p class="topbar-subtitle">
                Managing ${activeClaimsCount} active claims today
            </p>
        </div>

        <div class="topbar-right">
            <div style="position:relative;">
                <button class="notif-btn" title="Notifications">
                    <span class="material-symbols-outlined">notifications</span>
                    <c:if test="${unreadNotificationCount gt 0}">
                        <span class="notif-badge"></span>
                    </c:if>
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
        <c:if test="${not empty dbError}">
            <div class="alert error">${dbError}</div>
        </c:if>
        <c:if test="${not empty sessionScope.flashSuccess}">
            <div class="alert success">${sessionScope.flashSuccess}</div>
            <c:remove var="flashSuccess" scope="session"/>
        </c:if>
        <c:if test="${not empty sessionScope.flashError}">
            <div class="alert error">${sessionScope.flashError}</div>
            <c:remove var="flashError" scope="session"/>
        </c:if>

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
                                        src="${pageContext.request.contextPath}/images/claims/${not empty claim.imageFile ? claim.imageFile : 'placeholder_food.jpg'}"
                                        alt="${claim.title}"
                                        onerror="this.src='${pageContext.request.contextPath}/images/placeholder_food.jpg'"
                                    />
                                </div>
                                <div class="claim-body">
                                    <div class="claim-header">
                                        <div>
                                            <h3 class="claim-title">${claim.title}</h3>
                                            <p class="claim-donor">Donor: ${claim.donorName}</p>
                                            <p class="claim-donor">Pickup: ${claim.pickupAddress}</p>
                                        </div>
                                        <div>
                                            <p class="claim-timer-label">Expires In</p>
                                            <p class="claim-timer-value">${claim.expiresIn}</p>
                                        </div>
                                    </div>
                                    <div class="claim-footer">
                                        <div class="claim-tags">
                                            <span class="claim-tag primary">${claim.category}</span>
                                            <span class="claim-tag muted">${claim.quantityLabel}</span>
                                        </div>
                                        <form method="post" action="${pageContext.request.contextPath}/shelter/claims/collect">
                                            <input type="hidden" name="id" value="${claim.donationId}"/>
                                            <button class="btn-collected" type="submit">Mark Collected</button>
                                        </form>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <div class="empty-state">
                            <span class="material-symbols-outlined">inventory_2</span>
                            <p>No active claims right now.</p>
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
                                                <span class="item-name ${h.status eq 'CANCELLED' ? 'muted' : ''}">${h.title}</span>
                                            </div>
                                        </td>
                                        <td style="color: ${h.status eq 'CANCELLED' ? '#94a3b8' : '#475569'}; font-size:0.875rem;">
                                            ${h.donorName}
                                        </td>
                                        <td style="color: ${h.status eq 'CANCELLED' ? '#94a3b8' : '#475569'}; font-size:0.875rem;">
                                            ${h.completedDate}
                                        </td>
                                        <td style="color: ${h.status eq 'CANCELLED' ? '#94a3b8' : '#475569'};">
                                            ${h.quantityLabel}
                                        </td>
                                        <td class="text-right">
                                            <c:choose>
                                                <c:when test="${h.successful}">
                                                    <span class="status-badge success">
                                                        <span class="material-symbols-outlined">check_circle</span>
                                                        COMPLETED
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
                                <tr>
                                    <td colspan="5" class="empty-table-cell">No completed claims yet.</td>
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
<c:if test="${showNearbyAlert}">
<div class="floating-notifications" id="floatingAlerts">
    <div class="notif-toast" id="nearbyAlert">
        <div class="notif-toast-icon">
            <span class="material-symbols-outlined">distance</span>
        </div>
        <div style="flex:1;">
            <p class="notif-toast-title">New listing near you!</p>
            <p class="notif-toast-desc">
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
