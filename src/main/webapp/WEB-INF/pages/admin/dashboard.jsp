<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Feedvine Admin Portal</title>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Inter:wght@400;500;600&display=swap" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&display=swap" rel="stylesheet"/>

    <!-- External CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin_dashboard.css"/>
</head>
<body>

<!-- ===================== SIDEBAR ===================== -->
<aside class="sidebar">
    <div class="sidebar-brand">
        <h1>Feedvine Portal</h1>
        <p>Nurturing Growth</p>
    </div>

    <nav class="sidebar-nav">
        <a href="${pageContext.request.contextPath}/admin/dashboard" class="nav-link active">
            <span class="material-symbols-outlined">grid_view</span>
            <span>Dashboard</span>
        </a>
        <a href="${pageContext.request.contextPath}/admin/users" class="nav-link">
            <span class="material-symbols-outlined">group</span>
            <span>Users</span>
        </a>
        <a href="${pageContext.request.contextPath}/admin/analytics" class="nav-link">
            <span class="material-symbols-outlined">analytics</span>
            <span>Analytics</span>
        </a>
        <a href="${pageContext.request.contextPath}/admin/reports" class="nav-link">
            <span class="material-symbols-outlined">report</span>
            <span>Reports</span>
        </a>
        <a href="${pageContext.request.contextPath}/admin/settings" class="nav-link">
            <span class="material-symbols-outlined">settings</span>
            <span>Settings</span>
        </a>
    </nav>

    <div class="sidebar-cta">
        <button class="btn-new-donation" onclick="location.href='${pageContext.request.contextPath}/admin/donations/new'">
            <span class="material-symbols-outlined">add_circle</span>
            <span>New Donation</span>
        </button>
          <a href="${pageContext.request.contextPath}/logout" class="nav-link nav-link-logout">
        <span class="material-symbols-outlined">logout</span>
        <span>Logout</span>
    </a>
    </div>
</aside>

<!-- ===================== TOP BAR ===================== -->
<header class="topbar">
    <div>
        <h2 class="topbar-title">Platform Overview</h2>
    </div>
    <div class="topbar-right">
        <div class="notif-wrapper">
            <span class="material-symbols-outlined">notifications</span>
            <span class="notif-badge"></span>
        </div>
        <div class="topbar-divider"></div>
        <div class="topbar-user">
            <div class="topbar-user-info">
                <!-- In a real app, pull admin name from session:
                     <%=session.getAttribute("adminName")%> -->
                <p class="topbar-user-name">Portal Admin</p>
                <p class="topbar-user-role">Super Administrator</p>
            </div>
            <img
                class="topbar-avatar"
                src="${pageContext.request.contextPath}/images/admin_avatar.jpg"
                alt="Admin Profile"
                onerror="this.src='https://ui-avatars.com/api/?name=Portal+Admin&background=006b30&color=fff'"
            />
        </div>
    </div>
</header>

