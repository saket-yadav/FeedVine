package com.FeedVine.controller;

import java.io.IOException;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.FeedVine.dao.LoginDAO;
import com.FeedVine.model.Donor;
import com.FeedVine.model.Shelter;
import com.FeedVine.util.PasswordUtil;

@WebServlet("/login")
public class LoginController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private static final String ADMIN_USERNAME      = "admin@feedvine.com";
    private static final String ADMIN_PASSWORD      = "Admin@1234";
    private static final String ADMIN_SECURITY_CODE = "123456";

    private final LoginDAO loginDAO = new LoginDAO();

    // ── GET — show login page ─────────────────────────────────
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // If already logged in, skip login page
        HttpSession session = req.getSession(false);
        if (session != null) {
            String role = (String) session.getAttribute("role");
            if ("donor".equals(role)) {
                resp.sendRedirect(req.getContextPath() + "/donor/dashboard");
                return;
            } else if ("shelter".equals(role)) {
                resp.sendRedirect(req.getContextPath() + "/shelter/dashboard");
                return;
            } else if ("admin".equals(role)) {
                resp.sendRedirect(req.getContextPath() + "/admin/dashboard");
                return;
            }
        }

        // Coming from successful registration
        String registered = req.getParameter("registered");
        if ("true".equals(registered)) {
            req.setAttribute("successMessage",
                "Registration successful! Please sign in.");
        }

        req.getRequestDispatcher("/WEB-INF/pages/Login.jsp").forward(req, resp);
    }

    // ── POST — process login ──────────────────────────────────
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        String role     = req.getParameter("role");
        String email    = trim(req.getParameter("email"));
        String password = req.getParameter("password");

        if (email.isEmpty() || password == null || password.isEmpty()) {
            fail(req, resp, "Email and password are required.", email, role);
            return;
        }

        // ── ADMIN ─────────────────────────────────────────────
        if ("admin".equalsIgnoreCase(role)) {
            String securityCode = req.getParameter("securityCode");

            if (securityCode == null || securityCode.trim().isEmpty()) {
                fail(req, resp, "Security code is required for admin access.",
                     email, role);
                return;
            }

            if (ADMIN_USERNAME.equals(email)
                    && ADMIN_PASSWORD.equals(password)
                    && ADMIN_SECURITY_CODE.equals(securityCode.trim())) {

                HttpSession session = req.getSession(true);
                session.setAttribute("role",       "admin");
                session.setAttribute("adminEmail", email);
                session.setAttribute("adminName",  "Administrator");
                // sendRedirect → hits AdminFilter → AdminDashboardController → JSP
                resp.sendRedirect(req.getContextPath() + "/admin/dashboard");
            } else {
                fail(req, resp, "Invalid admin credentials or security code.",
                     email, role);
            }
            return;
        }

        // ── DONOR ─────────────────────────────────────────────
        if ("donor".equalsIgnoreCase(role)) {
            try {
                Donor donor = loginDAO.findDonorByEmail(email);

                if (donor != null && PasswordUtil.verify(password, donor.getPassword())) {
                    HttpSession session = req.getSession(true);
                    session.setAttribute("role",      "donor");
                    session.setAttribute("userId",    donor.getId());
                    session.setAttribute("userEmail", donor.getEmail());
                    session.setAttribute("userName",  donor.getFullName());
                    // sendRedirect → hits DonorFilter → DonorDashboardController → JSP
                    resp.sendRedirect(req.getContextPath() + "/donor/dashboard");
                } else {
                    fail(req, resp,
                         "Invalid email or password for Donor account.",
                         email, role);
                }
            } catch (SQLException e) {
                e.printStackTrace();
                fail(req, resp, "Database error. Please try again later.",
                     email, role);
            }
            return;
        }

        // ── SHELTER ───────────────────────────────────────────
        if ("shelter".equalsIgnoreCase(role)) {
            try {
                Shelter shelter = loginDAO.findShelterByEmail(email);

                if (shelter != null && PasswordUtil.verify(password, shelter.getPassword())) {
                    HttpSession session = req.getSession(true);
                    session.setAttribute("role",        "shelter");
                    session.setAttribute("userId",      shelter.getId());
                    session.setAttribute("userEmail",   shelter.getEmail());
                    session.setAttribute("userName",    shelter.getFullName());
                    session.setAttribute("shelterName", shelter.getShelterName());
                    // sendRedirect → hits ShelterFilter → ShelterDashboardController → JSP
                    resp.sendRedirect(req.getContextPath() + "/shelter/dashboard");
                } else {
                    fail(req, resp,
                         "Invalid email or password for Shelter account.",
                         email, role);
                }
            } catch (SQLException e) {
                e.printStackTrace();
                fail(req, resp, "Database error. Please try again later.",
                     email, role);
            }
            return;
        }

        fail(req, resp, "Unknown account role selected.", email, role);
    }

    // ── Helpers ───────────────────────────────────────────────

    private String trim(String s) {
        return s == null ? "" : s.trim();
    }

    private void fail(HttpServletRequest req, HttpServletResponse resp,
                      String message, String email, String role)
            throws ServletException, IOException {
        req.setAttribute("errorMessage", message);
        req.setAttribute("email", email);
        req.setAttribute("role",  role);
        // forward directly to JSP to show error — URL stays /login which is fine
        req.getRequestDispatcher("/WEB-INF/pages/Login.jsp").forward(req, resp);
    }
}