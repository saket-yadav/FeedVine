<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Admin Users | Feedvine</title>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Inter:wght@400;500;600&display=swap" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&display=swap" rel="stylesheet"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin_dashboard.css"/>
</head>
<body>
<aside class="sidebar">
    <div class="sidebar-brand"><h1>Feedvine Portal</h1><p>Nurturing Growth</p></div>
    <nav class="sidebar-nav">
        <a href="${pageContext.request.contextPath}/admin/dashboard" class="nav-link"><span class="material-symbols-outlined">grid_view</span><span>Dashboard</span></a>
        <a href="${pageContext.request.contextPath}/admin/users" class="nav-link active"><span class="material-symbols-outlined">group</span><span>Users</span></a>
        <a href="${pageContext.request.contextPath}/admin/analytics" class="nav-link"><span class="material-symbols-outlined">analytics</span><span>Analytics</span></a>
    </nav>
    <div class="sidebar-cta"><a href="${pageContext.request.contextPath}/logout" class="nav-link nav-link-logout"><span class="material-symbols-outlined">logout</span><span>Logout</span></a></div>
</aside>

<header class="topbar">
    <div><h2 class="topbar-title">Users</h2></div>
    <div class="topbar-user"><div class="topbar-user-info"><p class="topbar-user-name">${sessionScope.adminName}</p><p class="topbar-user-role">Administrator</p></div></div>
</header>

<main class="main-content">
    <c:if test="${not empty dbError}"><div class="alert error">${dbError}</div></c:if>
    <c:if test="${not empty sessionScope.flashSuccess}">
        <div class="alert success">${sessionScope.flashSuccess}</div>
        <c:remove var="flashSuccess" scope="session"/>
    </c:if>
    <c:if test="${not empty sessionScope.flashError}">
        <div class="alert error">${sessionScope.flashError}</div>
        <c:remove var="flashError" scope="session"/>
    </c:if>

    <div class="section-card">
        <div class="section-card-header users-header">
            <h4 class="section-card-title">All Donors And Shelters</h4>
            <form class="admin-filter-form" method="get" action="${pageContext.request.contextPath}/admin/users">
                <input class="admin-search" type="search" name="q" value="${q}" placeholder="Search users"/>
                <select class="admin-select" name="sort">
                    <option value="name_asc" ${sort eq 'name_asc' ? 'selected' : ''}>Name A-Z</option>
                    <option value="name_desc" ${sort eq 'name_desc' ? 'selected' : ''}>Name Z-A</option>
                    <option value="newest" ${sort eq 'newest' ? 'selected' : ''}>Newest</option>
                    <option value="city" ${sort eq 'city' ? 'selected' : ''}>City</option>
                    <option value="role" ${sort eq 'role' ? 'selected' : ''}>Role</option>
                </select>
                <button class="btn-action secondary" type="submit">Apply</button>
            </form>
        </div>
        <div style="overflow-x:auto;">
            <table class="data-table">
                <thead><tr><th>Name</th><th>Role</th><th>Email</th><th>Phone</th><th>City</th><th>Joined</th><th>Action</th></tr></thead>
                <tbody>
                <c:choose>
                    <c:when test="${not empty users}">
                        <c:forEach var="u" items="${users}">
                            <tr>
                                <td><div class="entity-cell"><div class="entity-icon ${u.role eq 'Shelter' ? 'shelter-type' : 'donor-type'}"><span class="material-symbols-outlined">${u.role eq 'Shelter' ? 'home_health' : 'restaurant'}</span></div><div><span class="entity-name">${u.displayName}</span><br/><span class="date-cell">${u.name}</span></div></div></td>
                                <td><span class="badge ${u.role eq 'Shelter' ? 'badge-shelter' : 'badge-donor'}">${u.role}</span></td>
                                <td class="date-cell">${u.email}</td>
                                <td class="date-cell">${u.phone}</td>
                                <td class="date-cell">${u.city}</td>
                                <td class="date-cell">${u.formattedCreatedAt}</td>
                                <td>
                                    <form method="post" action="${pageContext.request.contextPath}/admin/users" onsubmit="return confirm('Delete this ${u.role}? This cannot be undone.');">
                                        <input type="hidden" name="action" value="delete"/>
                                        <input type="hidden" name="role" value="${u.role}"/>
                                        <input type="hidden" name="id" value="${u.id}"/>
                                        <button class="btn-danger" type="submit">Delete</button>
                                    </form>
                                </td>
                            </tr>
                        </c:forEach>
                    </c:when>
                    <c:otherwise><tr><td colspan="7" class="empty-table-cell">No matching users found.</td></tr></c:otherwise>
                </c:choose>
                </tbody>
            </table>
        </div>
    </div>
</main>
</body>
</html>
