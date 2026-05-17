<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Feedvine | Shelters</title>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Inter:wght@400;500;600&display=swap" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&display=swap" rel="stylesheet"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/donor_dashboard.css"/>
    <style>
        .shelters-toolbar {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 1rem;
            flex-wrap: wrap;
            margin-bottom: 1.5rem;
        }
        .shelter-filters {
            display: flex;
            align-items: center;
            gap: .75rem;
            flex-wrap: wrap;
        }
        .search-box, .sort-select {
            height: 42px;
            border: 1px solid #e2e8f0;
            border-radius: .5rem;
            background: #fff;
            color: #334155;
            font-family: var(--font-body);
            font-size: .875rem;
        }
        .search-box {
            min-width: 280px;
            padding: 0 .9rem;
        }
        .sort-select {
            padding: 0 .75rem;
            min-width: 190px;
        }
        .btn-filter {
            height: 42px;
            border: none;
            border-radius: .5rem;
            background: var(--color-primary);
            color: #fff;
            display: inline-flex;
            align-items: center;
            gap: .4rem;
            padding: 0 1rem;
            font-weight: 700;
            cursor: pointer;
        }
        .btn-clear {
            height: 42px;
            border: 1px solid #e2e8f0;
            border-radius: .5rem;
            background: #fff;
            color: #475569;
            display: inline-flex;
            align-items: center;
            padding: 0 1rem;
            font-weight: 600;
        }
        .shelter-count {
            color: #64748b;
            font-size: .875rem;
            font-weight: 600;
        }
        .shelters-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(310px, 1fr));
            gap: 1.25rem;
        }
        .shelter-card {
            background: #fff;
            border: 1px solid #f1f5f9;
            border-radius: .5rem;
            box-shadow: var(--shadow-card);
            padding: 1.35rem;
            display: flex;
            flex-direction: column;
            gap: 1rem;
        }
        .shelter-card-head {
            display: flex;
            align-items: flex-start;
            gap: .85rem;
        }
        .shelter-icon {
            width: 42px;
            height: 42px;
            border-radius: .5rem;
            background: #dcfce7;
            color: #166534;
            display: flex;
            align-items: center;
            justify-content: center;
            flex: 0 0 42px;
        }
        .shelter-title {
            font-family: var(--font-display);
            font-size: 1.1rem;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: .2rem;
        }
        .shelter-type {
            color: #64748b;
            font-size: .82rem;
            font-weight: 600;
        }
        .shelter-meta {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: .65rem;
        }
        .meta-item {
            background: #f8fafc;
            border-radius: .45rem;
            padding: .7rem;
        }
        .meta-label {
            color: #94a3b8;
            display: block;
            font-size: .7rem;
            font-weight: 700;
            letter-spacing: .04em;
            text-transform: uppercase;
            margin-bottom: .2rem;
        }
        .meta-value {
            color: #334155;
            font-size: .86rem;
            font-weight: 600;
            overflow-wrap: anywhere;
        }
        .meta-full { grid-column: 1 / -1; }
        .shelter-actions {
            display: flex;
            gap: .6rem;
            flex-wrap: wrap;
            padding-top: .85rem;
            border-top: 1px solid #f1f5f9;
        }
        .contact-link {
            display: inline-flex;
            align-items: center;
            gap: .35rem;
            color: var(--color-primary);
            font-size: .82rem;
            font-weight: 700;
        }
        .contact-link .material-symbols-outlined { font-size: 1rem; }
        .empty-state {
            background: #fff;
            border-radius: .75rem;
            border: 1px solid #f1f5f9;
            text-align: center;
            padding: 4rem 1rem;
            color: #94a3b8;
        }
        .alert-error {
            background:#fef2f2;
            border:1px solid #fecaca;
            color:#dc2626;
            border-radius:.6rem;
            padding:.75rem 1rem;
            margin-bottom:1.5rem;
            font-size:.9rem;
        }
        @media (max-width: 640px) {
            .search-box, .sort-select, .btn-filter, .btn-clear {
                width: 100%;
            }
            .shelter-filters {
                width: 100%;
            }
        }
    </style>
</head>
<body>

<aside class="sidebar">
    <div class="sidebar-brand">Feedvine Portal</div>
    <p class="sidebar-section-label">Donor Account</p>
    <nav class="sidebar-nav">
        <a href="${pageContext.request.contextPath}/donor/dashboard" class="nav-link">
            <span class="material-symbols-outlined">grid_view</span><span>Dashboard</span>
        </a>
        <a href="${pageContext.request.contextPath}/donor/donations" class="nav-link">
            <span class="material-symbols-outlined">volunteer_activism</span><span>Donations</span>
        </a>
        <a href="${pageContext.request.contextPath}/donor/shelters" class="nav-link active">
            <span class="material-symbols-outlined">home_health</span><span>Shelters</span>
        </a>
        <a href="${pageContext.request.contextPath}/donor/logistics" class="nav-link">
            <span class="material-symbols-outlined">local_shipping</span><span>Logistics</span>
        </a>
        <a href="${pageContext.request.contextPath}/donor/settings" class="nav-link">
            <span class="material-symbols-outlined">settings</span><span>Settings</span>
        </a>
    </nav>
    <div class="sidebar-footer">
        <button class="btn-new-donation"
                onclick="location.href='${pageContext.request.contextPath}/donor/donations/new'">
            <span class="material-symbols-outlined">add_circle</span>New Donation
        </button>
        <a href="${pageContext.request.contextPath}/logout" class="nav-link nav-link-logout">
            <span class="material-symbols-outlined">logout</span><span>Logout</span>
        </a>
    </div>
