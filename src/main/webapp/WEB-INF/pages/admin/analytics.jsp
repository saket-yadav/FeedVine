<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Admin Analytics | Feedvine</title>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Inter:wght@400;500;600&display=swap" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&display=swap" rel="stylesheet"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin_dashboard.css"/>
</head>
<body>
<aside class="sidebar">
    <div class="sidebar-brand"><h1>Feedvine Portal</h1><p>Nurturing Growth</p></div>
    <nav class="sidebar-nav">
        <a href="${pageContext.request.contextPath}/admin/dashboard" class="nav-link"><span class="material-symbols-outlined">grid_view</span><span>Dashboard</span></a>
        <a href="${pageContext.request.contextPath}/admin/users" class="nav-link"><span class="material-symbols-outlined">group</span><span>Users</span></a>
        <a href="${pageContext.request.contextPath}/admin/analytics" class="nav-link active"><span class="material-symbols-outlined">analytics</span><span>Analytics</span></a>
    </nav>
    <div class="sidebar-cta"><a href="${pageContext.request.contextPath}/logout" class="nav-link nav-link-logout"><span class="material-symbols-outlined">logout</span><span>Logout</span></a></div>
</aside>

<header class="topbar">
    <div><h2 class="topbar-title">Analytics</h2></div>
    <div class="topbar-user"><div class="topbar-user-info"><p class="topbar-user-name">${sessionScope.adminName}</p><p class="topbar-user-role">Administrator</p></div></div>
</header>

<main class="main-content">
    <c:if test="${not empty dbError}"><div class="alert error">${dbError}</div></c:if>

    <div class="stats-grid">
        <div class="stat-card"><div><p class="stat-label">Donors</p><h3 class="stat-value">${donorCount}</h3></div><div class="stat-icon-wrap green"><span class="material-symbols-outlined">restaurant</span></div></div>
        <div class="stat-card"><div><p class="stat-label">Shelters</p><h3 class="stat-value">${shelterCount}</h3></div><div class="stat-icon-wrap orange"><span class="material-symbols-outlined">home_health</span></div></div>
        <div class="stat-card"><div><p class="stat-label">Food Saved</p><h3 class="stat-value">${totalCompletedKg}</h3><div class="stat-trend"><span>kg completed</span></div></div><div class="stat-icon-wrap sand"><span class="material-symbols-outlined">scale</span></div></div>
    </div>

    <div class="analytics-grid">
        <div class="section-card">
            <div class="section-card-header"><h4 class="section-card-title">Donation Status</h4></div>
            <div class="section-card-body"><div class="metric-list">
                <c:forEach var="s" items="${statusStats}"><div class="metric-row"><span>${s.label}</span><strong>${s.count}</strong></div></c:forEach>
                <c:if test="${empty statusStats}"><p class="date-cell">No donation status data.</p></c:if>
            </div></div>
        </div>
        <div class="section-card">
            <div class="section-card-header"><h4 class="section-card-title">Donations By Category</h4></div>
            <div class="section-card-body"><div class="metric-list">
                <c:forEach var="c" items="${categoryStats}"><div class="metric-row"><span>${c.label}</span><strong>${c.count}</strong></div></c:forEach>
                <c:if test="${empty categoryStats}"><p class="date-cell">No category data.</p></c:if>
            </div></div>
        </div>
        <div class="section-card">
            <div class="section-card-header"><h4 class="section-card-title">Completed Kg By Category</h4></div>
            <div class="section-card-body"><div class="metric-list">
                <c:forEach var="kg" items="${completedKgByCategory}"><div class="metric-row"><span>${kg.label}</span><strong>${kg.amountLabel} kg</strong></div></c:forEach>
                <c:if test="${empty completedKgByCategory}"><p class="date-cell">No completed kg data.</p></c:if>
            </div></div>
        </div>
        <div class="section-card">
            <div class="section-card-header"><h4 class="section-card-title">Users By City</h4></div>
            <div class="section-card-body"><div class="metric-list">
                <c:forEach var="city" items="${cityStats}"><div class="metric-row"><span>${city.label}</span><strong>${city.count}</strong></div></c:forEach>
                <c:if test="${empty cityStats}"><p class="date-cell">No city data.</p></c:if>
            </div></div>
        </div>
    </div>
</main>
</body>
</html>
