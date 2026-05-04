<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Feedvine | Donor Dashboard</title>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Inter:wght@400;500;600&display=swap" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&display=swap" rel="stylesheet"/>

    <!-- External CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/donor_dashboard.css"/>
</head>
<body>

<!-- ===================== SIDEBAR ===================== -->
<aside class="sidebar">
    <div class="sidebar-brand">Feedvine Portal</div>

    <p class="sidebar-section-label">Donor Account</p>

    <nav class="sidebar-nav">
        <a href="${pageContext.request.contextPath}/donor/dashboard" class="nav-link active">
            <span class="material-symbols-outlined">grid_view</span>
            <span>Dashboard</span>
        </a>
        <a href="${pageContext.request.contextPath}/donor/donations" class="nav-link">
            <span class="material-symbols-outlined">volunteer_activism</span>
            <span>Donations</span>
        </a>
        <a href="${pageContext.request.contextPath}/donor/shelters" class="nav-link">
            <span class="material-symbols-outlined">home_health</span>
            <span>Shelters</span>
        </a>
        <a href="${pageContext.request.contextPath}/donor/logistics" class="nav-link">
            <span class="material-symbols-outlined">local_shipping</span>
            <span>Logistics</span>
        </a>
        <a href="${pageContext.request.contextPath}/donor/settings" class="nav-link">
            <span class="material-symbols-outlined">settings</span>
            <span>Settings</span>
        </a>
    </nav>

    <div class="sidebar-footer">
        <button class="btn-new-donation"
                onclick="location.href='${pageContext.request.contextPath}/donor/donations/new'">
            <span class="material-symbols-outlined">add_circle</span>
            New Donation
        </button>
        <a href="${pageContext.request.contextPath}/logout" class="nav-link nav-link-logout">
        <span class="material-symbols-outlined">logout</span>
        <span>Logout</span>
    </a>
    </div>
</aside>

