<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1.0" />
<title>Forgot Password | Feedvine</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/Style2.css" />
<link rel="preconnect" href="https://fonts.googleapis.com" />
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
<link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Inter:wght@400;500;600&display=swap" rel="stylesheet" />
<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&display=swap" rel="stylesheet" />
<style>
    .reset-role-row { display:flex; gap:.6rem; }
    .reset-role-option { flex:1; border:1.5px solid #e2e8f0; border-radius:.75rem; padding:.75rem; display:flex; align-items:center; gap:.5rem; cursor:pointer; font-weight:700; color:#64748b; }
    .reset-role-option input { accent-color:#006b30; }
    .reset-note { font-size:.85rem; color:#64748b; line-height:1.5; }
    .otp-input { text-align:center; letter-spacing:.35rem; font-size:1.35rem; font-weight:800; }
</style>
</head>
<body>
<div class="login-wrapper">
    <main class="login-main">
        <div class="login-card">
            <aside class="login-brand-panel fp-brand-panel">
                <img src="https://images.unsplash.com/photo-1542838132-92c53300491e?auto=format&fit=crop&w=1200&q=80"
                     alt="Fresh produce for donation" />
                <div class="login-brand-inner">
                    <div>
                        <div class="login-brand-logo">
                            <span class="material-symbols-outlined">eco</span>
                            <span class="login-brand-logo-text">Feedvine</span>
                        </div>
                        <h2 class="login-brand-headline">Secure Account Recovery</h2>
                        <p class="login-brand-sub">Password reset is available for donor and shelter accounts only.</p>
                    </div>
                    <div class="fp-steps-preview">
                        <div class="fp-step-dot ${step == 1 ? 'active' : 'done'}"><span class="material-symbols-outlined">mail</span><span>Email</span></div>
                        <div class="fp-step-line"></div>
                        <div class="fp-step-dot ${step == 2 ? 'active' : step > 2 ? 'done' : ''}"><span class="material-symbols-outlined">pin</span><span>OTP</span></div>
                        <div class="fp-step-line"></div>
                        <div class="fp-step-dot ${step == 3 ? 'active' : step > 3 ? 'done' : ''}"><span class="material-symbols-outlined">lock_reset</span><span>Password</span></div>
                    </div>
                </div>
            </aside>

            <section class="login-form-panel">
                <div class="login-mobile-logo">
                    <span class="material-symbols-outlined">eco</span>
                    <span>Feedvine</span>
                </div>

                <a href="${pageContext.request.contextPath}/login" class="fp-back-link">
                    <span class="material-symbols-outlined">arrow_back</span>
                    Back to Sign In
                </a>

                <c:if test="${not empty errorMessage}">
                    <div class="alert alert-error" role="alert">
                        <span class="material-symbols-outlined">error</span>
                        <span>${errorMessage}</span>
                    </div>
                </c:if>
                <c:if test="${not empty successMessage}">
                    <div class="alert alert-success" role="alert">
                        <span class="material-symbols-outlined">check_circle</span>
                        <span>${successMessage}</span>
                    </div>
                </c:if>

                <c:choose>
                    <c:when test="${step == 2}">
                        <div class="login-heading fp-heading">
                            <div class="fp-icon-badge fp-icon-badge--otp">
                                <span class="material-symbols-outlined">mark_email_read</span>
                            </div>
                            <h1>Enter OTP</h1>
                            <p>We sent a 6-digit code to <strong>${submittedEmail}</strong>. It expires in 10 minutes.</p>
                        </div>

                        <form class="form-stack" action="${pageContext.request.contextPath}/forgot-password" method="post">
                            <input type="hidden" name="fpStep" value="2" />
                            <div class="field-group">
                                <label class="field-label" for="otp">Verification Code</label>
                                <div class="field-wrap">
                                    <span class="material-symbols-outlined field-icon">pin</span>
                                    <input class="field-input otp-input" id="otp" name="otp" type="text" inputmode="numeric" maxlength="6" pattern="[0-9]{6}" required />
                                </div>
                            </div>
                            <button type="submit" class="btn-primary">
                                <span>Verify Code</span>
                                <span class="material-symbols-outlined">verified</span>
                            </button>
                        </form>
                    </c:when>

                    <c:when test="${step == 3}">
                        <div class="login-heading fp-heading">
                            <div class="fp-icon-badge fp-icon-badge--success">
                                <span class="material-symbols-outlined">shield_lock</span>
                            </div>
                            <h1>Create New Password</h1>
                            <p>Choose a password with at least 8 characters.</p>
                        </div>

                        <form class="form-stack" action="${pageContext.request.contextPath}/forgot-password" method="post">
                            <input type="hidden" name="fpStep" value="3" />
                            <div class="field-group">
                                <label class="field-label" for="newPassword">New Password</label>
                                <div class="field-wrap">
                                    <span class="material-symbols-outlined field-icon">lock</span>
                                    <input class="field-input field-input-icon-right" id="newPassword" name="newPassword" type="password" autocomplete="new-password" required minlength="8" />
                                    <button type="button" class="field-btn-right" onclick="togglePassword('newPassword', this)">
                                        <span class="material-symbols-outlined">visibility</span>
                                    </button>
                                </div>
                            </div>
                            <div class="field-group">
                                <label class="field-label" for="confirmNewPassword">Confirm Password</label>
                                <div class="field-wrap">
                                    <span class="material-symbols-outlined field-icon">lock_reset</span>
                                    <input class="field-input field-input-icon-right" id="confirmNewPassword" name="confirmNewPassword" type="password" autocomplete="new-password" required minlength="8" />
                                    <button type="button" class="field-btn-right" onclick="togglePassword('confirmNewPassword', this)">
                                        <span class="material-symbols-outlined">visibility</span>
                                    </button>
                                </div>
                            </div>
                            <button type="submit" class="btn-primary">
                                <span>Reset Password</span>
                                <span class="material-symbols-outlined">arrow_forward</span>
                            </button>
                        </form>
                    </c:when>

                    <c:when test="${step == 4}">
                        <div class="fp-success-wrap">
                            <div class="fp-success-icon">
                                <span class="material-symbols-outlined">check_circle</span>
                            </div>
                            <h1 class="fp-success-title">Password Reset!</h1>
                            <p class="fp-success-sub">Your password was updated successfully. You can now sign in with your new password.</p>
                            <a href="${pageContext.request.contextPath}/login" class="btn-primary fp-success-btn">
                                <span>Go to Sign In</span>
                                <span class="material-symbols-outlined">login</span>
                            </a>
                        </div>
                    </c:when>

                    <c:otherwise>
                        <div class="login-heading fp-heading">
                            <div class="fp-icon-badge">
                                <span class="material-symbols-outlined">lock_open</span>
                            </div>
                            <h1>Forgot Password?</h1>
                            <p>Enter your donor or shelter email address. If it exists, we will send a verification code.</p>
                        </div>

                        <form class="form-stack" action="${pageContext.request.contextPath}/forgot-password" method="post">
                            <input type="hidden" name="fpStep" value="1" />

                            <div class="field-group">
                                <label class="field-label">Account Type</label>
                                <div class="reset-role-row">
                                    <label class="reset-role-option">
                                        <input type="radio" name="role" value="donor" ${role ne 'shelter' ? 'checked' : ''} />
                                        <span class="material-symbols-outlined">volunteer_activism</span>
                                        Donor
                                    </label>
                                    <label class="reset-role-option">
                                        <input type="radio" name="role" value="shelter" ${role eq 'shelter' ? 'checked' : ''} />
                                        <span class="material-symbols-outlined">home_health</span>
                                        Shelter
                                    </label>
                                </div>
                            </div>

                            <div class="field-group">
                                <label class="field-label" for="fpEmail">Email Address</label>
                                <div class="field-wrap">
                                    <span class="material-symbols-outlined field-icon">mail</span>
                                    <input class="field-input" id="fpEmail" name="email" type="email" placeholder="name@organization.com" autocomplete="email" required value="${not empty submittedEmail ? submittedEmail : ''}" />
                                </div>
                            </div>

                            <p class="reset-note">Admin accounts cannot be reset through this page.</p>

                            <button type="submit" class="btn-primary">
                                <span>Send Verification Code</span>
                                <span class="material-symbols-outlined">send</span>
                            </button>
                        </form>
                    </c:otherwise>
                </c:choose>
            </section>
        </div>
    </main>
</div>

<script>
function togglePassword(inputId, btn) {
    var input = document.getElementById(inputId);
    var icon = btn.querySelector('.material-symbols-outlined');
    input.type = input.type === 'password' ? 'text' : 'password';
    icon.textContent = input.type === 'password' ? 'visibility' : 'visibility_off';
}
</script>
</body>
</html>
