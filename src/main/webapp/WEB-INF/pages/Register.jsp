<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1.0" />
<title>Register | Feedvine – Join the Movement</title>
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/Style2.css" />
<link rel="preconnect" href="https://fonts.googleapis.com" />
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
<link
	href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Inter:wght@400;500;600&display=swap"
	rel="stylesheet" />
<link
	href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&display=swap"
	rel="stylesheet" />

</head>
<body>

	<main class="register-page">

		<div class="reg-blob reg-blob-1" aria-hidden="true"></div>
		<div class="reg-blob reg-blob-2" aria-hidden="true"></div>
		<div class="reg-blob reg-blob-3" aria-hidden="true"></div>

		<div class="reg-float-widget" aria-hidden="true">
			<div class="reg-float-inner">
				<div class="reg-float-icon">
					<span class="material-symbols-outlined">volunteer_activism</span>
				</div>
				<div class="reg-float-text">
					<strong>Impact First</strong> <span>Verified Platform</span>
				</div>
			</div>
		</div>

		<div class="register-grid">

			<!-- LEFT — Branding -->
			<div class="reg-brand">
				<div class="reg-badge">
					<span class="material-symbols-outlined">eco</span> <span>Join
						the movement</span>
				</div>

				<h1 class="reg-headline">
					Nourish<br /> <em>your</em><br /> Community.
				</h1>

				<p class="reg-sub">Feedvine bridges the gap between surplus and
					scarcity. Register today to start a ripple effect of kindness and
					sustainability.</p>

				<div class="reg-photo-wrap">
					<img
						src="https://lh3.googleusercontent.com/aida-public/AB6AXuCVH0RdSULxCYeTpS4DGbmmgWDyMO6ADO7hfddQsUGKsHT6PUu0Yi4QxpWxDISLEVlHWMNF8kLv587-dFV6opbmP0imHecGOffRaBpdiqTZn-4Lab10Cx4otIFM14W95WoAnCkcX9wcOU9u59pwU5CVrif8e5p_JJTllbp6LC-BpaO9E9j49I4MCU1j9TWfq_aC8ztC___bBCmkvlT6_rDUP5SX-s7nxC3E6K9Sip_pGARIti-NE2kCVMMTPZioEiDSmYszqhjKRY99"
						alt="Fresh organic vegetables arranged in a dynamic composition" />
					<div class="reg-photo-overlay" aria-hidden="true"></div>
					<div class="reg-photo-stats">
						<strong>1.2M+ Meals Shared</strong> <small>Join 500+ local
							partners</small>
					</div>
				</div>
			</div>

			<!-- RIGHT — Registration Form Card -->
			<div class="reg-card">

				<!-- Card header -->
				<div class="reg-card-header">
					<div class="reg-card-title" id="reg-card-title">
						<h2 id="reg-form-title">Register as Donor</h2>
						<p id="reg-form-sub">Share your surplus, feed your community.</p>
					</div>

					<!-- Role toggle -->
					<div class="role-toggle" role="group" aria-label="Account Role">
						<button type="button" class="role-toggle-btn active donor-active"
							id="btn-donor" onclick="selectRegRole(this, 'donor')">
							<span class="material-symbols-outlined">volunteer_activism</span>
							I am a Donor
						</button>
						<button type="button" class="role-toggle-btn" id="btn-shelter"
							onclick="selectRegRole(this, 'shelter')">
							<span class="material-symbols-outlined">home</span> I am a
							Shelter
						</button>
					</div>
				</div>

				<!-- Server-side feedback -->
				<c:if test="${not empty errorMessage}">
					<div class="alert alert-error" role="alert"
						style="margin-bottom: 1.25rem;">
						<span class="material-symbols-outlined">error</span> <span>${errorMessage}</span>
					</div>
				</c:if>

				<!-- Registration Form -->
				<form id="register-form" class="form-stack"
					action="${pageContext.request.contextPath}/register" method="post"
					novalidate>

					<input type="hidden" id="reg-role" name="role" value="donor" />

					<!-- ── Context banner (swaps with role) ── -->
					<div class="role-context-banner donor-banner" id="role-banner">
						<span class="material-symbols-outlined">info</span> <span
							id="role-banner-text">As a <strong>Donor</strong>, you can
							list surplus food, schedule pickups, and track your impact across
							the Feedvine network.
						</span>
					</div>


					<!-- Row: Full Name + Email -->
					<div class="form-grid-2">
						<div class="field-group">
							<label class="reg-label" for="fullName">Full Name</label>
							<div class="field-wrap">
								<span class="material-symbols-outlined reg-field-icon">person</span>
								<input class="reg-input" id="fullName" name="fullName"
									type="text" placeholder="John Doe" autocomplete="name" required
									value="${not empty fullName ? fullName : ''}" />
							</div>
						</div>
						<div class="field-group">
							<label class="reg-label" for="email">Email Address</label>
							<div class="field-wrap">
								<span class="material-symbols-outlined reg-field-icon">mail</span>
								<input class="reg-input" id="email" name="email" type="email"
									placeholder="john@example.com" autocomplete="email" required
									value="${not empty email ? email : ''}" />
							</div>
						</div>
					</div>

					<!-- Row: Phone + City -->
					<div class="form-grid-2">
						<div class="field-group">
							<label class="reg-label" for="phone">Phone Number</label>
							<div class="field-wrap">
								<span class="material-symbols-outlined reg-field-icon">call</span>
								<input class="reg-input" id="phone" name="phone" type="tel"
									placeholder="+977 98XXXXXXXX" autocomplete="tel" required
									value="${not empty phone ? phone : ''}" />
							</div>
						</div>
						<div class="field-group">
							<label class="reg-label" for="city">City / District</label>
							<div class="field-wrap">
								<span class="material-symbols-outlined reg-field-icon">location_city</span>
								<input class="reg-input" id="city" name="city" type="text"
									placeholder="Kathmandu" autocomplete="address-level2" required
									value="${not empty city ? city : ''}" />
							</div>
						</div>
					</div>

					<!--DONOR-SPECIFIC FIELDS-->
					<div class="role-section active" id="donor-section">

						<!-- Row: Business/Org name + Donor type -->
						<div class="form-grid-2">
							<div class="field-group">
								<label class="reg-label" for="donorOrgName"> Business /
									Organisation Name <span class="reg-label-opt">(Optional)</span>
								</label>
								<div class="field-wrap">
									<span class="material-symbols-outlined reg-field-icon">storefront</span>
									<input class="reg-input" id="donorOrgName" name="orgName"
										type="text" placeholder="Green Garden Bistro"
										value="${not empty orgName ? orgName : ''}" />
								</div>
							</div>
							<div class="field-group">
								<label class="reg-label" for="donorType">Donor Type</label>
								<div class="field-wrap select-wrap">
									<span class="material-symbols-outlined reg-field-icon">category</span>
									<select class="reg-select" id="donorType" name="donorType">
										<option value="">Select type…</option>
										<option value="restaurant">Restaurant / Cafe</option>
										<option value="grocery">Grocery / Supermarket</option>
										<option value="farm">Farm / Producer</option>
										<option value="catering">Catering Company</option>
										<option value="individual">Individual / Household</option>
										<option value="corporate">Corporate / Office</option>
										<option value="other">Other</option>
									</select> <span class="material-symbols-outlined select-chevron">expand_more</span>
								</div>
							</div>
						</div>

						<!-- Row: Typical donation freq + avg quantity -->
						<div class="form-grid-2">
							<div class="field-group">
								<label class="reg-label" for="donationFrequency">Typical
									Donation Frequency</label>
								<div class="field-wrap select-wrap">
									<span class="material-symbols-outlined reg-field-icon">event_repeat</span>
									<select class="reg-select" id="donationFrequency"
										name="donationFrequency">
										<option value="">Select frequency…</option>
										<option value="daily">Daily</option>
										<option value="weekly">Weekly</option>
										<option value="fortnightly">Fortnightly</option>
										<option value="monthly">Monthly</option>
										<option value="occasional">Occasional / As available</option>
									</select> <span class="material-symbols-outlined select-chevron">expand_more</span>
								</div>
							</div>
							<div class="field-group">
								<label class="reg-label" for="avgQuantity"> Avg.
									Quantity per Donation <span class="reg-label-opt">(Optional)</span>
								</label>
								<div class="field-wrap">
									<span class="material-symbols-outlined reg-field-icon">scale</span>
									<input class="reg-input" id="avgQuantity" name="avgQuantity"
										type="text" placeholder="e.g. 20 kg, 50 portions" />
								</div>
							</div>
						</div>

						<!-- Pickup address -->
						<div class="field-group">
							<label class="reg-label" for="pickupAddress">Pickup
								Address</label>
							<div class="field-wrap">
								<span class="material-symbols-outlined reg-field-icon-top">location_on</span>
								<textarea class="field-textarea" id="pickupAddress"
									name="address" rows="2"
									placeholder="123 Growth Lane, Kathmandu, Nepal" required>${not empty address ? address : ''}</textarea>
							</div>
						</div>

					</div>
					<!-- /donor-section -->

					<!-- SHELTER-SPECIFIC FIELDS -->
					<div class="role-section" id="shelter-section">

						<!-- Row: Shelter name + Shelter type -->
						<div class="form-grid-2">
							<div class="field-group">
								<label class="reg-label" for="shelterName">Shelter /
									Organisation Name</label>
								<div class="field-wrap">
									<span class="material-symbols-outlined reg-field-icon">home_work</span>
									<input class="reg-input" id="shelterName" name="shelterName"
										type="text" placeholder="Hope Haven Shelter" required
										value="${not empty shelterName ? shelterName : ''}" />
								</div>
							</div>
							<div class="field-group">
								<label class="reg-label" for="shelterType">Shelter Type</label>
								<div class="field-wrap select-wrap">
									<span class="material-symbols-outlined reg-field-icon">category</span>
									<select class="reg-select" id="shelterType" name="shelterType">
										<option value="">Select type…</option>
										<option value="homeless">Homeless Shelter</option>
										<option value="women">Women &amp; Children's Shelter</option>
										<option value="foodbank">Food Bank</option>
										<option value="orphanage">Orphanage / Children's Home</option>
										<option value="elderly">Elderly Care Home</option>
										<option value="refugee">Refugee Centre</option>
										<option value="community">Community Kitchen</option>
										<option value="other">Other</option>
									</select> <span class="material-symbols-outlined select-chevron">expand_more</span>
								</div>
							</div>
						</div>

						<!-- Row: Capacity + Meals per day -->
						<div class="form-grid-2">
							<div class="field-group">
								<label class="reg-label" for="capacity"> Beneficiary
									Capacity <span class="reg-label-opt">(approx. people
										served)</span>
								</label>
								<div class="field-wrap">
									<span class="material-symbols-outlined reg-field-icon">groups</span>
									<input class="reg-input" id="capacity" name="capacity"
										type="number" min="1" placeholder="e.g. 150"
										value="${not empty capacity ? capacity : ''}" />
								</div>
							</div>
							<div class="field-group">
								<label class="reg-label" for="mealsPerDay"> Meals Needed
									per Day <span class="reg-label-opt">(Optional)</span>
								</label>
								<div class="field-wrap">
									<span class="material-symbols-outlined reg-field-icon">restaurant</span>
									<input class="reg-input" id="mealsPerDay" name="mealsPerDay"
										type="number" min="1" placeholder="e.g. 300" />
								</div>
							</div>
						</div>

						<!-- Row: Operating hours + registration number -->
						<div class="form-grid-2">
							<div class="field-group">
								<label class="reg-label" for="operatingHours">Operating
									Hours</label>
								<div class="field-wrap">
									<span class="material-symbols-outlined reg-field-icon">schedule</span>
									<input class="reg-input" id="operatingHours"
										name="operatingHours" type="text"
										placeholder="e.g. Mon–Fri, 8am–6pm" />
								</div>
							</div>
							<div class="field-group">
								<label class="reg-label" for="regNumber"> Registration /
									NGO Number <span class="reg-label-opt">(Optional)</span>
								</label>
								<div class="field-wrap">
									<span class="material-symbols-outlined reg-field-icon">badge</span>
									<input class="reg-input" id="regNumber" name="regNumber"
										type="text" placeholder="e.g. NGO-12345" />
								</div>
							</div>
						</div>

						<!-- Shelter address -->
						<div class="field-group">
							<label class="reg-label" for="shelterAddress">Shelter
								Address</label>
							<div class="field-wrap">
								<span class="material-symbols-outlined reg-field-icon-top">location_on</span>
								<textarea class="field-textarea" id="shelterAddress"
									name="address" rows="2"
									placeholder="45 Shelter Road, Kathmandu, Nepal" required>${not empty address ? address : ''}</textarea>
							</div>
						</div>

						<!-- Food preferences / restrictions -->
						<div class="field-group">
							<label class="reg-label" for="foodPreferences"> Dietary
								Restrictions / Preferences <span class="reg-label-opt">(Optional)</span>
							</label>
							<div class="field-wrap">
								<span class="material-symbols-outlined reg-field-icon-top">no_food</span>
								<textarea class="field-textarea" id="foodPreferences"
									name="foodPreferences" rows="2"
									placeholder="e.g. Halal only, no pork, vegetarian preferred…"></textarea>
							</div>
						</div>

					</div>
					<!-- /shelter-section -->

					<!--  SHARED BOTTOM FIELDS-->

					<!-- Row: Password + Confirm Password -->
					<div class="form-grid-2">
						<div class="field-group">
							<label class="reg-label" for="password">Password</label>
							<div class="field-wrap">
								<span class="material-symbols-outlined reg-field-icon">lock</span>
								<input class="reg-input" style="padding-right: 3rem;"
									id="password" name="password" type="password"
									placeholder="••••••••" autocomplete="new-password" required />
								<button type="button" class="field-btn-right"
									aria-label="Toggle password visibility"
									onclick="togglePassword('password', this)">
									<span class="material-symbols-outlined">visibility</span>
								</button>
							</div>
						</div>
						<div class="field-group">
							<label class="reg-label" for="confirmPassword">Confirm
								Password</label>
							<div class="field-wrap">
								<span class="material-symbols-outlined reg-field-icon">lock_reset</span>
								<input class="reg-input" style="padding-right: 3rem;"
									id="confirmPassword" name="confirmPassword" type="password"
									placeholder="••••••••" autocomplete="new-password" required />
								<button type="button" class="field-btn-right"
									aria-label="Toggle confirm password visibility"
									onclick="togglePassword('confirmPassword', this)">
									<span class="material-symbols-outlined">visibility</span>
								</button>
							</div>
							<span id="pwMatch"
								style="display: none; font-size: 0.8125rem; color: var(--error); padding-left: 0.25rem;">
								Passwords do not match. </span>
						</div>
					</div>

					<!-- Terms -->
					<label class="remember-label"
						style="align-items: flex-start; gap: 0.625rem;"> <input
						class="remember-check"
						style="margin-top: 0.125rem; flex-shrink: 0;" type="checkbox"
						name="agreeTerms" id="agreeTerms" required /> <span
						style="font-size: 0.875rem; color: var(--on-surface-variant); font-weight: 400;">
							I agree to the <a href="${pageContext.request.contextPath}/terms"
							style="color: var(--primary); font-weight: 600;">Terms of
								Service</a> and <a href="${pageContext.request.contextPath}/privacy"
							style="color: var(--primary); font-weight: 600;">Privacy
								Policy</a>.
					</span>
					</label>

					<!-- Submit -->
					<div
						style="padding-top: 0.5rem; display: flex; flex-direction: column; gap: 1.25rem;">
						<button type="submit" class="btn-register" id="reg-submit-btn">
							<span id="reg-submit-label">Register as Donor</span> <span
								class="material-symbols-outlined">arrow_forward</span>
						</button>

						<p class="reg-signin-row">
							Already have an account? <a
								href="${pageContext.request.contextPath}/login">Sign In</a>
						</p>

						<div class="enc-badge">
							<span class="material-symbols-outlined">verified_user</span> <span>Secure
								256-bit encrypted registration</span>
						</div>
					</div>

				</form>
			</div>
			<!-- /reg-card -->
		</div>
		<!-- /register-grid -->
	</main>

	<script>
  var regRoleConfig = {
    donor: {
      title: 'Register as Donor',
      sub: 'Share your surplus, feed your community.',
      submitLabel: 'Register as Donor',
      bannerClass: 'donor-banner',
      bannerHtml: 'As a <strong>Donor</strong>, you can list surplus food, schedule pickups, and track your impact across the Feedvine network.',
      btnActiveClass: 'donor-active'
    },
    shelter: {
      title: 'Register as Shelter',
      sub: 'Connect with donors and nourish those in need.',
      submitLabel: 'Register as Shelter',
      bannerClass: 'shelter-banner',
      bannerHtml: 'As a <strong>Shelter</strong>, you can receive food donations, manage incoming deliveries, and report impact for your beneficiaries.',
      btnActiveClass: 'shelter-active'
    }
  };

  function selectRegRole(btn, role) {
    document.querySelectorAll('.role-toggle-btn').forEach(function(b) {
      b.classList.remove('active', 'donor-active', 'shelter-active');
    });
    btn.classList.add('active', regRoleConfig[role].btnActiveClass);
    document.getElementById('reg-role').value = role;

    var cfg = regRoleConfig[role];

    /* animate title */
    var titleEl = document.getElementById('reg-card-title');
    titleEl.classList.add('switching');
    setTimeout(function() {
      document.getElementById('reg-form-title').textContent = cfg.title;
      document.getElementById('reg-form-sub').textContent = cfg.sub;
      titleEl.classList.remove('switching');
    }, 180);

    /* update banner */
    var banner = document.getElementById('role-banner');
    banner.className = 'role-context-banner ' + cfg.bannerClass;
    document.getElementById('role-banner-text').innerHTML = cfg.bannerHtml;

    /* toggle role sections */
    document.getElementById('donor-section').classList.toggle('active', role === 'donor');
    document.getElementById('shelter-section').classList.toggle('active', role === 'shelter');

    /* update submit label */
    document.getElementById('reg-submit-label').textContent = cfg.submitLabel;

    /* handle required fields for shelter address vs donor address */
    var pickupAddr = document.getElementById('pickupAddress');
    var shelterAddr = document.getElementById('shelterAddress');
    var shelterName = document.getElementById('shelterName');

    if (role === 'shelter') {
      pickupAddr.required = false;
      shelterAddr.required = true;
      shelterName.required = true;
    } else {
      pickupAddr.required = true;
      shelterAddr.required = false;
      shelterName.required = false;
    }
  }

  /* ── Password visibility ── */
  function togglePassword(inputId, btn) {
    var input = document.getElementById(inputId);
    var icon  = btn.querySelector('.material-symbols-outlined');
    if (input.type === 'password') {
      input.type = 'text';
      icon.textContent = 'visibility_off';
    } else {
      input.type = 'password';
      icon.textContent = 'visibility';
    }
  }

  /* ── Password match live validation ── */
  var pwField   = document.getElementById('password');
  var cpField   = document.getElementById('confirmPassword');
  var pwMatch   = document.getElementById('pwMatch');
  var submitBtn = document.getElementById('reg-submit-btn');

  function checkPasswordMatch() {
    if (cpField.value.length === 0) {
      pwMatch.style.display = 'none';
      submitBtn.disabled = false;
      return;
    }
    if (pwField.value !== cpField.value) {
      pwMatch.style.display = 'block';
      submitBtn.disabled = true;
      cpField.style.borderColor = 'var(--error)';
    } else {
      pwMatch.style.display = 'none';
      submitBtn.disabled = false;
      cpField.style.borderColor = 'var(--primary)';
    }
  }

  pwField.addEventListener('input', checkPasswordMatch);
  cpField.addEventListener('input', checkPasswordMatch);
</script>

</body>
</html>
