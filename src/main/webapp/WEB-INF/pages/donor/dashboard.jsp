<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Feedvine | Donor Dashboard</title>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Inter:wght@400;500;600&display=swap" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&display=swap" rel="stylesheet"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/donor_dashboard.css"/>
</head>
<body>

<!-- ===================== SIDEBAR ===================== -->
<aside class="sidebar">
    <div class="sidebar-brand">Feedvine Portal</div>
    <p class="sidebar-section-label">Donor Account</p>
    <nav class="sidebar-nav">
        <a href="${pageContext.request.contextPath}/donor/dashboard" class="nav-link active">
            <span class="material-symbols-outlined">grid_view</span><span>Dashboard</span>
        </a>
        <a href="${pageContext.request.contextPath}/donor/donations" class="nav-link">
            <span class="material-symbols-outlined">volunteer_activism</span><span>Donations</span>
        </a>
        <a href="${pageContext.request.contextPath}/donor/shelters" class="nav-link">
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

<!-- ===================== MAIN WRAPPER ===================== -->
<div class="main-wrapper">

    <!-- Top App Bar -->
    <header class="topbar">
        <div>
            <h1 class="topbar-title">Welcome back, ${donorName}</h1>
        </div>
        <div class="topbar-right">
            <div class="topbar-user">
                <div class="topbar-user-info">
                    <p class="topbar-user-name">${donorFullName}</p>
                    <p class="topbar-user-role">${donorTier}</p>
                </div>
                <img class="topbar-avatar"
                     src="${pageContext.request.contextPath}/images/donor_avatar.jpg"
                     alt="Donor Profile"
                     onerror="this.src='https://ui-avatars.com/api/?name=${donorFullName}&background=006b30&color=fff'"/>
            </div>
        </div>
    </header>

    <!-- ===================== PAGE CONTENT ===================== -->
    <div class="page-content">

        <!-- DB error banner -->
        <c:if test="${not empty dbError}">
        <div style="background:#fef2f2;border:1px solid #fecaca;color:#dc2626;border-radius:.6rem;
                    padding:.75rem 1rem;margin-bottom:1.5rem;font-size:.9rem;">
            ${dbError}
        </div>
        </c:if>

        <!-- ---- Section: My Impact ---- -->
        <section>
            <div class="section-header">
                <div>
                    <h2 class="section-title">My Impact</h2>
                    <p class="section-subtitle">Your contributions to the community this year.</p>
                </div>
            </div>

            <div class="bento-grid">

                <!-- Total Food Saved -->
                <div class="bento-card primary-card">
                    <span class="material-symbols-outlined bento-icon">eco</span>
                    <div>
                        <p class="bento-value">${totalFoodSaved} kg</p>
                        <p class="bento-label">Total Food Saved</p>
                    </div>
                </div>

                <!-- Families Helped -->
                <div class="bento-card secondary-card">
                    <span class="material-symbols-outlined bento-icon">group</span>
                    <div>
                        <p class="bento-value">${familiesHelped}</p>
                        <p class="bento-label">Families Helped</p>
                    </div>
                </div>

                <!-- Next Milestone -->
                <div class="bento-card milestone-card">
                    <div style="position:relative;z-index:1;height:100%;display:flex;flex-direction:column;justify-content:center;">
                        <p class="milestone-label">Next Milestone</p>
                        <p class="milestone-title">${nextMilestone}</p>
                        <div class="milestone-progress-wrap">
                            <div class="milestone-progress-bar"
                                 style="width:${milestoneProgress}%"></div>
                        </div>
                        <p class="milestone-progress-text">
                            ${milestoneProgress}% progress towards your next impact badge.
                        </p>
                    </div>
                    <img class="milestone-bg-img"
                         src="${pageContext.request.contextPath}/images/fresh_vegetables.jpg"
                         alt="Impact background"
                         onerror="this.style.display='none'"/>
                </div>

            </div><!-- /bento-grid -->
        </section>

        <!-- ---- Section: Active Listings ---- -->
        <section>
            <div class="section-header">
                <h2 class="section-title">Active Listings</h2>
                <button class="btn-view-all"
                        onclick="location.href='${pageContext.request.contextPath}/donor/donations'">
                    View All
                    <span class="material-symbols-outlined" style="font-size:.875rem;">arrow_forward</span>
                </button>
            </div>

            <div class="listings-grid">

                <c:choose>
                    <c:when test="${not empty activeListings}">
                        <c:forEach var="listing" items="${activeListings}" end="3">
                            <div class="listing-card">
                                <div class="listing-card-img-wrap">
                                    <img class="listing-card-img"
                                         src="${pageContext.request.contextPath}/images/listings/${not empty listing.imageFile ? listing.imageFile : 'placeholder.jpg'}"
                                         alt="${listing.title}"
                                         onerror="this.src='https://placehold.co/400x192/dcfce7/006b30?text=${listing.category}'"/>
                                    <span class="listing-status-badge">Active</span>
                                </div>
                                <div class="listing-card-body">
                                    <h3 class="listing-title">${listing.title}</h3>
                                    <div class="listing-meta">
                                        <c:choose>
                                            <c:when test="${listing.perishable}">
                                                <span class="tag-perishable">Perishable</span>
                                                <span class="listing-expiry">
                                                    <span class="material-symbols-outlined">schedule</span>
                                                    Expires in ${listing.expiresIn}
                                                </span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="tag-nonperishable">Non-Perishable</span>
                                                <span class="listing-expiry">
                                                    <span class="material-symbols-outlined">inventory</span>
                                                    ${listing.quantity} ${listing.quantityUnit}
                                                </span>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                    <div class="listing-card-footer">
                                        <button class="btn-mark-claimed"
                                                onclick="location.href='${pageContext.request.contextPath}/donor/donations/claim?id=${listing.id}'">
                                            Mark Claimed
                                        </button>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <!-- Empty state -->
                        <div style="grid-column:1/-1; text-align:center; padding:3rem 1rem; color:#94a3b8;">
                            <span class="material-symbols-outlined" style="font-size:3rem; display:block; margin-bottom:.5rem;">inventory_2</span>
                            <p style="font-weight:600; color:#475569;">No active listings</p>
                            <p style="font-size:.875rem;">Post a donation to see it here.</p>
                        </div>
                    </c:otherwise>
                </c:choose>

                <!-- CTA: Post New Donation -->
                <div class="listing-cta-card"
                     onclick="location.href='${pageContext.request.contextPath}/donor/donations/new'">
                    <div class="cta-icon-wrap">
                        <span class="material-symbols-outlined">add</span>
                    </div>
                    <h3 class="cta-title">Post New Donation</h3>
                    <p class="cta-desc">Have excess food? Share it with local shelters in minutes.</p>
                </div>

            </div><!-- /listings-grid -->
        </section>

        <!-- ---- Section: Recent Donation History ---- -->
        <section>
            <div class="history-header">
                <h2 class="section-title">Recent Donation History</h2>
                <button class="btn-download"
                        onclick="location.href='${pageContext.request.contextPath}/donor/donations'">
                    View All Donations
                </button>
            </div>

            <div class="history-table-wrap">
                <table class="data-table">
                    <thead>
                        <tr>
                            <th>Item Description</th>
                            <th>Shelter / Recipient</th>
                            <th>Date</th>
                            <th>Weight</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${not empty donationHistory}">
                                <c:forEach var="d" items="${donationHistory}">
                                    <tr>
                                        <td>
                                            <p class="item-name">${d.title}</p>
                                            <p class="item-sub">${not empty d.category ? d.category : ''}</p>
                                        </td>
                                        <td style="color:#475569;">
                                            ${not empty d.shelterName ? d.shelterName : '—'}
                                        </td>
                                        <td style="color:#475569;">${d.formattedDate}</td>
                                        <td style="color:#475569; font-weight:600;">
                                            ${d.quantity} ${d.quantityUnit}
                                        </td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${d.status eq 'COMPLETED'}">
                                                    <span class="status-completed">
                                                        <span class="status-dot-green"></span>Completed
                                                    </span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="status-transit">
                                                        <span class="status-dot-orange"></span>Claimed
                                                    </span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <tr>
                                    <td colspan="5" style="text-align:center; color:#94a3b8; padding:2rem;">
                                        No completed donations yet. Start donating to see your history here.
                                    </td>
                                </tr>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>
        </section>

    </div><!-- /page-content -->

    <!-- ===================== FOOTER ===================== -->
    <footer class="footer">
        <div class="footer-grid">
            <div>
                <p class="footer-brand-name">Feedvine</p>
                <p class="footer-brand-desc">Empowering communities through efficient, localized food redistribution systems. Nurturing growth, one donation at a time.</p>
            </div>
            <div class="footer-col">
                <h4 class="footer-col-title">Platform</h4>
                <ul>
                    <li><a href="#">Mission</a></li>
                    <li><a href="#">Impact Report</a></li>
                    <li><a href="#">Safety Guidelines</a></li>
                </ul>
            </div>
            <div class="footer-col">
                <h4 class="footer-col-title">Legal</h4>
                <ul>
                    <li><a href="#">Privacy Policy</a></li>
                    <li><a href="#">Terms of Service</a></li>
                    <li><a href="#">Cookie Policy</a></li>
                </ul>
            </div>
            <div class="footer-col">
                <h4 class="footer-col-title">Support</h4>
                <ul>
                    <li><a href="#">Contact Us</a></li>
                    <li><a href="#">FAQ</a></li>
                    <li><a href="#">Knowledge Base</a></li>
                </ul>
            </div>
        </div>
        <div class="footer-bottom">
            &copy; 2024 Feedvine Platform. All Rights Reserved. Contact: Kathmandu, Nepal.
        </div>
    </footer>

</div><!-- /main-wrapper -->

</body>
</html>
