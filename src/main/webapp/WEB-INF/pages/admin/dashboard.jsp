<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Feedvine Admin Portal</title>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Inter:wght@400;500;600&display=swap" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&display=swap" rel="stylesheet"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin_dashboard.css"/>
</head>
<body>
<aside class="sidebar">
    <div class="sidebar-brand">
        <h1>Feedvine Portal</h1>
        <p>Nurturing Growth</p>
    </div>
    <nav class="sidebar-nav">
        <a href="${pageContext.request.contextPath}/admin/dashboard" class="nav-link active"><span class="material-symbols-outlined">grid_view</span><span>Dashboard</span></a>
        <a href="${pageContext.request.contextPath}/admin/users" class="nav-link"><span class="material-symbols-outlined">group</span><span>Users</span></a>
        <a href="${pageContext.request.contextPath}/admin/analytics" class="nav-link"><span class="material-symbols-outlined">analytics</span><span>Analytics</span></a>
    </nav>
    <div class="sidebar-cta">
        <a href="${pageContext.request.contextPath}/logout" class="nav-link nav-link-logout"><span class="material-symbols-outlined">logout</span><span>Logout</span></a>
    </div>
</aside>

<header class="topbar">
    <div>
        <h2 class="topbar-title">Platform Overview</h2>
    </div>
    <div class="topbar-right">
        <div class="topbar-user">
            <div class="topbar-user-info">
                <p class="topbar-user-name">${not empty sessionScope.adminName ? sessionScope.adminName : 'Portal Admin'}</p>
                <p class="topbar-user-role">Administrator</p>
            </div>
            <img class="topbar-avatar" src="${pageContext.request.contextPath}/images/admin_avatar.jpg" alt="Admin Profile"
                 onerror="this.src='https://ui-avatars.com/api/?name=Portal+Admin&background=006b30&color=fff'"/>
        </div>
    </div>
</header>

<main class="main-content">
    <c:if test="${not empty dbError}">
        <div class="alert error">${dbError}</div>
    </c:if>

    <div class="stats-grid">
        <div class="stat-card">
            <div>
                <p class="stat-label">Total Users</p>
                <h3 class="stat-value">${totalUsers}</h3>
                <div class="stat-trend"><span class="material-symbols-outlined">groups</span><span>${donorCount} donors, ${shelterCount} shelters</span></div>
            </div>
            <div class="stat-icon-wrap green"><span class="material-symbols-outlined">groups</span></div>
        </div>
        <div class="stat-card">
            <div>
                <p class="stat-label">Active Listings</p>
                <h3 class="stat-value">${activeListings}</h3>
                <div class="stat-trend"><span class="material-symbols-outlined">restaurant</span><span>Available right now</span></div>
            </div>
            <div class="stat-icon-wrap orange"><span class="material-symbols-outlined">fastfood</span></div>
        </div>
        <div class="stat-card">
            <div>
                <p class="stat-label">Completed Claims</p>
                <h3 class="stat-value">${completedClaims}</h3>
                <div class="stat-trend"><span class="material-symbols-outlined">scale</span><span>${totalCompletedKg} kg completed</span></div>
            </div>
            <div class="stat-icon-wrap sand"><span class="material-symbols-outlined">volunteer_activism</span></div>
        </div>
    </div>

    <div class="middle-row">
        <div class="section-card">
            <div class="section-card-header">
                <h4 class="section-card-title">Recent Users</h4>
                <button class="btn-view-all" onclick="location.href='${pageContext.request.contextPath}/admin/users'">Manage Users<span class="material-symbols-outlined">arrow_forward</span></button>
            </div>
            <div style="overflow-x:auto;">
                <table class="data-table">
                    <thead><tr><th>User</th><th>Role</th><th>City</th><th>Joined</th></tr></thead>
                    <tbody>
                    <c:choose>
                        <c:when test="${not empty recentUsers}">
                            <c:forEach var="u" items="${recentUsers}">
                                <tr>
                                    <td><div class="entity-cell"><div class="entity-icon ${u.role eq 'Shelter' ? 'shelter-type' : 'donor-type'}"><span class="material-symbols-outlined">${u.role eq 'Shelter' ? 'home_health' : 'restaurant'}</span></div><span class="entity-name">${u.displayName}</span></div></td>
                                    <td><span class="badge ${u.role eq 'Shelter' ? 'badge-shelter' : 'badge-donor'}">${u.role}</span></td>
                                    <td class="date-cell">${u.city}</td>
                                    <td class="date-cell">${u.formattedCreatedAt}</td>
                                </tr>
                            </c:forEach>
                        </c:when>
                        <c:otherwise><tr><td colspan="4" class="empty-table-cell">No users found.</td></tr></c:otherwise>
                    </c:choose>
                    </tbody>
                </table>
            </div>
        </div>

        <div class="map-card">
            <h4 class="section-card-title" style="margin-bottom:1rem;">Users By City</h4>
            <div class="metric-list">
                <c:choose>
                    <c:when test="${not empty cityStats}">
                        <c:forEach var="city" items="${cityStats}">
                            <div class="metric-row"><span>${city.label}</span><strong>${city.count}</strong></div>
                        </c:forEach>
                    </c:when>
                    <c:otherwise><p class="date-cell">No city data yet.</p></c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>

    <div class="bottom-row">
        <div class="section-card">
            <div class="section-card-header">
                <h4 class="section-card-title">Recent Donations</h4>
            </div>
            <div style="overflow-x:auto;">
                <table class="data-table">
                    <thead><tr><th>Donation</th><th>Donor</th><th>Quantity</th><th>Status</th></tr></thead>
                    <tbody>
                    <c:choose>
                        <c:when test="${not empty recentDonations}">
                            <c:forEach var="d" items="${recentDonations}">
                                <tr>
                                    <td><span class="entity-name">${d.title}</span><br/><span class="date-cell">${d.category}</span></td>
                                    <td class="date-cell">${d.donorName}</td>
                                    <td class="date-cell">${d.quantity} ${d.quantityUnit}</td>
                                    <td><span class="badge badge-shelter">${d.status}</span></td>
                                </tr>
                            </c:forEach>
                        </c:when>
                        <c:otherwise><tr><td colspan="4" class="empty-table-cell">No donations found.</td></tr></c:otherwise>
                    </c:choose>
                    </tbody>
                </table>
            </div>
        </div>

        <div class="section-card">
            <div class="section-card-header">
                <h4 class="section-card-title">Donation Categories</h4>
                <button class="btn-view-all" onclick="location.href='${pageContext.request.contextPath}/admin/analytics'">Analytics<span class="material-symbols-outlined">arrow_forward</span></button>
            </div>
            <div class="section-card-body">
                <div class="metric-list">
                    <c:choose>
                        <c:when test="${not empty categoryStats}">
                            <c:forEach var="cat" items="${categoryStats}">
                                <div class="metric-row"><span>${cat.label}</span><strong>${cat.count}</strong></div>
                            </c:forEach>
                        </c:when>
                        <c:otherwise><p class="date-cell">No category data yet.</p></c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>
</main>
</body>
</html>
