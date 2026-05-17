<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Feedvine | My Donations</title>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Inter:wght@400;500;600&display=swap" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&display=swap" rel="stylesheet"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/donor_dashboard.css"/>
    <style>
        /* ── Donations page extras ── */
        .page-header-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 1.75rem;
            flex-wrap: wrap;
            gap: 1rem;
        }
        .filter-tabs {
            display: flex;
            gap: .4rem;
            flex-wrap: wrap;
        }
        .filter-tab {
            padding: .4rem 1.1rem;
            border-radius: 99px;
            border: 1.5px solid #e2e8f0;
            background: #fff;
            font-size: .82rem;
            font-weight: 600;
            color: #64748b;
            cursor: pointer;
            transition: all .15s;
        }
        .filter-tab.active,
        .filter-tab:hover {
            background: #006b30;
            color: #fff;
            border-color: #006b30;
        }
        .donations-table-wrap {
            background: #fff;
            border-radius: 1rem;
            box-shadow: 0 1px 8px rgba(0,0,0,.06);
            overflow: hidden;
        }
        .donations-table-wrap .data-table thead th { background: #f8fafc; }

        .badge {
            display: inline-flex;
            align-items: center;
            gap: .3rem;
            padding: .25rem .7rem;
            border-radius: 99px;
            font-size: .78rem;
            font-weight: 700;
        }
        .badge-active      { background:#dcfce7; color:#166534; }
        .badge-claimed     { background:#fef3c7; color:#92400e; }
        .badge-completed   { background:#e0f2fe; color:#075985; }
        .badge-cancelled   { background:#f1f5f9; color:#64748b; }

        .dot { width:7px; height:7px; border-radius:50%; display:inline-block; }
        .dot-green  { background:#16a34a; }
        .dot-amber  { background:#d97706; }
        .dot-blue   { background:#0284c7; }
        .dot-gray   { background:#94a3b8; }

        .btn-action {
            padding:.3rem .75rem;
            border-radius:.4rem;
            font-size:.78rem;
            font-weight:600;
            border:none;
            cursor:pointer;
            transition:background .15s;
        }
        .btn-action-mark {
            background:#dcfce7; color:#166534;
        }
        .btn-action-mark:hover { background:#bbf7d0; }
        .btn-action-cancel {
            background:#fef2f2; color:#dc2626;
        }
        .btn-action-cancel:hover { background:#fecaca; }

        .empty-state {
            text-align:center;
            padding:4rem 1rem;
            color:#94a3b8;
        }
        .empty-state .material-symbols-outlined {
            font-size:3.5rem;
            margin-bottom:.75rem;
            display:block;
        }
        .alert-success {
            background:#f0fdf4;
            border:1px solid #bbf7d0;
            color:#166534;
            border-radius:.6rem;
            padding:.75rem 1rem;
            margin-bottom:1.5rem;
            font-size:.9rem;
            display:flex;
            align-items:center;
            gap:.5rem;
        }
        .category-tag {
            font-size:.75rem;
            color:#64748b;
            background:#f1f5f9;
            border-radius:4px;
            padding:.1rem .45rem;
        }
    </style>
</head>
<body>

<!-- ===================== SIDEBAR ===================== -->
<aside class="sidebar">
    <div class="sidebar-brand">Feedvine Portal</div>
    <p class="sidebar-section-label">Donor Account</p>
    <nav class="sidebar-nav">
        <a href="${pageContext.request.contextPath}/donor/dashboard" class="nav-link">
            <span class="material-symbols-outlined">grid_view</span><span>Dashboard</span>
        </a>
        <a href="${pageContext.request.contextPath}/donor/donations" class="nav-link active">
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

<!-- ===================== MAIN ===================== -->
<div class="main-wrapper">
    <header class="topbar">
        <div>
            <h1 class="topbar-title">My Donations</h1>
        </div>
        <div class="topbar-right">
            <div class="topbar-user">
                <div class="topbar-user-info">
                    <p class="topbar-user-name">${sessionScope.userName}</p>
                    <p class="topbar-user-role">Donor</p>
                </div>
                <img class="topbar-avatar"
                     src="${pageContext.request.contextPath}/images/donor_avatar.jpg"
                     alt="Avatar"
                     onerror="this.src='https://ui-avatars.com/api/?name=${sessionScope.userName}&background=006b30&color=fff'"/>
            </div>
        </div>
    </header>

    <div class="page-content">

        <!-- Success message -->
        <c:if test="${not empty successMessage}">
        <div class="alert-success">
            <span class="material-symbols-outlined" style="font-size:1.1rem;">check_circle</span>
            ${successMessage}
        </div>
        </c:if>

        <div class="page-header-row">
            <div>
                <h2 class="section-title">All Donations</h2>
                <p class="section-subtitle">Manage and track all your food donations.</p>
            </div>
            <div style="display:flex; gap:.75rem; align-items:center; flex-wrap:wrap;">
                <!-- Filter tabs (JS-powered) -->
                <div class="filter-tabs">
                    <button class="filter-tab active" onclick="filterTable('ALL', this)">All</button>
                    <button class="filter-tab" onclick="filterTable('ACTIVE', this)">Active</button>
                    <button class="filter-tab" onclick="filterTable('CLAIMED', this)">Claimed</button>
                    <button class="filter-tab" onclick="filterTable('COMPLETED', this)">Completed</button>
                    <button class="filter-tab" onclick="filterTable('CANCELLED', this)">Cancelled</button>
                </div>
                <button class="btn-new-donation" style="font-size:.85rem; padding:.5rem 1.2rem;"
                        onclick="location.href='${pageContext.request.contextPath}/donor/donations/new'">
                    <span class="material-symbols-outlined" style="font-size:1rem;">add</span>
                    New Donation
                </button>
            </div>
        </div>

        <div class="donations-table-wrap">
            <c:choose>
                <c:when test="${not empty donations}">
                <table class="data-table" id="donationsTable">
                    <thead>
                        <tr>
                            <th>Title</th>
                            <th>Category</th>
                            <th>Quantity</th>
                            <th>Type</th>
                            <th>Expires / Posted</th>
                            <th>Shelter</th>
                            <th>Status</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="d" items="${donations}">
                        <tr data-status="${d.status}">
                            <td>
                                <p class="item-name">${d.title}</p>
                                <p class="item-sub">${d.description}</p>
                            </td>
                            <td>
                                <span class="category-tag">
                                    ${not empty d.category ? d.category : '—'}
                                </span>
                            </td>
                            <td style="color:#475569; font-weight:600;">
                                ${d.quantity} ${d.quantityUnit}
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${d.perishable}">
                                        <span class="tag-perishable">Perishable</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="tag-nonperishable">Non-Perishable</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td style="color:#475569;">
                                <c:choose>
                                    <c:when test="${d.perishable && not empty d.expiresIn}">
                                        <span style="color:#dc2626; font-weight:600;">${d.expiresIn}</span>
                                    </c:when>
                                    <c:otherwise>${d.formattedDate}</c:otherwise>
                                </c:choose>
                            </td>
                            <td style="color:#475569;">
                                ${not empty d.shelterName ? d.shelterName : '—'}
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${d.status eq 'ACTIVE'}">
                                        <span class="badge badge-active">
                                            <span class="dot dot-green"></span>Active
                                        </span>
                                    </c:when>
                                    <c:when test="${d.status eq 'CLAIMED'}">
                                        <span class="badge badge-claimed">
                                            <span class="dot dot-amber"></span>Claimed
                                        </span>
                                    </c:when>
                                    <c:when test="${d.status eq 'COMPLETED'}">
                                        <span class="badge badge-completed">
                                            <span class="dot dot-blue"></span>Completed
                                        </span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge badge-cancelled">
                                            <span class="dot dot-gray"></span>Cancelled
                                        </span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <c:if test="${d.status eq 'ACTIVE'}">
                                    <button class="btn-action btn-action-mark"
                                            onclick="location.href='${pageContext.request.contextPath}/donor/donations/claim?id=${d.id}'">
                                        Mark Claimed
                                    </button>
                                </c:if>
                                <c:if test="${d.status eq 'CLAIMED'}">
                                    <button class="btn-action btn-action-mark" style="background:#e0f2fe;color:#075985;"
                                            onclick="location.href='${pageContext.request.contextPath}/donor/donations/complete?id=${d.id}'">
                                        Complete
                                    </button>
                                </c:if>
                                <c:if test="${d.status eq 'ACTIVE' || d.status eq 'CLAIMED'}">
                                    &nbsp;
                                </c:if>
                            </td>
                        </tr>
                        </c:forEach>
                    </tbody>
                </table>
                </c:when>
                <c:otherwise>
                    <div class="empty-state">
                        <span class="material-symbols-outlined">volunteer_activism</span>
                        <p style="font-weight:600; color:#475569; margin:.5rem 0 .25rem;">No donations yet</p>
                        <p style="font-size:.875rem;">Post your first donation to start making an impact.</p>
                        <button class="btn-new-donation" style="margin-top:1.25rem; display:inline-flex;"
                                onclick="location.href='${pageContext.request.contextPath}/donor/donations/new'">
                            <span class="material-symbols-outlined">add_circle</span>
                            Post New Donation
                        </button>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>

    </div><!-- /page-content -->

    <footer class="footer">
        <div class="footer-bottom">&copy; 2024 Feedvine Platform. All Rights Reserved.</div>
    </footer>
</div>

<script>
function filterTable(status, btn) {
    document.querySelectorAll('.filter-tab').forEach(t => t.classList.remove('active'));
    btn.classList.add('active');
    const rows = document.querySelectorAll('#donationsTable tbody tr');
    rows.forEach(row => {
        row.style.display = (status === 'ALL' || row.dataset.status === status) ? '' : 'none';
    });
}
</script>
</body>
</html>
