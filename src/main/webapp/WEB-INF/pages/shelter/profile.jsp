<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>${settingsMode ? 'Settings' : 'Profile'} | Feedvine</title>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Inter:wght@400;500;600&display=swap" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&display=swap" rel="stylesheet"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/shelter_dashboard.css"/>
    <style>
        .profile-grid { display:grid; grid-template-columns:repeat(auto-fit, minmax(260px, 1fr)); gap:1rem; }
        .profile-panel { background:#fff; border:1px solid #f1f5f9; border-radius:.75rem; box-shadow:var(--shadow-card); padding:1.25rem; }
        .profile-label { color:#64748b; font-size:.75rem; font-weight:700; text-transform:uppercase; letter-spacing:.04em; margin-bottom:.25rem; }
        .profile-value { color:#121c2a; font-weight:700; line-height:1.4; }
        .profile-wide { grid-column:1 / -1; }
    </style>
</head>
<body>
<aside class="sidebar">
    <div class="sidebar-brand">Feedvine Portal</div>
    <nav class="sidebar-nav">
        <a href="${pageContext.request.contextPath}/shelter/dashboard" class="nav-link"><span class="material-symbols-outlined">dashboard</span><span>Dashboard</span></a>
        <a href="${pageContext.request.contextPath}/shelter/find" class="nav-link"><span class="material-symbols-outlined">search</span><span>Find Food</span></a>
        <a href="${pageContext.request.contextPath}/shelter/claims" class="nav-link"><span class="material-symbols-outlined">inventory_2</span><span>My Claims</span></a>
        <a href="${pageContext.request.contextPath}/shelter/profile" class="nav-link ${settingsMode ? '' : 'active'}"><span class="material-symbols-outlined">person</span><span>Profile</span></a>
        <a href="${pageContext.request.contextPath}/shelter/settings" class="nav-link ${settingsMode ? 'active' : ''}"><span class="material-symbols-outlined">settings</span><span>Settings</span></a>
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
            <h1 class="topbar-title">${settingsMode ? 'Settings' : 'Profile'}</h1>
            <p class="topbar-subtitle">${settingsMode ? 'Account details currently stored for your shelter.' : 'Shelter account information from the database.'}</p>
        </div>
    </header>

    <div class="page-section">
        <c:if test="${not empty dbError}"><div class="alert error">${dbError}</div></c:if>
        <div class="profile-grid">
            <div class="profile-panel"><p class="profile-label">Logged In User</p><p class="profile-value">${shelter.fullName}</p></div>
            <div class="profile-panel"><p class="profile-label">Shelter Name</p><p class="profile-value">${shelter.shelterName}</p></div>
            <div class="profile-panel"><p class="profile-label">Email</p><p class="profile-value">${shelter.email}</p></div>
            <div class="profile-panel"><p class="profile-label">Phone</p><p class="profile-value">${shelter.phone}</p></div>
            <div class="profile-panel"><p class="profile-label">City</p><p class="profile-value">${shelter.city}</p></div>
            <div class="profile-panel"><p class="profile-label">Shelter Type</p><p class="profile-value">${not empty shelter.shelterType ? shelter.shelterType : 'Not set'}</p></div>
            <div class="profile-panel"><p class="profile-label">Capacity</p><p class="profile-value">${not empty shelter.capacity ? shelter.capacity : 'Not set'}</p></div>
            <div class="profile-panel"><p class="profile-label">Meals Per Day</p><p class="profile-value">${not empty shelter.mealsPerDay ? shelter.mealsPerDay : 'Not set'}</p></div>
            <div class="profile-panel"><p class="profile-label">Operating Hours</p><p class="profile-value">${not empty shelter.operatingHours ? shelter.operatingHours : 'Not set'}</p></div>
            <div class="profile-panel"><p class="profile-label">Registration Number</p><p class="profile-value">${not empty shelter.regNumber ? shelter.regNumber : 'Not set'}</p></div>
            <div class="profile-panel profile-wide"><p class="profile-label">Address</p><p class="profile-value">${shelter.address}</p></div>
            <div class="profile-panel profile-wide"><p class="profile-label">Food Preferences</p><p class="profile-value">${not empty shelter.foodPreferences ? shelter.foodPreferences : 'Not set'}</p></div>
        </div>
    </div>
</div>
</body>
</html>