</aside>

<div class="main-wrapper">
    <header class="topbar">
        <div>
            <h1 class="topbar-title">Shelters</h1>
        </div>
        <div class="topbar-right">
            <div class="topbar-user">
                <div class="topbar-user-info">
                    <p class="topbar-user-name"><c:out value="${donorFullName}"/></p>
                    <p class="topbar-user-role">Donor</p>
                </div>
                <img class="topbar-avatar"
                     src="${pageContext.request.contextPath}/images/donor_avatar.jpg"
                     alt="Avatar"
                     onerror="this.src='https://ui-avatars.com/api/?name=${donorFullName}&background=006b30&color=fff'"/>
            </div>
        </div>
    </header>

    <div class="page-content">
        <section>
            <div class="section-header" style="margin-bottom:1rem;">
                <div>
                    <h2 class="section-title">Registered Shelters</h2>
                    <p class="section-subtitle">Browse current shelter partners from the database.</p>
                </div>
            </div>

            <c:if test="${not empty dbError}">
                <div class="alert-error">${dbError}</div>
            </c:if>

            <div class="shelters-toolbar">
                <form class="shelter-filters" method="get" action="${pageContext.request.contextPath}/donor/shelters">
                    <input class="search-box" type="search" name="search" value="${search}"
                           placeholder="Search by name, city, type, address, food needs"/>
                    <select class="sort-select" name="sort">
                        <option value="name" ${sort eq 'name' ? 'selected' : ''}>Sort by name</option>
                        <option value="city" ${sort eq 'city' ? 'selected' : ''}>Sort by city</option>
                        <option value="type" ${sort eq 'type' ? 'selected' : ''}>Sort by type</option>
                        <option value="capacity_desc" ${sort eq 'capacity_desc' ? 'selected' : ''}>Largest capacity</option>
                        <option value="meals_desc" ${sort eq 'meals_desc' ? 'selected' : ''}>Most meals per day</option>
                    </select>
                    <button class="btn-filter" type="submit">
                        <span class="material-symbols-outlined" style="font-size:1rem;">search</span>
                        Apply
                    </button>
                    <a class="btn-clear" href="${pageContext.request.contextPath}/donor/shelters">Clear</a>
                </form>
                <span class="shelter-count"><c:out value="${shelterCount}"/> shelters found</span>
            </div>

            <c:choose>
                <c:when test="${not empty shelters}">
                    <div class="shelters-grid">
                        <c:forEach var="s" items="${shelters}">
                            <article class="shelter-card">
                                <div class="shelter-card-head">
                                    <div class="shelter-icon">
                                        <span class="material-symbols-outlined">home_health</span>
                                    </div>
                                    <div>
                                        <h3 class="shelter-title"><c:out value="${not empty s.shelterName ? s.shelterName : s.fullName}"/></h3>
                                        <p class="shelter-type"><c:out value="${not empty s.shelterType ? s.shelterType : 'Community shelter'}"/></p>
                                    </div>
                                </div>

                                <div class="shelter-meta">
                                    <div class="meta-item">
                                        <span class="meta-label">City</span>
                                        <span class="meta-value"><c:out value="${not empty s.city ? s.city : 'Not set'}"/></span>
                                    </div>
                                    <div class="meta-item">
                                        <span class="meta-label">Capacity</span>
                                        <span class="meta-value"><c:out value="${not empty s.capacity ? s.capacity : 'Not set'}"/></span>
                                    </div>
                                    <div class="meta-item">
                                        <span class="meta-label">Meals / Day</span>
                                        <span class="meta-value"><c:out value="${not empty s.mealsPerDay ? s.mealsPerDay : 'Not set'}"/></span>
                                    </div>
                                    <div class="meta-item">
                                        <span class="meta-label">Hours</span>
                                        <span class="meta-value"><c:out value="${not empty s.operatingHours ? s.operatingHours : 'Not set'}"/></span>
                                    </div>
                                    <div class="meta-item meta-full">
                                        <span class="meta-label">Address</span>
                                        <span class="meta-value"><c:out value="${not empty s.address ? s.address : 'Not set'}"/></span>
                                    </div>
                                    <div class="meta-item meta-full">
                                        <span class="meta-label">Food Preferences</span>
                                        <span class="meta-value"><c:out value="${not empty s.foodPreferences ? s.foodPreferences : 'Not specified'}"/></span>
                                    </div>
                                </div>

                                <div class="shelter-actions">
                                    <c:if test="${not empty s.email}">
                                        <a class="contact-link" href="mailto:${s.email}">
                                            <span class="material-symbols-outlined">mail</span><c:out value="${s.email}"/>
                                        </a>
                                    </c:if>
                                    <c:if test="${not empty s.phone}">
                                        <a class="contact-link" href="tel:${s.phone}">
                                            <span class="material-symbols-outlined">call</span><c:out value="${s.phone}"/>
                                        </a>
                                    </c:if>
                                </div>
                            </article>
                        </c:forEach>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="empty-state">
                        <span class="material-symbols-outlined" style="font-size:3.5rem; display:block; margin-bottom:.75rem;">home_health</span>
                        <p style="font-weight:700; color:#475569; margin:.5rem 0 .25rem;">No shelters found</p>
                        <p style="font-size:.875rem;">Try a different search or clear the filters.</p>
                    </div>
                </c:otherwise>
            </c:choose>
        </section>
    </div>

    <footer class="footer">
        <div class="footer-bottom">&copy; 2024 Feedvine Platform. All Rights Reserved.</div>
    </footer>
</div>

</body>
</html>
