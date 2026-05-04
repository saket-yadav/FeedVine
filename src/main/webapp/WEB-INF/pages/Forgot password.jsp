<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1.0" />
<title>Forgot Password | Feedvine – Nurturing Growth</title>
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

	<div class="login-wrapper">
		<main class="login-main">

			<div class="login-card">

				<!-- ░░░ LEFT — Branding Panel (desktop only) ░░░ -->
				<aside class="login-brand-panel fp-brand-panel">
					<img
						src="https://lh3.googleusercontent.com/aida-public/AB6AXuBgUzxMBuSLJ7c6yrt5pPLO__jZAj92i75u3Oq_3D5N4u6H1FY5OecRI7wN-62hDjgOlwDHSGpHUJ4tuxrbsOILsw_zFzzlqEXBWWSmA40xhGoyRqeagkg11QweR03YHQS-h9FeOn4uBcCaj87wnSVE5Usd-4bL25mrNZbdYNtY1KXbMV6Lmzt2t_AorQu1RT98gab_gohtOpAnfGF4x-k-wtOmKVNAjXkEpJLNDp6QpT7jeAaqxUALqpKg1NDi76VElmDDO88yoyak"
						alt="Community volunteers in a modern facility organizing fresh produce boxes" />

					<div class="login-brand-inner">
						<!-- Logo -->
						<div>
							<div class="login-brand-logo">
								<span class="material-symbols-outlined">eco</span> <span
									class="login-brand-logo-text">Feedvine</span>
							</div>
							<h2 class="login-brand-headline">Nurturing Growth in Every
								Community.</h2>
							<p class="login-brand-sub">Don't worry — it happens to the
								best of us. We'll get you back into your account quickly and
								securely.</p>
						</div>

						<!-- Steps preview -->
						<div class="fp-steps-preview">
							<div class="fp-step-dot active" id="dot-1">
								<span class="material-symbols-outlined">mail</span> <span>Enter
									Email</span>
							</div>
							<div class="fp-step-line"></div>
							<div class="fp-step-dot" id="dot-2">
								<span class="material-symbols-outlined">pin</span> <span>Verify
									Code</span>
							</div>
							<div class="fp-step-line"></div>
							<div class="fp-step-dot" id="dot-3">
								<span class="material-symbols-outlined">lock_reset</span> <span>New
									Password</span>
							</div>
						</div>
					</div>
				</aside>

				<!-- ░░░ RIGHT — Form Panel ░░░ -->
				<section class="login-form-panel">

					<!-- Mobile logo -->
					<div class="login-mobile-logo">
						<span class="material-symbols-outlined">eco</span> <span>Feedvine</span>
					</div>

					<!-- ── Back to Login link ── -->
					<a href="${pageContext.request.contextPath}/login"
						class="fp-back-link"> <span class="material-symbols-outlined">arrow_back</span>
						Back to Sign In
					</a>

					<!-- ════════════════════════════════════════
             STEP 1 — Enter Email
             ════════════════════════════════════════ -->
					<div class="fp-step" id="step-1">

						<div class="login-heading fp-heading">
							<div class="fp-icon-badge">
								<span class="material-symbols-outlined">lock_open</span>
							</div>
							<h1>Forgot Password?</h1>
							<p>Enter the email address linked to your account and we'll
								send you a verification code.</p>
						</div>

						<%-- Server error for step 1 (e.g. email not found) --%>
						<c:if test="${not empty errorMessage and step == 1}">
							<div class="alert alert-error" role="alert">
								<span class="material-symbols-outlined">error</span> <span>${errorMessage}</span>
							</div>
						</c:if>

						<form id="form-email" class="form-stack"
							action="${pageContext.request.contextPath}/forgot-password"
							method="post" novalidate>

							<%-- <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/> --%>
							<input type="hidden" name="fpStep" value="1" />

							<!-- Email field -->
							<div class="field-group">
								<label class="field-label" for="fpEmail">Email Address</label>
								<div class="field-wrap">
									<span class="material-symbols-outlined field-icon">mail</span>
									<input class="field-input" id="fpEmail" name="email"
										type="email" placeholder="name@organization.com"
										autocomplete="email" required
										value="${not empty submittedEmail ? submittedEmail : ''}" />
								</div>
							</div>

							<button type="submit" class="btn-primary">
								<span>Send Verification Code</span> <span
									class="material-symbols-outlined">send</span>
							</button>

						</form>

						<div class="login-signup-row">
							<p>
								Remembered it? <a
									href="${pageContext.request.contextPath}/login">Sign In
									instead</a>
							</p>
						</div>
					</div>
					<!-- /#step-1 -->


					<!-- ════════════════════════════════════════
             STEP 2 — Verify OTP Code
             ════════════════════════════════════════ -->
					<div class="fp-step fp-step-hidden" id="step-2">

						<div class="login-heading fp-heading">
							<div class="fp-icon-badge fp-icon-badge--otp">
								<span class="material-symbols-outlined">mark_email_read</span>
							</div>
							<h1>Check Your Email</h1>
							<p>
								We sent a 6-digit code to <strong id="sentToEmail"
									class="fp-sent-email">your email</strong>. The code expires in
								<span class="fp-timer" id="otpTimer">10:00</span>.
							</p>
						</div>

						<%-- Server error for step 2 (e.g. wrong OTP) --%>
						<c:if test="${not empty errorMessage and step == 2}">
							<div class="alert alert-error" role="alert">
								<span class="material-symbols-outlined">error</span> <span>${errorMessage}</span>
							</div>
						</c:if>

						<form id="form-otp" class="form-stack"
							action="${pageContext.request.contextPath}/forgot-password"
							method="post" novalidate>

							<%-- <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/> --%>
							<input type="hidden" name="fpStep" value="2" /> <input
								type="hidden" name="email" id="hiddenEmail" value="" />

							<!-- OTP boxes -->
							<div class="field-group">
								<label class="field-label" style="text-align: center;">Verification
									Code</label>
								<div class="fp-otp-row" role="group"
									aria-label="6-digit verification code">
									<input class="fp-otp-box" type="text" inputmode="numeric"
										maxlength="1" autocomplete="one-time-code"
										aria-label="Digit 1" /> <input class="fp-otp-box" type="text"
										inputmode="numeric" maxlength="1" aria-label="Digit 2" /> <input
										class="fp-otp-box" type="text" inputmode="numeric"
										maxlength="1" aria-label="Digit 3" /> <input
										class="fp-otp-box" type="text" inputmode="numeric"
										maxlength="1" aria-label="Digit 4" /> <input
										class="fp-otp-box" type="text" inputmode="numeric"
										maxlength="1" aria-label="Digit 5" /> <input
										class="fp-otp-box" type="text" inputmode="numeric"
										maxlength="1" aria-label="Digit 6" />
								</div>
								<!-- Composite hidden field submitted to server -->
								<input type="hidden" name="otp" id="otpValue" />
							</div>

							<button type="submit" class="btn-primary" id="verifyBtn" disabled>
								<span>Verify Code</span> <span class="material-symbols-outlined">verified</span>
							</button>

						</form>

						<div class="fp-resend-row">
							<span>Didn't receive it?</span>
							<button type="button" class="fp-resend-btn" id="resendBtn"
								disabled onclick="resendCode()">Resend Code</button>
						</div>
					</div>
					<!-- /#step-2 -->


					<!-- ════════════════════════════════════════
             STEP 3 — Set New Password
             ════════════════════════════════════════ -->
					<div class="fp-step fp-step-hidden" id="step-3">

						<div class="login-heading fp-heading">
							<div class="fp-icon-badge fp-icon-badge--success">
								<span class="material-symbols-outlined">shield_lock</span>
							</div>
							<h1>Create New Password</h1>
							<p>Choose a strong password — at least 8 characters with a
								mix of letters and numbers.</p>
						</div>

						<%-- Server error for step 3 (e.g. passwords don't match on server) --%>
						<c:if test="${not empty errorMessage and step == 3}">
							<div class="alert alert-error" role="alert">
								<span class="material-symbols-outlined">error</span> <span>${errorMessage}</span>
							</div>
						</c:if>

						<form id="form-newpw" class="form-stack"
							action="${pageContext.request.contextPath}/forgot-password"
							method="post" novalidate>

							<%-- <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/> --%>
							<input type="hidden" name="fpStep" value="3" /> <input
								type="hidden" name="email" id="hiddenEmail3" value="" /> <input
								type="hidden" name="otp" id="hiddenOtp3" value="" />

							<!-- New Password -->
							<div class="field-group">
								<label class="field-label" for="newPassword">New
									Password</label>
								<div class="field-wrap">
									<span class="material-symbols-outlined field-icon">lock</span>
									<input class="field-input field-input-icon-right"
										id="newPassword" name="newPassword" type="password"
										placeholder="••••••••" autocomplete="new-password" required
										oninput="checkStrength(this.value); checkNewMatch();" />
									<button type="button" class="field-btn-right"
										aria-label="Toggle new password visibility"
										onclick="togglePassword('newPassword', this)">
										<span class="material-symbols-outlined">visibility</span>
									</button>
								</div>
								<!-- Password strength bar -->
								<div class="fp-strength-wrap" aria-live="polite">
									<div class="fp-strength-bar">
										<div class="fp-strength-fill" id="strengthFill"></div>
									</div>
									<span class="fp-strength-label" id="strengthLabel"></span>
								</div>
							</div>

							<!-- Confirm New Password -->
							<div class="field-group">
								<label class="field-label" for="confirmNewPassword">Confirm
									New Password</label>
								<div class="field-wrap">
									<span class="material-symbols-outlined field-icon">lock_reset</span>
									<input class="field-input field-input-icon-right"
										id="confirmNewPassword" name="confirmNewPassword"
										type="password" placeholder="••••••••"
										autocomplete="new-password" required
										oninput="checkNewMatch();" />
									<button type="button" class="field-btn-right"
										aria-label="Toggle confirm password visibility"
										onclick="togglePassword('confirmNewPassword', this)">
										<span class="material-symbols-outlined">visibility</span>
									</button>
								</div>
								<span class="fp-match-hint" id="newPwMatch"></span>
							</div>

							<button type="submit" class="btn-primary" id="resetBtn">
								<span>Reset Password</span> <span
									class="material-symbols-outlined">arrow_forward</span>
							</button>

						</form>
					</div>
					<!-- /#step-3 -->


					<!-- ════════════════════════════════════════
             STEP 4 — Success confirmation
             ════════════════════════════════════════ -->
					<div class="fp-step fp-step-hidden" id="step-4">
						<div class="fp-success-wrap">
							<div class="fp-success-icon">
								<span class="material-symbols-outlined">check_circle</span>
							</div>
							<h1 class="fp-success-title">Password Reset!</h1>
							<p class="fp-success-sub">Your password has been updated
								successfully. You can now sign in with your new credentials.</p>
							<a href="${pageContext.request.contextPath}/login"
								class="btn-primary fp-success-btn"> <span>Go to Sign
									In</span> <span class="material-symbols-outlined">login</span>
							</a>
						</div>
					</div>
					<!-- /#step-4 -->

				</section>
				<!-- /login-form-panel -->
			</div>
			<!-- /login-card -->
		</main>
	</div>
	<!-- /login-wrapper -->

	<script>
  /* ============================================================
     STATE
     ============================================================ */
  var currentStep   = 1;
  var capturedEmail = '';
  var capturedOtp   = '';
  var timerInterval = null;
  var resendSeconds = 0;

  /* ── Activate correct step on page load (server-driven fallback) ── */
  (function () {
    var serverStep = parseInt('${not empty step ? step : 1}', 10) || 1;
    if (serverStep > 1) goToStep(serverStep, true);
  }());

  /* ============================================================
     STEP NAVIGATION
     ============================================================ */
  function goToStep(n, skipAnim) {
    var prev = document.getElementById('step-' + currentStep);
    var next = document.getElementById('step-' + n);
    if (!next) return;

    if (skipAnim) {
      prev.classList.add('fp-step-hidden');
      next.classList.remove('fp-step-hidden');
    } else {
      prev.classList.add('fp-step-exit');
      setTimeout(function () {
        prev.classList.add('fp-step-hidden');
        prev.classList.remove('fp-step-exit');
        next.classList.remove('fp-step-hidden');
        next.classList.add('fp-step-enter');
        setTimeout(function () { next.classList.remove('fp-step-enter'); }, 350);
      }, 250);
    }

    currentStep = n;
    updateDots(n);
  }

  function updateDots(n) {
    for (var i = 1; i <= 3; i++) {
      var dot = document.getElementById('dot-' + i);
      if (!dot) continue;
      dot.classList.remove('active', 'done');
      if (i < n)  dot.classList.add('done');
      if (i === n) dot.classList.add('active');
    }
  }

  /* ============================================================
     STEP 1 — Email form (JS-driven preview; real submit goes to server)
     ============================================================ */
  document.getElementById('form-email').addEventListener('submit', function (e) {
    var emailInput = document.getElementById('fpEmail');
    if (!emailInput.checkValidity()) { emailInput.reportValidity(); e.preventDefault(); return; }

    /* If you want full server round-trip, remove the next 3 lines and let it POST */
    e.preventDefault();
    capturedEmail = emailInput.value.trim();
    document.getElementById('sentToEmail').textContent  = capturedEmail;
    document.getElementById('hiddenEmail').value        = capturedEmail;
    document.getElementById('hiddenEmail3').value       = capturedEmail;
    goToStep(2);
    startTimer(600); /* 10 min */
  });

  /* ============================================================
     STEP 2 — OTP boxes
     ============================================================ */
  var otpBoxes = document.querySelectorAll('.fp-otp-box');

  otpBoxes.forEach(function (box, idx) {
    box.addEventListener('input', function () {
      /* allow only digits */
      this.value = this.value.replace(/\D/g, '');
      if (this.value && idx < otpBoxes.length - 1) otpBoxes[idx + 1].focus();
      syncOtp();
    });

    box.addEventListener('keydown', function (e) {
      if (e.key === 'Backspace' && !this.value && idx > 0) otpBoxes[idx - 1].focus();
    });

    box.addEventListener('paste', function (e) {
      e.preventDefault();
      var pasted = (e.clipboardData || window.clipboardData).getData('text').replace(/\D/g, '').slice(0, 6);
      pasted.split('').forEach(function (ch, i) {
        if (otpBoxes[i]) otpBoxes[i].value = ch;
      });
      if (otpBoxes[Math.min(pasted.length, 5)]) otpBoxes[Math.min(pasted.length, 5)].focus();
      syncOtp();
    });
  });

  function syncOtp() {
    var val = Array.from(otpBoxes).map(function (b) { return b.value; }).join('');
    document.getElementById('otpValue').value = val;
    document.getElementById('verifyBtn').disabled = (val.length < 6);
  }

  document.getElementById('form-otp').addEventListener('submit', function (e) {
    /* JS-driven preview — remove e.preventDefault() for real server POST */
    e.preventDefault();
    capturedOtp = document.getElementById('otpValue').value;
    document.getElementById('hiddenOtp3').value = capturedOtp;
    goToStep(3);
    stopTimer();
  });

  /* ============================================================
     OTP TIMER
     ============================================================ */
  function startTimer(seconds) {
    resendSeconds = seconds;
    clearInterval(timerInterval);
    document.getElementById('resendBtn').disabled = true;
    timerInterval = setInterval(function () {
      resendSeconds--;
      var m = Math.floor(resendSeconds / 60);
      var s = resendSeconds % 60;
      document.getElementById('otpTimer').textContent =
        (m < 10 ? '0' : '') + m + ':' + (s < 10 ? '0' : '') + s;
      if (resendSeconds <= 0) {
        stopTimer();
        document.getElementById('resendBtn').disabled = false;
        document.getElementById('otpTimer').textContent = '00:00';
      }
    }, 1000);
  }

  function stopTimer() { clearInterval(timerInterval); }

  function resendCode() {
    /* Reset OTP boxes */
    otpBoxes.forEach(function (b) { b.value = ''; });
    document.getElementById('verifyBtn').disabled = true;
    document.getElementById('resendBtn').disabled = true;
    startTimer(600);
    /* TODO: fire AJAX to /forgot-password/resend with capturedEmail */
  }

  /* ============================================================
     STEP 3 — Password strength + match
     ============================================================ */
  function checkStrength(pw) {
    var fill  = document.getElementById('strengthFill');
    var label = document.getElementById('strengthLabel');
    var score = 0;
    if (pw.length >= 8)               score++;
    if (/[A-Z]/.test(pw))             score++;
    if (/[0-9]/.test(pw))             score++;
    if (/[^A-Za-z0-9]/.test(pw))      score++;

    var levels = [
      { pct: '0%',   cls: '',          text: '' },
      { pct: '25%',  cls: 'weak',      text: 'Weak' },
      { pct: '50%',  cls: 'fair',      text: 'Fair' },
      { pct: '75%',  cls: 'good',      text: 'Good' },
      { pct: '100%', cls: 'strong',    text: 'Strong' }
    ];
    var lvl = levels[score] || levels[0];
    fill.style.width = lvl.pct;
    fill.className   = 'fp-strength-fill ' + lvl.cls;
    label.textContent = lvl.text;
    label.className   = 'fp-strength-label ' + lvl.cls;
  }

  function checkNewMatch() {
    var pw  = document.getElementById('newPassword').value;
    var cpw = document.getElementById('confirmNewPassword').value;
    var hint = document.getElementById('newPwMatch');
    var btn  = document.getElementById('resetBtn');
    if (cpw.length === 0) { hint.textContent = ''; btn.disabled = false; return; }
    if (pw !== cpw) {
      hint.textContent = 'Passwords do not match.';
      hint.className   = 'fp-match-hint fp-match-hint--error';
      btn.disabled = true;
    } else {
      hint.textContent = 'Passwords match!';
      hint.className   = 'fp-match-hint fp-match-hint--ok';
      btn.disabled = false;
    }
  }

  document.getElementById('form-newpw').addEventListener('submit', function (e) {
    /* JS-driven preview — remove e.preventDefault() for real server POST */
    e.preventDefault();
    goToStep(4);
  });

  /* ============================================================
     PASSWORD VISIBILITY TOGGLE
     ============================================================ */
  function togglePassword(inputId, btn) {
    var input = document.getElementById(inputId);
    var icon  = btn.querySelector('.material-symbols-outlined');
    input.type = (input.type === 'password') ? 'text' : 'password';
    icon.textContent = (input.type === 'password') ? 'visibility' : 'visibility_off';
  }
</script>

</body>
</html>
