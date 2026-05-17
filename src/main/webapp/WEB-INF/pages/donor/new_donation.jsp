<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Feedvine | Post New Donation</title>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Inter:wght@400;500;600&display=swap" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&display=swap" rel="stylesheet"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/donor_dashboard.css"/>
    <style>
        /* ── New Donation Form ── */
        .form-page-wrapper {
            min-height: 100vh;
            display: flex;
            align-items: flex-start;
            justify-content: center;
            padding: 2.5rem 1rem 3rem;
            background: #f8fafc;
        }
        .form-card {
            background: #fff;
            border-radius: 1.25rem;
            box-shadow: 0 4px 24px rgba(0,0,0,.07);
            padding: 2.5rem 2.75rem;
            width: 100%;
            max-width: 700px;
        }
        .form-card-header {
            display: flex;
            align-items: center;
            gap: .75rem;
            margin-bottom: 2rem;
        }
        .form-card-header .material-symbols-outlined {
            font-size: 2rem;
            color: #006b30;
        }
        .form-card-title {
            font-family: 'Plus Jakarta Sans', sans-serif;
            font-size: 1.5rem;
            font-weight: 700;
            color: #0f172a;
            margin: 0;
        }
        .form-card-subtitle {
            font-size: .875rem;
            color: #64748b;
            margin: .2rem 0 0;
        }
        .form-group {
            margin-bottom: 1.4rem;
        }
        .form-group label {
            display: block;
            font-size: .85rem;
            font-weight: 600;
            color: #374151;
            margin-bottom: .4rem;
        }
        .form-group input,
        .form-group select,
        .form-group textarea {
            width: 100%;
            padding: .65rem 1rem;
            border: 1.5px solid #e2e8f0;
            border-radius: .6rem;
            font-size: .95rem;
            color: #1e293b;
            background: #f8fafc;
            outline: none;
            transition: border-color .2s;
            box-sizing: border-box;
            font-family: 'Inter', sans-serif;
        }
        .form-group input:focus,
        .form-group select:focus,
        .form-group textarea:focus {
            border-color: #006b30;
            background: #fff;
        }
        .form-group textarea { resize: vertical; min-height: 90px; }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1.2rem;
        }
        @media (max-width: 540px) { .form-row { grid-template-columns: 1fr; } }

        .toggle-wrap {
            display: flex;
            align-items: center;
            gap: .75rem;
            padding: .65rem 1rem;
            border: 1.5px solid #e2e8f0;
            border-radius: .6rem;
            background: #f8fafc;
            cursor: pointer;
        }
        .toggle-wrap input[type="checkbox"] {
            width: 18px; height: 18px;
            accent-color: #006b30;
            cursor: pointer;
        }
        .toggle-wrap span {
            font-size: .9rem;
            color: #475569;
        }

        .expiry-row { display: none; }
        .expiry-row.visible { display: grid; }

        .form-divider {
            border: none;
            border-top: 1.5px solid #f1f5f9;
            margin: 1.75rem 0;
        }
        .section-heading {
            font-size: .8rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: .08em;
            color: #94a3b8;
            margin-bottom: 1rem;
        }
        .form-actions {
            display: flex;
            justify-content: flex-end;
            gap: .75rem;
            margin-top: 2rem;
        }
        .btn-cancel {
            padding: .65rem 1.5rem;
            border: 1.5px solid #e2e8f0;
            background: #fff;
            border-radius: .6rem;
            font-size: .9rem;
            font-weight: 600;
            color: #475569;
            cursor: pointer;
            transition: background .15s;
        }
        .btn-cancel:hover { background: #f1f5f9; }
        .btn-submit {
            padding: .65rem 1.75rem;
            background: #006b30;
            color: #fff;
            border: none;
            border-radius: .6rem;
            font-size: .9rem;
            font-weight: 700;
            cursor: pointer;
            display: flex;
            align-items: center;
            gap: .4rem;
            transition: background .15s;
        }
        .btn-submit:hover { background: #005526; }
        .alert-error {
            background: #fef2f2;
            border: 1px solid #fecaca;
            color: #dc2626;
            border-radius: .6rem;
            padding: .75rem 1rem;
            margin-bottom: 1.5rem;
            font-size: .9rem;
            display: flex;
            align-items: center;
            gap: .5rem;
        }
        /* Sidebar reuse */
        body { display: flex; margin: 0; font-family: 'Inter', sans-serif; }
        .main-wrapper { flex: 1; overflow-y: auto; }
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
    <div class="form-page-wrapper">
        <div class="form-card">
            <div class="form-card-header">
                <span class="material-symbols-outlined">volunteer_activism</span>
                <div>
                    <h1 class="form-card-title">Post a New Donation</h1>
                    <p class="form-card-subtitle">Fill in the details below to list food for local shelters.</p>
                </div>
            </div>

            <!-- Error alert -->
            <% if (request.getAttribute("error") != null) { %>
            <div class="alert-error">
                <span class="material-symbols-outlined" style="font-size:1.1rem;">error</span>
                ${error}
            </div>
            <% } %>

            <form method="POST"
                  action="${pageContext.request.contextPath}/donor/donations/new"
                  id="donationForm">

                <!-- ── Food Details ── -->
                <p class="section-heading">Food Details</p>

                <div class="form-group">
                    <label for="title">Donation Title *</label>
                    <input type="text" id="title" name="title" required
                           placeholder="e.g. Mixed Fresh Produce, Bakery Surplus..."
                           value="${param.title}"/>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="category">Category</label>
                        <select id="category" name="category">
                            <option value="">Select category</option>
                            <option value="Produce">Fresh Produce</option>
                            <option value="Bakery">Bakery & Bread</option>
                            <option value="Dairy">Dairy & Eggs</option>
                            <option value="Meat">Meat & Poultry</option>
                            <option value="Canned">Canned Goods</option>
                            <option value="Dry">Dry & Packaged</option>
                            <option value="Beverages">Beverages</option>
                            <option value="Prepared">Prepared Meals</option>
                            <option value="Other">Other</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label for="quantity">Quantity *</label>
                        <div style="display:flex; gap:.5rem;">
                            <input type="number" id="quantity" name="quantity" required
                                   min="0.1" step="0.1" placeholder="0.0"
                                   style="flex:1;" value="${param.quantity}"/>
                            <select name="quantityUnit" style="width:90px;">
                                <option value="kg">kg</option>
                                <option value="units">units</option>
                                <option value="litres">litres</option>
                            </select>
                        </div>
                    </div>
                </div>

                <div class="form-group">
                    <label for="description">Description</label>
                    <textarea id="description" name="description"
                              placeholder="Describe the food items, condition, packaging, any allergens...">${param.description}</textarea>
                </div>

                <div class="form-group">
                    <label>Perishable Item?</label>
                    <label class="toggle-wrap" for="isPerishable">
                        <input type="checkbox" id="isPerishable" name="isPerishable"
                               onchange="toggleExpiry(this)"/>
                        <span>Yes, this food requires refrigeration or expires soon</span>
                    </label>
                </div>

                <div class="form-row expiry-row" id="expiryRow">
                    <div class="form-group" style="grid-column:1/-1;">
                        <label for="expiryDate">Expiry / Best Before Date</label>
                        <input type="date" id="expiryDate" name="expiryDate"/>
                    </div>
                </div>

                <hr class="form-divider"/>

                <!-- ── Pickup Details ── -->
                <p class="section-heading">Pickup Details</p>

                <div class="form-group">
                    <label for="pickupAddress">Pickup Address</label>
                    <input type="text" id="pickupAddress" name="pickupAddress"
                           placeholder="Street address, landmark..."
                           value="${param.pickupAddress}"/>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="pickupTimeFrom">Available From</label>
                        <input type="time" id="pickupTimeFrom" name="pickupTimeFrom"
                               value="${param.pickupTimeFrom}"/>
                    </div>
                    <div class="form-group">
                        <label for="pickupTimeTo">Available Until</label>
                        <input type="time" id="pickupTimeTo" name="pickupTimeTo"
                               value="${param.pickupTimeTo}"/>
                    </div>
                </div>

                <!-- ── Actions ── -->
                <div class="form-actions">
                    <button type="button" class="btn-cancel"
                            onclick="history.back()">Cancel</button>
                    <button type="submit" class="btn-submit">
                        <span class="material-symbols-outlined" style="font-size:1.1rem;">check_circle</span>
                        Post Donation
                    </button>
                </div>

            </form>
        </div>
    </div>
</div>

<script>
    function toggleExpiry(checkbox) {
        const row = document.getElementById('expiryRow');
        row.classList.toggle('visible', checkbox.checked);
        document.getElementById('expiryDate').required = checkbox.checked;
    }
</script>
</body>
</html>