<!-- ===================== MAIN CONTENT ===================== -->
<main class="main-content">

    <!-- ---- Stats Grid ---- -->
    <div class="stats-grid">

        <!-- Total Users -->
        <div class="stat-card">
            <div>
                <p class="stat-label">Total Users</p>
                <!-- Bind from controller: ${totalUsers} -->
                <h3 class="stat-value">${not empty totalUsers ? totalUsers : '12,482'}</h3>
                <div class="stat-trend">
                    <span class="material-symbols-outlined">trending_up</span>
                    <span>${not empty usersGrowth ? usersGrowth : '+14.2%'}</span>
                </div>
            </div>
            <div class="stat-icon-wrap green">
                <span class="material-symbols-outlined">groups</span>
            </div>
        </div>

        <!-- Active Listings -->
        <div class="stat-card">
            <div>
                <p class="stat-label">Active Listings</p>
                <h3 class="stat-value">${not empty activeListings ? activeListings : '3,105'}</h3>
                <div class="stat-trend">
                    <span class="material-symbols-outlined">trending_up</span>
                    <span>${not empty listingsGrowth ? listingsGrowth : '+8.7%'}</span>
                </div>
            </div>
            <div class="stat-icon-wrap orange">
                <span class="material-symbols-outlined">fastfood</span>
            </div>
        </div>

        <!-- Completed Claims -->
        <div class="stat-card">
            <div>
                <p class="stat-label">Completed Claims</p>
                <h3 class="stat-value">${not empty completedClaims ? completedClaims : '8,924'}</h3>
                <div class="stat-trend">
                    <span class="material-symbols-outlined">trending_up</span>
                    <span>${not empty claimsGrowth ? claimsGrowth : '+22.5%'}</span>
                </div>
            </div>
            <div class="stat-icon-wrap sand">
                <span class="material-symbols-outlined">volunteer_activism</span>
            </div>
        </div>

    </div><!-- /stats-grid -->

    <!-- ---- Middle Row ---- -->
    <div class="middle-row">

        <!-- Pending Verifications Table -->
        <div class="section-card">
            <div class="section-card-header">
                <h4 class="section-card-title">Pending Verifications</h4>
                <button class="btn-view-all"
                        onclick="location.href='${pageContext.request.contextPath}/admin/verifications'">
                    View All
                    <span class="material-symbols-outlined">arrow_forward</span>
                </button>
            </div>

            <div style="overflow-x:auto;">
                <table class="data-table">
                    <thead>
                        <tr>
                            <th>Entity</th>
                            <th>Type</th>
                            <th>Date</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%-- Dynamic rows: iterate over pendingVerifications list from controller --%>
                        <c:choose>
                            <c:when test="${not empty pendingVerifications}">
                                <c:forEach var="v" items="${pendingVerifications}">
                                    <tr>
                                        <td>
                                            <div class="entity-cell">
                                                <div class="entity-icon ${v.type eq 'Shelter' ? 'shelter-type' : 'donor-type'}">
                                                    <span class="material-symbols-outlined">
                                                        <c:choose>
                                                            <c:when test="${v.type eq 'Shelter'}">home_health</c:when>
                                                            <c:otherwise>restaurant</c:otherwise>
                                                        </c:choose>
                                                    </span>
                                                </div>
                                                <span class="entity-name">${v.name}</span>
                                            </div>
                                        </td>
                                        <td>
                                            <span class="badge ${v.type eq 'Shelter' ? 'badge-shelter' : 'badge-donor'}">
                                                ${v.type}
                                            </span>
                                        </td>
                                        <td class="date-cell">${v.submittedDate}</td>
                                        <td>
                                            <button class="btn-review"
                                                    onclick="location.href='${pageContext.request.contextPath}/admin/verifications/review?id=${v.id}'">
                                                Review
                                            </button>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <%-- Fallback static rows for UI preview --%>
                                <tr>
                                    <td>
                                        <div class="entity-cell">
                                            <div class="entity-icon shelter-type">
                                                <span class="material-symbols-outlined">home_health</span>
                                            </div>
                                            <span class="entity-name">Kathmandu Shelter Hub</span>
                                        </div>
                                    </td>
                                    <td><span class="badge badge-shelter">Shelter</span></td>
                                    <td class="date-cell">Oct 24, 2024</td>
                                    <td><button class="btn-review">Review</button></td>
                                </tr>
                                <tr>
                                    <td>
                                        <div class="entity-cell">
                                            <div class="entity-icon donor-type">
                                                <span class="material-symbols-outlined">restaurant</span>
                                            </div>
                                            <span class="entity-name">Everest Bakery</span>
                                        </div>
                                    </td>
                                    <td><span class="badge badge-donor">Donor</span></td>
                                    <td class="date-cell">Oct 23, 2024</td>
                                    <td><button class="btn-review">Review</button></td>
                                </tr>
                                <tr>
                                    <td>
                                        <div class="entity-cell">
                                            <div class="entity-icon shelter-type">
                                                <span class="material-symbols-outlined">home_health</span>
                                            </div>
                                            <span class="entity-name">Patan Community Kitchen</span>
                                        </div>
                                    </td>
                                    <td><span class="badge badge-shelter">Shelter</span></td>
                                    <td class="date-cell">Oct 22, 2024</td>
                                    <td><button class="btn-review">Review</button></td>
                                </tr>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>
        </div><!-- /verifications card -->

        <!-- Regional Activity Map -->
        <div class="map-card">
            <h4 class="section-card-title" style="margin-bottom:1rem;">Regional Activity</h4>

            <div class="map-container" style="min-height:200px;">
                <img src="${pageContext.request.contextPath}/images/kathmandu_map.png"
                     alt="Regional Map"
                     onerror="this.style.display='none'"/>
                <div class="map-badge">
                    <p class="map-badge-label">Live Pulse</p>
                    <div class="map-badge-status">
                        <span class="map-pulse"></span>
                        <span class="map-badge-text">Active Nodes</span>
                    </div>
                </div>
            </div>

            <div class="map-stats">
                <div class="map-stat-item">
                    <p>Kathmandu</p>
                    <p>${not empty ktmCount ? ktmCount : '1,240'}</p>
                </div>
                <div class="map-stat-item">
                    <p>Lalitpur</p>
                    <p>${not empty lalitpurCount ? lalitpurCount : '842'}</p>
                </div>
            </div>
        </div>

    </div><!-- /middle-row -->

    <!-- ---- Bottom Row ---- -->
    <div class="bottom-row">

        <!-- Manage Reports -->
        <div class="section-card">
            <div class="section-card-header">
                <h4 class="section-card-title">Manage Reports</h4>
            </div>
            <div class="section-card-body">

                <c:choose>
                    <c:when test="${not empty activeReports}">
                        <c:forEach var="r" items="${activeReports}">
                            <div class="report-item ${r.priority eq 'HIGH' ? 'high-priority' : 'medium-priority'}">
                                <div class="report-icon ${r.priority eq 'HIGH' ? 'error-icon' : 'warning-icon'}">
                                    <span class="material-symbols-outlined">
                                        ${r.priority eq 'HIGH' ? 'priority_high' : 'error_outline'}
                                    </span>
                                </div>
                                <div class="report-body">
                                    <div class="report-header">
                                        <h5 class="report-title">${r.title}</h5>
                                        <span class="priority-badge ${r.priority eq 'HIGH' ? 'high' : 'medium'}">
                                            ${r.priority}
                                        </span>
                                    </div>
                                    <p class="report-desc">${r.description}</p>
                                    <div class="report-actions">
                                        <button class="btn-action ${r.priority eq 'HIGH' ? 'error' : 'secondary'}"
                                                onclick="location.href='${pageContext.request.contextPath}/admin/reports/action?id=${r.id}'">
                                            ${r.priority eq 'HIGH' ? 'Take Action' : 'Resolve'}
                                        </button>
                                        <c:if test="${r.priority eq 'HIGH'}">
                                            <button class="btn-dismiss">Dismiss</button>
                                        </c:if>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <!-- Static fallback -->
                        <div class="report-item high-priority">
                            <div class="report-icon error-icon">
                                <span class="material-symbols-outlined">priority_high</span>
                            </div>
                            <div class="report-body">
                                <div class="report-header">
                                    <h5 class="report-title">Food Quality Alert</h5>
                                    <span class="priority-badge high">High Priority</span>
                                </div>
                                <p class="report-desc">Shelter ID #82 reported spoilage in a bulk grain delivery. Immediate inspection required.</p>
                                <div class="report-actions">
                                    <button class="btn-action error">Take Action</button>
                                    <button class="btn-dismiss">Dismiss</button>
                                </div>
                            </div>
                        </div>

                        <div class="report-item medium-priority">
                            <div class="report-icon warning-icon">
                                <span class="material-symbols-outlined">error_outline</span>
                            </div>
                            <div class="report-body">
                                <div class="report-header">
                                    <h5 class="report-title">Pickup Delay Reported</h5>
                                    <span class="priority-badge medium">Medium</span>
                                </div>
                                <p class="report-desc">Donor ID #44 reported logistics partner delayed pickup by 4+ hours.</p>
                                <div class="report-actions">
                                    <button class="btn-action secondary">Resolve</button>
                                </div>
                            </div>
                        </div>
                    </c:otherwise>
                </c:choose>

            </div>
        </div><!-- /reports card -->

        <!-- Insights / Quick View -->
        <div>
            <div class="insights-grid">

                <!-- Impact Goal -->
                <div class="impact-goal-card">
                    <span class="material-symbols-outlined impact-bg-icon">auto_awesome</span>
                    <h5 class="impact-goal-title">Impact Goal</h5>
                    <div>
                        <p class="impact-goal-value">${not empty impactGoalPct ? impactGoalPct : '92'}%</p>
                        <p class="impact-goal-sub">of monthly goal achieved</p>
                    </div>
                    <div class="impact-progress-bar-wrap">
                        <div class="impact-progress-bar"
                             style="width: ${not empty impactGoalPct ? impactGoalPct : '92'}%"></div>
                    </div>
                </div>

                <!-- Quick Stats -->
                <div class="quick-stats-card">
                    <h5 class="quick-stats-title">Quick Stats</h5>
                    <div class="quick-stats-list">
                        <div class="quick-stat-row">
                            <div class="quick-stat-label">
                                <span class="dot dot-green"></span>
                                <span>Verification Rate</span>
                            </div>
                            <span class="quick-stat-value">${not empty verificationRate ? verificationRate : '98.2%'}</span>
                        </div>
                        <div class="quick-stat-row">
                            <div class="quick-stat-label">
                                <span class="dot dot-orange"></span>
                                <span>Response Time</span>
                            </div>
                            <span class="quick-stat-value">${not empty avgResponseTime ? avgResponseTime : '4.2h'}</span>
                        </div>
                        <div class="quick-stat-row">
                            <div class="quick-stat-label">
                                <span class="dot dot-sand"></span>
                                <span>Route Efficiency</span>
                            </div>
                            <span class="quick-stat-value">${not empty routeEfficiency ? routeEfficiency : '87.5%'}</span>
                        </div>
                    </div>
                </div>

                <!-- AI Engine Banner -->
                <div class="ai-engine-card"
                     onclick="location.href='${pageContext.request.contextPath}/admin/ai-engine'">
                    <div class="ai-engine-left">
                        <div class="ai-engine-icon">
                            <span class="material-symbols-outlined">psychology</span>
                        </div>
                        <div>
                            <h5 class="ai-engine-title">Predictive Allocation Engine</h5>
                            <p class="ai-engine-desc">
                                AI is suggesting
                                ${not empty aiRouteSuggestions ? aiRouteSuggestions : '14'}
                                new optimal routes for tonight's pickups.
                            </p>
                        </div>
                    </div>
                    <span class="material-symbols-outlined ai-engine-chevron">chevron_right</span>
                </div>

            </div><!-- /insights-grid -->
        </div>

    </div><!-- /bottom-row -->

</main>

<!-- ===================== FOOTER ===================== -->
<footer class="footer">
    <div class="footer-grid">
        <div>
            <p class="footer-brand-name">Feedvine</p>
            <p class="footer-brand-desc">Efficient food logistics for a sustainable community future.</p>
        </div>
        <div class="footer-col">
            <h4 class="footer-col-title">Platform</h4>
            <ul>
                <li><a href="#">Mission</a></li>
                <li><a href="#">Logistics</a></li>
                <li><a href="#">FAQ</a></li>
            </ul>
        </div>
        <div class="footer-col">
            <h4 class="footer-col-title">Legal</h4>
            <ul>
                <li><a href="#">Privacy Policy</a></li>
                <li><a href="#">Terms of Service</a></li>
            </ul>
        </div>
        <div class="footer-col">
            <h4 class="footer-col-title">Support</h4>
            <ul>
                <li><a href="#">Contact Us</a></li>
                <li><a href="#">Help Center</a></li>
            </ul>
        </div>
    </div>
    <div class="footer-bottom">
        <p>&copy; 2024 Feedvine Platform. All Rights Reserved. Contact: Kathmandu, Nepal.</p>
    </div>
</footer>

</body>
</html>
