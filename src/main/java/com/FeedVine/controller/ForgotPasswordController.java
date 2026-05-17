package com.FeedVine.controller;

import com.FeedVine.dao.PasswordResetDAO;
import com.FeedVine.util.EmailUtil;
import com.FeedVine.util.PasswordUtil;

import jakarta.mail.MessagingException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.security.SecureRandom;
import java.sql.SQLException;

@WebServlet("/forgot-password")
public class ForgotPasswordController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final long OTP_VALID_MILLIS = 10 * 60 * 1000L;

    private final PasswordResetDAO passwordResetDAO = new PasswordResetDAO();
    private final SecureRandom secureRandom = new SecureRandom();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String role = normalizeRole(req.getParameter("role"));
        req.setAttribute("role", role);
        req.setAttribute("step", 1);
        req.getRequestDispatcher("/WEB-INF/pages/Forgot password.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");
        String step = trim(req.getParameter("fpStep"));

        switch (step) {
            case "1" -> handleEmailStep(req, resp);
            case "2" -> handleOtpStep(req, resp);
            case "3" -> handlePasswordStep(req, resp);
            default -> {
                req.setAttribute("step", 1);
                req.setAttribute("errorMessage", "Invalid reset request.");
                req.getRequestDispatcher("/WEB-INF/pages/Forgot password.jsp").forward(req, resp);
            }
        }
    }

    private void handleEmailStep(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String role = normalizeRole(req.getParameter("role"));
        String email = trim(req.getParameter("email")).toLowerCase();

        req.setAttribute("role", role);
        req.setAttribute("submittedEmail", email);

        if (!"donor".equals(role) && !"shelter".equals(role)) {
            forwardError(req, resp, 1, "Password reset is only available for donor and shelter accounts.");
            return;
        }

        if (email.isEmpty()) {
            forwardError(req, resp, 1, "Email address is required.");
            return;
        }

        try {
            if (!passwordResetDAO.emailExists(role, email)) {
                forwardError(req, resp, 1, "No " + role + " account was found for that email address.");
                return;
            }

            String otp = String.format("%06d", secureRandom.nextInt(1_000_000));
            HttpSession session = req.getSession(true);
            session.setAttribute("resetRole", role);
            session.setAttribute("resetEmail", email);
            session.setAttribute("resetOtp", otp);
            session.setAttribute("resetOtpExpiresAt", System.currentTimeMillis() + OTP_VALID_MILLIS);
            session.setAttribute("resetVerified", false);

            EmailUtil.sendPasswordResetOtp(email, otp);

            req.setAttribute("step", 2);
            req.setAttribute("successMessage", "A verification code was sent to " + email + ".");
            req.getRequestDispatcher("/WEB-INF/pages/Forgot password.jsp").forward(req, resp);
        } catch (SQLException e) {
            e.printStackTrace();
            forwardError(req, resp, 1, "Database error. Please try again.");
        } catch (MessagingException e) {
            e.printStackTrace();
            forwardError(req, resp, 1, "Could not send OTP email. Please check mail configuration.");
        }
    }

    private void handleOtpStep(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null) {
            forwardExpired(req, resp);
            return;
        }

        String enteredOtp = trim(req.getParameter("otp"));
        String storedOtp = (String) session.getAttribute("resetOtp");
        Long expiresAt = (Long) session.getAttribute("resetOtpExpiresAt");

        populateResetAttributes(req, session);

        if (storedOtp == null || expiresAt == null || System.currentTimeMillis() > expiresAt) {
            clearResetSession(session);
            forwardExpired(req, resp);
            return;
        }

        if (!storedOtp.equals(enteredOtp)) {
            forwardError(req, resp, 2, "Invalid OTP. Please check your email and try again.");
            return;
        }

        session.setAttribute("resetVerified", true);
        req.setAttribute("step", 3);
        req.setAttribute("successMessage", "OTP verified. Please enter your new password.");
        req.getRequestDispatcher("/WEB-INF/pages/Forgot password.jsp").forward(req, resp);
    }

    private void handlePasswordStep(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || !Boolean.TRUE.equals(session.getAttribute("resetVerified"))) {
            forwardExpired(req, resp);
            return;
        }

        String role = (String) session.getAttribute("resetRole");
        String email = (String) session.getAttribute("resetEmail");
        String newPassword = req.getParameter("newPassword");
        String confirmPassword = req.getParameter("confirmNewPassword");

        populateResetAttributes(req, session);

        if (newPassword == null || newPassword.length() < 8) {
            forwardError(req, resp, 3, "Password must be at least 8 characters.");
            return;
        }

        if (!newPassword.equals(confirmPassword)) {
            forwardError(req, resp, 3, "Passwords do not match.");
            return;
        }

        try {
            boolean updated = passwordResetDAO.updatePassword(role, email, PasswordUtil.hash(newPassword));
            if (!updated) {
                forwardError(req, resp, 3, "Could not update password. Please restart the reset process.");
                return;
            }

            clearResetSession(session);
            req.setAttribute("step", 4);
            req.getRequestDispatcher("/WEB-INF/pages/Forgot password.jsp").forward(req, resp);
        } catch (SQLException e) {
            e.printStackTrace();
            forwardError(req, resp, 3, "Database error while updating password.");
        }
    }

    private void populateResetAttributes(HttpServletRequest req, HttpSession session) {
        req.setAttribute("role", session.getAttribute("resetRole"));
        req.setAttribute("submittedEmail", session.getAttribute("resetEmail"));
    }

    private void forwardExpired(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setAttribute("step", 1);
        req.setAttribute("errorMessage", "Your password reset session expired. Please request a new OTP.");
        req.getRequestDispatcher("/WEB-INF/pages/Forgot password.jsp").forward(req, resp);
    }

    private void forwardError(HttpServletRequest req, HttpServletResponse resp, int step, String message)
            throws ServletException, IOException {
        req.setAttribute("step", step);
        req.setAttribute("errorMessage", message);
        req.getRequestDispatcher("/WEB-INF/pages/Forgot password.jsp").forward(req, resp);
    }

    private void clearResetSession(HttpSession session) {
        session.removeAttribute("resetRole");
        session.removeAttribute("resetEmail");
        session.removeAttribute("resetOtp");
        session.removeAttribute("resetOtpExpiresAt");
        session.removeAttribute("resetVerified");
    }

    private String normalizeRole(String rawRole) {
        String role = trim(rawRole).toLowerCase();
        if ("shelter".equals(role)) {
            return "shelter";
        }
        return "donor";
    }

    private String trim(String value) {
        return value == null ? "" : value.trim();
    }
}
