<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>My Claims | Feedvine</title>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Inter:wght@400;500;600&display=swap" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&display=swap" rel="stylesheet"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/shelter_dashboard.css"/>
</head>
<body>
<aside class="sidebar">
    <div class="sidebar-brand">Feedvine Portal</div>
    <nav class="sidebar-nav">
        <a href="${pageContext.request.contextPath}/shelter/dashboard" class="nav-link"><span class="material-symbols-outlined">dashboard</span><span>Dashboard</span></a>
        <a href="${pageContext.request.contextPath}/shelter/find" class="nav-link"><span class="material-symbols-outlined">search</span><span>Find Food</span></a>
        <a href="${pageContext.request.contextPath}/shelter/claims" class="nav-link active"><span class="material-symbols-outlined">inventory_2</span><span>My Claims</span></a>
        <a href="${pageContext.request.contextPath}/shelter/profile" class="nav-link"><span class="material-symbols-outlined">person</span><span>Profile</span></a>
        <a href="${pageContext.request.contextPath}/shelter/settings" class="nav-link"><span class="material-symbols-outlined">settings</span><span>Settings</span></a>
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
            <h1 class="topbar-title">My Claims</h1>
            <p class="topbar-subtitle">Track active and completed food claims.</p>
        </div>
        <button class="btn-find-food" onclick="location.href='${pageContext.request.contextPath}/shelter/find'">
            <span class="material-symbols-outlined">add</span>Find Food
        </button>
    </header>

    <div class="page-section">
        <c:if test="${not empty dbError}"><div class="alert error">${dbError}</div></c:if>

        <div>
            <div class="section-head">
                <h2 class="section-title"><span class="material-symbols-outlined">schedule</span>Active Claims</h2>
            </div>
            <div class="claims-grid">
                <c:choose>
                    <c:when test="${not empty currentClaims}">
                        <c:forEach var="claim" items="${currentClaims}">
                            <div class="claim-card">
                                <div class="claim-img-wrap">
                                    <img class="claim-img" src="${pageContext.request.contextPath}/images/claims/${not empty claim.imageFile ? claim.imageFile : 'placeholder_food.jpg'}"
                                         alt="${claim.title}" onerror="this.src='https://placehold.co/256x256/dcfce7/006b30?text=Food'"/>
                                </div>
                                <div class="claim-body">
                                    <div class="claim-header">
                                        <div>
                                            <h3 class="claim-title">${claim.title}</h3>
                                            <p class="claim-donor">Donor: ${claim.donorName}</p>
                                            <p class="claim-donor">Claimed: ${claim.claimedDate}</p>
                                        </div>
                                        <div>
                                            <p class="claim-timer-label">Expires In</p>
                                            <p class="claim-timer-value">${claim.expiresIn}</p>
                                        </div>
                                    </div>
                                    <div class="claim-footer">
                                        <div class="claim-tags">
                                            <span class="claim-tag primary">${claim.category}</span>
                                            <span class="claim-tag muted">${claim.quantityLabel}</span>
                                        </div>
                                        <form method="post" action="${pageContext.request.contextPath}/shelter/claims/collect">
                                            <input type="hidden" name="id" value="${claim.donationId}"/>
                                            <button class="btn-collected" type="submit">Mark Collected</button>
                                        </form>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <div class="empty-state"><span class="material-symbols-outlined">inventory_2</span><p>No active claims right now.</p></div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>

        <div>
            <div class="history-section-head">
                <h2 class="history-title"><span class="material-symbols-outlined">history</span>Claim History</h2>
            </div>
            <div class="history-table-wrap">
                <table class="data-table">
                    <thead>
                        <tr><th>Listing Item</th><th>Donor</th><th>Completed</th><th>Quantity</th><th class="text-right">Status</th></tr>
                    </thead>
                    <tbody>
                    <c:choose>
                        <c:when test="${not empty claimHistory}">
                            <c:forEach var="h" items="${claimHistory}">
                                <tr>
                                    <td><div class="item-cell"><div class="item-icon-wrap ${h.successful ? 'success-bg' : 'error-bg'}"><span class="material-symbols-outlined">${h.successful ? 'check_circle' : 'error_outline'}</span></div><span class="item-name">${h.title}</span></div></td>
                                    <td>${h.donorName}</td>
                                    <td>${h.completedDate}</td>
                                    <td>${h.quantityLabel}</td>
                                    <td class="text-right"><span class="status-badge ${h.successful ? 'success' : 'cancelled'}">${h.status}</span></td>
                                </tr>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <tr><td colspan="5" class="empty-table-cell">No completed claims yet.</td></tr>
                        </c:otherwise>
                    </c:choose>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>
</body>
</html>
