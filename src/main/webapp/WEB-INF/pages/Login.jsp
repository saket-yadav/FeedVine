<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1.0" />
<title>Login | Feedvine – Nurturing Growth</title>
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/Style2.css" />
<link rel="preconnect" href="https://fonts.googleapis.com" />
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="anonymous" />
<link
	href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Inter:wght@400;500;600&display=swap"
	rel="stylesheet" />
<link
	href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&display=swap"
	rel="stylesheet" />

</head>
<body>

	<div class="login-wrapper">
		<main class="login-main">
			<div class="login-card">

				<!--  Left Branding Panel  -->
				<aside class="login-brand-panel">
					<img
						src="https://lh3.googleusercontent.com/aida-public/AB6AXuBgUzxMBuSLJ7c6yrt5pPLO__jZAj92i75u3Oq_3D5N4u6H1FY5OecRI7wN-62hDjgOlwDHSGpHUJ4tuxrbsOILsw_zFzzlqEXBWWSmA40xhGoyRqeagkg11QweR03YHQS-h9FeOn4uBcCaj87wnSVE5Usd-4bL25mrNZbdYNtY1KXbMV6Lmzt2t_AorQu1RT98gab_gohtOpAnfGF4x-k-wtOmKVNAjXkEpJLNDp6QpT7jeAaqxUALqpKg1NDi76VElmDDO88yoyak"
						alt="Community volunteers in a modern facility organizing fresh produce boxes" />

					<div class="login-brand-inner">
						<div>
							<div class="login-brand-logo">
								<span class="material-symbols-outlined">eco</span> <span
									class="login-brand-logo-text">Feedvine</span>
							</div>
							<h2 class="login-brand-headline">Nurturing Growth in Every
								Community.</h2>
							<p class="login-brand-sub">Our efficient logistics engine
								bridges the gap between surplus food and those who need it most.
								Join the movement toward zero hunger.</p>
						</div>

						<div class="login-feature">
							<div class="login-feature-icon">
								<span class="material-symbols-outlined">verified</span>
							</div>
							<div>
								<p class="login-feature-title">Secure Authentication</p>
								<p class="login-feature-desc">Enterprise-grade security
									protecting our network of donors and shelters.</p>
							</div>
						</div>
					</div>
				</aside>

				<!--  Right Form Panel -->
				<section class="login-form-panel">

					<div class="login-mobile-logo">
						<span class="material-symbols-outlined">eco</span> <span>Feedvine</span>
					</div>

					<!-- Role tabs -->
					<div class="role-tabs" role="tablist" aria-label="Account Role">
						<button type="button" class="role-tab active" id="tab-donor"
							role="tab" aria-selected="true"
							onclick="selectRole(this, 'donor')">
							<span class="material-symbols-outlined">volunteer_activism</span>
							Donor
						</button>
						<button type="button" class="role-tab" id="tab-shelter" role="tab"
							aria-selected="false" onclick="selectRole(this, 'shelter')">
							<span class="material-symbols-outlined">home</span> Shelter
						</button>
						<button type="button" class="role-tab" id="tab-admin" role="tab"
							aria-selected="false" onclick="selectRole(this, 'admin')">
							<span class="material-symbols-outlined">admin_panel_settings</span>
							Admin
						</button>
					</div>

					<!-- Dynamic heading -->
					<div class="login-heading" id="login-heading">
						<span class="role-badge badge-donor" id="role-badge"> <span
							class="material-symbols-outlined" style="font-size: 0.85rem;">volunteer_activism</span>
							<span id="role-badge-text">Donor Portal</span>
						</span>
						<h1 id="heading-title">Welcome Back</h1>
						<p id="heading-sub">Sign in to manage your food donations.</p>
					</div>

					<!-- Server-side feedback -->
					<c:if test="${not empty errorMessage}">
						<div class="alert alert-error" role="alert">
							<span class="material-symbols-outlined">error</span> <span>${errorMessage}</span>
						</div>
					</c:if>
					<c:if test="${not empty successMessage}">
						<div class="alert alert-success" role="alert">
							<span class="material-symbols-outlined">check_circle</span> <span>${successMessage}</span>
						</div>
					</c:if>

					<!-- Admin notice -->
					<div class="admin-notice" id="admin-notice">
						<span class="material-symbols-outlined">lock</span> <span>Admin
							access requires your credentials <strong>and</strong> a one-time
							security code. Contact your system administrator if you don't
							have one.
						</span>
					</div>

					<!-- Login Form -->
					<form id="login-form" class="form-stack"
						action="${pageContext.request.contextPath}/login" method="post"
						novalidate>

						<input type="hidden" id="role" name="role" value="donor" />

						<!-- Email -->
						<div class="field-group">
							<label class="field-label" for="email">Email Address</label>
							<div class="field-wrap">
								<span class="material-symbols-outlined field-icon">mail</span> <input
									class="field-input" id="email" name="email" type="email"
									placeholder="name@organization.com" autocomplete="email"
									required value="${not empty email ? email : ''}" />
							</div>
						</div>

						<!-- Password -->
						<div class="field-group">
							<label class="field-label" for="password">Password</label>
							<div class="field-wrap">
								<span class="material-symbols-outlined field-icon">lock</span> <input
									class="field-input field-input-icon-right" id="password"
									name="password" type="password" placeholder="••••••••"
									autocomplete="current-password" required />
								<button type="button" class="field-btn-right"
									aria-label="Toggle password visibility"
									onclick="togglePassword('password', this)">
									<span class="material-symbols-outlined">visibility</span>
								</button>
							</div>
						</div>

						<!-- Security Code (admin only) -->
						<div class="security-field-wrap field-group" id="security-field">
							<label class="field-label" for="securityCode">Security
								Code</label>
							<div class="field-wrap">
								<span class="material-symbols-outlined field-icon">shield</span>
								<input class="field-input field-input-icon-right"
									id="securityCode" name="securityCode" type="password"
									placeholder="Enter your 6-digit security code"
									autocomplete="one-time-code" maxlength="6" inputmode="numeric" />
								<button type="button" class="field-btn-right"
									aria-label="Toggle security code visibility"
									onclick="togglePassword('securityCode', this)">
									<span class="material-symbols-outlined">visibility</span>
								</button>
							</div>
						</div>

						<!-- Remember + Forgot -->
						<div class="login-meta">
							<label class="remember-label"> <input
								class="remember-check" type="checkbox" name="rememberMe"
								value="true" /> Keep me signed in
							</label> <a class="forgot-link" id="forgot-link"
								href="${pageContext.request.contextPath}/forgot-password?role=donor">
								Forgot Password? </a>
						</div>

						<!-- Submit -->
						<button type="submit" class="btn-primary" id="submit-btn">
							<span id="submit-label">Sign In as Donor</span> <span
								class="material-symbols-outlined">arrow_forward</span>
						</button>

					</form>

					<!-- Register link -->
					<div class="login-signup-row">
						<p id="signup-text">
							New to Feedvine? <a
								href="${pageContext.request.contextPath}/register">Register
								your organization</a>
						</p>
					</div>

				</section>
			</div>
		</main>
	</div>

	<script>
  var roleConfig = {
    donor: {
      badgeClass: 'badge-donor',
      badgeIcon: 'volunteer_activism',
      badgeText: 'Donor Portal',
      title: 'Welcome Back',
      sub: 'Sign in to manage your food donations.',
      btnLabel: 'Sign In as Donor',
      showAdmin: false
    },
    shelter: {
      badgeClass: 'badge-shelter',
      badgeIcon: 'home',
      badgeText: 'Shelter Portal',
      title: 'Welcome Back',
      sub: 'Sign in to manage incoming food requests.',
      btnLabel: 'Sign In as Shelter',
      showAdmin: false
    },
    admin: {
      badgeClass: 'badge-admin',
      badgeIcon: 'admin_panel_settings',
      badgeText: 'Admin Portal',
      title: 'Admin Access',
      sub: 'Restricted area. Authorised personnel only.',
      btnLabel: 'Sign In as Admin',
      showAdmin: true
    }
  };

  function selectRole(btn, role) {
    document.querySelectorAll('.role-tab').forEach(function(t) {
      t.classList.remove('active');
      t.setAttribute('aria-selected', 'false');
    });
    btn.classList.add('active');
    btn.setAttribute('aria-selected', 'true');
    document.getElementById('role').value = role;

    var cfg = roleConfig[role];
    var heading = document.getElementById('login-heading');

    heading.classList.add('switching');

    setTimeout(function() {
      var badge = document.getElementById('role-badge');
      badge.className = 'role-badge ' + cfg.badgeClass;
      badge.querySelector('.material-symbols-outlined').textContent = cfg.badgeIcon;
      document.getElementById('role-badge-text').textContent = cfg.badgeText;
      document.getElementById('heading-title').textContent = cfg.title;
      document.getElementById('heading-sub').textContent = cfg.sub;
      document.getElementById('submit-label').textContent = cfg.btnLabel;

      var secField = document.getElementById('security-field');
      var adminNotice = document.getElementById('admin-notice');
      var secInput = document.getElementById('securityCode');
      var forgotLink = document.getElementById('forgot-link');

      if (cfg.showAdmin) {
        secField.classList.add('visible');
        adminNotice.classList.add('visible');
        secInput.required = true;
        forgotLink.style.display = 'none';
      } else {
        secField.classList.remove('visible');
        adminNotice.classList.remove('visible');
        secInput.required = false;
        secInput.value = '';
        forgotLink.style.display = '';
        forgotLink.href = '${pageContext.request.contextPath}/forgot-password?role=' + role;
      }

      heading.classList.remove('switching');
    }, 180);
  }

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
</script>

</body>
</html>
