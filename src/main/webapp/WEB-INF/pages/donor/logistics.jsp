<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Feedvine | Logistics</title>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Inter:wght@400;500;600&display=swap" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&display=swap" rel="stylesheet"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/donor_dashboard.css"/>
    <style>
        .logistics-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(340px, 1fr));
            gap: 1.25rem;
        }
        .logistics-card {
            background: #fff;
            border-radius: 1rem;
            box-shadow: 0 1px 8px rgba(0,0,0,.06);
            padding: 1.5rem;
            border-left: 4px solid #e2e8f0;
            transition: box-shadow .2s;
        }
        .logistics-card:hover { box-shadow: 0 4px 20px rgba(0,0,0,.1); }
        .logistics-card.status-pending   { border-left-color: #f59e0b; }
        .logistics-card.status-assigned  { border-left-color: #3b82f6; }
        .logistics-card.status-picked_up { border-left-color: #8b5cf6; }
        .logistics-card.status-delivered { border-left-color: #22c55e; }
        .logistics-card.status-failed    { border-left-color: #ef4444; }

        .logistics-card-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 1rem;
        }
        .logistics-donation-title {
            font-weight: 700;
            color: #0f172a;
            font-size: 1rem;
            margin: 0 0 .2rem;
        }
        .logistics-shelter {
            font-size: .82rem;
            color: #64748b;
        }

        .status-chip {
            display: inline-flex;
            align-items: center;
            gap: .3rem;
            padding: .25rem .75rem;
            border-radius: 99px;
            font-size: .75rem;
            font-weight: 700;
            white-space: nowrap;
        }
        .chip-pending   { background:#fef3c7; color:#92400e; }
        .chip-assigned  { background:#dbeafe; color:#1d4ed8; }
        .chip-picked_up { background:#ede9fe; color:#6d28d9; }
        .chip-delivered { background:#dcfce7; color:#166534; }
        .chip-failed    { background:#fef2f2; color:#dc2626; }

        .logistics-detail {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: .5rem .75rem;
            margin-top: .75rem;
        }
        .detail-item {
            display: flex;
            flex-direction: column;
            gap: .15rem;
        }
        .detail-label {
            font-size: .72rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: .05em;
            color: #94a3b8;
        }
        .detail-value {
            font-size: .875rem;
            color: #334155;
            font-weight: 500;
        }
        .detail-value.na { color: #cbd5e1; }

        .detail-full { grid-column: 1 / -1; }

        /* stepper track */
        .progress-track {
            display: flex;
            align-items: center;
            margin: 1.25rem 0 0;
            gap: 0;
        }
        .track-step {
            display: flex;
            flex-direction: column;
            align-items: center;
            flex: 1;
            position: relative;
        }
        .track-dot {
            width: 24px;
            height: 24px;
            border-radius: 50%;
            background: #e2e8f0;
            border: 2px solid #e2e8f0;
            display: flex;
            align-items: center;
            justify-content: center;
            z-index: 1;
        }
        .track-dot.done { background: #006b30; border-color: #006b30; }
        .track-dot.done .material-symbols-outlined { color:#fff; font-size:.85rem; }
        .track-dot .material-symbols-outlined { font-size:.85rem; color:#94a3b8; }
        .track-label { font-size: .65rem; color: #94a3b8; margin-top: .3rem; text-align:center; font-weight:600; }
        .track-label.done { color: #006b30; }
        .track-line {
            flex: 1;
            height: 3px;
            background: #e2e8f0;
            position: relative;
            top: -10px;
        }
        .track-line.done { background: #006b30; }

        .empty-state {
            text-align:center;
            padding:5rem 1rem;
            color:#94a3b8;
        }
        .empty-state .material-symbols-outlined {
            font-size:3.5rem;
            margin-bottom:.75rem;
            display:block;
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
        <a href="${pageContext.request.contextPath}/donor/donations" class="nav-link">
            <span class="material-symbols-outlined">volunteer_activism</span><span>Donations</span>
        </a>
        <a href="${pageContext.request.contextPath}/donor/shelters" class="nav-link">
            <span class="material-symbols-outlined">home_health</span><span>Shelters</span>
        </a>
        <a href="${pageContext.request.contextPath}/donor/logistics" class="nav-link active">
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
            <h1 class="topbar-title">Logistics & Delivery</h1>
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

        <div class="section-header" style="margin-bottom:1.5rem;">
            <div>
                <h2 class="section-title">Shipment Tracking</h2>
                <p class="section-subtitle">Real-time status of all your food donation pickups and deliveries.</p>
            </div>
        </div>

        <c:choose>
            <c:when test="${not empty logistics}">
                <div class="logistics-grid">
                    <c:forEach var="log" items="${logistics}">
                    <%-- Derive step completion booleans --%>
                    <c:set var="isPending"   value="${log.status eq 'PENDING'}"/>
                    <c:set var="isAssigned"  value="${log.status eq 'ASSIGNED'  || log.status eq 'PICKED_UP' || log.status eq 'DELIVERED'}"/>
                    <c:set var="isPickedUp"  value="${log.status eq 'PICKED_UP' || log.status eq 'DELIVERED'}"/>
                    <c:set var="isDelivered" value="${log.status eq 'DELIVERED'}"/>

                    <div class="logistics-card status-${fn:toLowerCase(log.status)}">
                        <div class="logistics-card-header">
                            <div>
                                <p class="logistics-donation-title">${log.donationTitle}</p>
                                <p class="logistics-shelter">
                                    <span class="material-symbols-outlined" style="font-size:.9rem; vertical-align:middle;">home_health</span>
                                    ${not empty log.shelterName ? log.shelterName : 'Shelter not assigned'}
                                </p>
                            </div>
                            <c:choose>
                                <c:when test="${log.status eq 'PENDING'}">
                                    <span class="status-chip chip-pending">Pending</span>
                                </c:when>
                                <c:when test="${log.status eq 'ASSIGNED'}">
                                    <span class="status-chip chip-assigned">Assigned</span>
                                </c:when>
                                <c:when test="${log.status eq 'PICKED_UP'}">
                                    <span class="status-chip chip-picked_up">Picked Up</span>
                                </c:when>
                                <c:when test="${log.status eq 'DELIVERED'}">
                                    <span class="status-chip chip-delivered">Delivered</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="status-chip chip-failed">Failed</span>
                                </c:otherwise>
                            </c:choose>
                        </div>

                        <!-- Progress stepper -->
                        <div class="progress-track">
                            <div class="track-step">
                                <div class="track-dot done">
                                    <span class="material-symbols-outlined">check</span>
                                </div>
                                <span class="track-label done">Posted</span>
                            </div>
                            <div class="track-line ${isAssigned ? 'done' : ''}"></div>
                            <div class="track-step">
                                <div class="track-dot ${isAssigned ? 'done' : ''}">
                                    <span class="material-symbols-outlined">${isAssigned ? 'check' : 'person'}</span>
                                </div>
                                <span class="track-label ${isAssigned ? 'done' : ''}">Assigned</span>
                            </div>
                            <div class="track-line ${isPickedUp ? 'done' : ''}"></div>
                            <div class="track-step">
                                <div class="track-dot ${isPickedUp ? 'done' : ''}">
                                    <span class="material-symbols-outlined">${isPickedUp ? 'check' : 'local_shipping'}</span>
                                </div>
                                <span class="track-label ${isPickedUp ? 'done' : ''}">Picked Up</span>
                            </div>
                            <div class="track-line ${isDelivered ? 'done' : ''}"></div>
                            <div class="track-step">
                                <div class="track-dot ${isDelivered ? 'done' : ''}">
                                    <span class="material-symbols-outlined">${isDelivered ? 'check' : 'home'}</span>
                                </div>
                                <span class="track-label ${isDelivered ? 'done' : ''}">Delivered</span>
                            </div>
                        </div>

                        <!-- Details grid -->
                        <div class="logistics-detail">
                            <div class="detail-item">
                                <span class="detail-label">Driver</span>
                                <span class="detail-value ${empty log.driverName ? 'na' : ''}">
                                    ${not empty log.driverName ? log.driverName : 'Not assigned'}
                                </span>
                            </div>
                            <div class="detail-item">
                                <span class="detail-label">Vehicle</span>
                                <span class="detail-value ${empty log.vehicleNumber ? 'na' : ''}">
                                    ${not empty log.vehicleNumber ? log.vehicleNumber : '—'}
                                </span>
                            </div>
                            <div class="detail-item">
                                <span class="detail-label">Scheduled Pickup</span>
                                <span class="detail-value">
                                    ${log.formattedPickupScheduled}
                                </span>
                            </div>
                            <div class="detail-item">
                                <span class="detail-label">Driver Phone</span>
                                <span class="detail-value ${empty log.driverPhone ? 'na' : ''}">
                                    ${not empty log.driverPhone ? log.driverPhone : '—'}
                                </span>
                            </div>
                            <div class="detail-item detail-full">
                                <span class="detail-label">Pickup Address</span>
                                <span class="detail-value ${empty log.pickupAddress ? 'na' : ''}">
                                    ${not empty log.pickupAddress ? log.pickupAddress : 'Not specified'}
                                </span>
                            </div>
                            <div class="detail-item detail-full">
                                <span class="detail-label">Delivery Address</span>
                                <span class="detail-value ${empty log.deliveryAddress ? 'na' : ''}">
                                    ${not empty log.deliveryAddress ? log.deliveryAddress : 'Not specified'}
                                </span>
                            </div>
                            <c:if test="${not empty log.notes}">
                            <div class="detail-item detail-full">
                                <span class="detail-label">Notes</span>
                                <span class="detail-value">${log.notes}</span>
                            </div>
                            </c:if>
                        </div>
                    </div>
                    </c:forEach>
                </div>
            </c:when>
            <c:otherwise>
                <div class="empty-state">
                    <span class="material-symbols-outlined">local_shipping</span>
                    <p style="font-weight:600; color:#475569; margin:.5rem 0 .25rem;">No logistics entries yet</p>
                    <p style="font-size:.875rem;">When a shelter claims your donation, pickup and delivery tracking will appear here.</p>
                </div>
            </c:otherwise>
        </c:choose>

    </div><!-- /page-content -->

    <footer class="footer">
        <div class="footer-bottom">&copy; 2024 Feedvine Platform. All Rights Reserved.</div>
    </footer>
</div>

</body>
</html>