<!-- ===================== MAIN WRAPPER ===================== -->
<div class="main-wrapper">

    <!-- Top App Bar -->
    <header class="topbar">
        <div>
            <!-- Greet donor by name from session/controller -->
            <h1 class="topbar-title">
                Welcome back, ${not empty donorName ? donorName : 'Sarah'}
            </h1>
        </div>
        <div class="topbar-right">
            <div class="topbar-user">
                <div class="topbar-user-info">
                    <p class="topbar-user-name">${not empty donorFullName ? donorFullName : 'Sarah Mitchell'}</p>
                    <p class="topbar-user-role">${not empty donorTier ? donorTier : 'Premium Donor'}</p>
                </div>
                <img
                    class="topbar-avatar"
                    src="${pageContext.request.contextPath}/images/donor_avatar.jpg"
                    alt="Donor Profile"
                    onerror="this.src='https://ui-avatars.com/api/?name=Sarah+Mitchell&background=006b30&color=fff'"
                />
            </div>
        </div>
    </header>

    <!-- ===================== PAGE CONTENT ===================== -->
    <div class="page-content">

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
                        <p class="bento-value">${not empty totalFoodSaved ? totalFoodSaved : '1,240'} kg</p>
                        <p class="bento-label">Total Food Saved</p>
                    </div>
                </div>

                <!-- Families Helped -->
                <div class="bento-card secondary-card">
                    <span class="material-symbols-outlined bento-icon">group</span>
                    <div>
                        <p class="bento-value">${not empty familiesHelped ? familiesHelped : '412'}</p>
                        <p class="bento-label">Families Helped</p>
                    </div>
                </div>

                <!-- Next Milestone -->
                <div class="bento-card milestone-card">
                    <div style="position:relative; z-index:1; height:100%; display:flex; flex-direction:column; justify-content:center;">
                        <p class="milestone-label">Next Milestone</p>
                        <p class="milestone-title">
                            ${not empty nextMilestone ? nextMilestone : 'Silver Badge Donor'}
                        </p>
                        <div class="milestone-progress-wrap">
                            <div class="milestone-progress-bar"
                                 style="width: ${not empty milestoneProgress ? milestoneProgress : '80'}%"></div>
                        </div>
                        <p class="milestone-progress-text">
                            ${not empty milestoneProgress ? milestoneProgress : '80'}% progress towards your next impact badge.
                        </p>
                    </div>
                    <img
                        class="milestone-bg-img"
                        src="${pageContext.request.contextPath}/images/fresh_vegetables.jpg"
                        alt="Impact background"
                        onerror="this.style.display='none'"
                    />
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
                    <span class="material-symbols-outlined" style="font-size:0.875rem;">arrow_forward</span>
                </button>
            </div>

            <div class="listings-grid">

                <c:choose>
                    <c:when test="${not empty activeListings}">
                        <c:forEach var="listing" items="${activeListings}">
                            <div class="listing-card">
                                <div class="listing-card-img-wrap">
                                    <img class="listing-card-img"
                                         src="${pageContext.request.contextPath}/images/listings/${listing.imageFile}"
                                         alt="${listing.title}"
                                         onerror="this.src='${pageContext.request.contextPath}/images/placeholder_food.jpg'"/>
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
                                                    ${listing.quantity} units
                                                </span>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                    <div class="listing-card-footer">
                                        <button class="btn-edit"
                                                onclick="location.href='${pageContext.request.contextPath}/donor/donations/edit?id=${listing.id}'">
                                            <span class="material-symbols-outlined">edit</span>
                                            Edit
                                        </button>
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
                        <%-- Static fallback cards --%>
                        <div class="listing-card">
                            <div class="listing-card-img-wrap">
                                <img class="listing-card-img"
                                     src="${pageContext.request.contextPath}/images/mixed_produce.jpg"
                                     alt="Mixed Fresh Produce"
                                     onerror="this.src='https://placehold.co/400x192/dcfce7/006b30?text=Fresh+Produce'"/>
                                <span class="listing-status-badge">Active</span>
                            </div>
                            <div class="listing-card-body">
                                <h3 class="listing-title">Mixed Fresh Produce</h3>
                                <div class="listing-meta">
                                    <span class="tag-perishable">Perishable</span>
                                    <span class="listing-expiry">
                                        <span class="material-symbols-outlined">schedule</span>
                                        Expires in 2d
                                    </span>
                                </div>
                                <div class="listing-card-footer">
                                    <button class="btn-edit">
                                        <span class="material-symbols-outlined">edit</span> Edit
                                    </button>
                                    <button class="btn-mark-claimed">Mark Claimed</button>
                                </div>
                            </div>
                        </div>

                        <div class="listing-card">
                            <div class="listing-card-img-wrap">
                                <img class="listing-card-img"
                                     src="${pageContext.request.contextPath}/images/canned_goods.jpg"
                                     alt="Bulk Canned Goods"
                                     onerror="this.src='https://placehold.co/400x192/f1f5f9/475569?text=Canned+Goods'"/>
                                <span class="listing-status-badge">Active</span>
                            </div>
                            <div class="listing-card-body">
                                <h3 class="listing-title">Bulk Canned Goods</h3>
                                <div class="listing-meta">
                                    <span class="tag-nonperishable">Non-Perishable</span>
                                    <span class="listing-expiry">
                                        <span class="material-symbols-outlined">inventory</span>
                                        45 units
                                    </span>
                                </div>
                                <div class="listing-card-footer">
                                    <button class="btn-edit">
                                        <span class="material-symbols-outlined">edit</span> Edit
                                    </button>
                                    <button class="btn-mark-claimed">Mark Claimed</button>
                                </div>
                            </div>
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
                        onclick="location.href='${pageContext.request.contextPath}/donor/donations/report'">
                    Download Report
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
                                            <p class="item-name">${d.itemName}</p>
                                            <p class="item-sub">${d.itemSubtitle}</p>
                                        </td>
                                        <td style="color:#475569;">${d.shelterName}</td>
                                        <td style="color:#475569;">${d.date}</td>
                                        <td style="color:#475569; font-weight:600;">${d.weight} kg</td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${d.status eq 'COMPLETED'}">
                                                    <span class="status-completed">
                                                        <span class="status-dot-green"></span>
                                                        Completed
                                                    </span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="status-transit">
                                                        <span class="status-dot-orange"></span>
                                                        In Transit
                                                    </span>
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
                                        <p class="item-name">Artisan Bakery Goods</p>
                                        <p class="item-sub">Pastries, Sourdough</p>
                                    </td>
                                    <td style="color:#475569;">Downtown Hope Center</td>
                                    <td style="color:#475569;">Oct 24, 2024</td>
                                    <td style="color:#475569; font-weight:600;">12 kg</td>
                                    <td>
                                        <span class="status-completed">
                                            <span class="status-dot-green"></span>
                                            Completed
                                        </span>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <p class="item-name">Dairy &amp; Eggs Bundle</p>
                                        <p class="item-sub">Milk, Greek Yogurt</p>
                                    </td>
                                    <td style="color:#475569;">Sunshine Family Home</td>
                                    <td style="color:#475569;">Oct 21, 2024</td>
                                    <td style="color:#475569; font-weight:600;">8.5 kg</td>
                                    <td>
                                        <span class="status-completed">
                                            <span class="status-dot-green"></span>
                                            Completed
                                        </span>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <p class="item-name">Summer Fruit Crate</p>
                                        <p class="item-sub">Peaches, Berries</p>
                                    </td>
                                    <td style="color:#475569;">Grace Street Pantry</td>
                                    <td style="color:#475569;">Oct 18, 2024</td>
                                    <td style="color:#475569; font-weight:600;">15 kg</td>
                                    <td>
                                        <span class="status-transit">
                                            <span class="status-dot-orange"></span>
                                            In Transit
                                        </span>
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
