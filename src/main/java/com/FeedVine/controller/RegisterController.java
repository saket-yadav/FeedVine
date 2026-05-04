package com.FeedVine.controller;

import java.io.IOException;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.FeedVine.dao.RegisterDAO;
import com.FeedVine.model.Donor;
import com.FeedVine.model.Shelter;

@WebServlet("/register")
public class RegisterController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private final RegisterDAO registerDAO = new RegisterDAO();

    // ── GET — show the registration page ─────────────────────
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
    	System.out.println("Register servlet hit!");
    	   req.getRequestDispatcher("/WEB-INF/pages/Register.jsp")
           .forward(req, resp);
    }

    // ── POST — process form submission ────────────────────────
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        // ── 1. Shared fields ──────────────────────────────────
        String role     = req.getParameter("role");          // "donor" | "shelter"
        String fullName = trim(req.getParameter("fullName"));
        String email    = trim(req.getParameter("email"));
        String phone    = trim(req.getParameter("phone"));
        String city     = trim(req.getParameter("city"));
        String password = req.getParameter("password");
        String confirm  = req.getParameter("confirmPassword");
        String agree    = req.getParameter("agreeTerms");

        // ── 2. Server-side validation ─────────────────────────
        String error = null;

        if (fullName.isEmpty() || email.isEmpty() || phone.isEmpty()
                || city.isEmpty() || password == null || password.isEmpty()) {
            error = "Please fill in all required fields.";

        } else if (!password.equals(confirm)) {
            error = "Passwords do not match.";

        } else if (agree == null) {
            error = "You must agree to the Terms of Service and Privacy Policy.";

        } else {
            try {
                if (registerDAO.emailExists(email)) {
                    error = "An account with that email already exists. Please sign in.";
                }
            } catch (SQLException e) {
                error = "Database error while checking email. Please try again.";
                e.printStackTrace();
            }
        }

        // ── 3. If validation failed, bounce back ──────────────
        if (error != null) {
            req.setAttribute("errorMessage", error);
            // Repopulate shared fields
            req.setAttribute("fullName", fullName);
            req.setAttribute("email",    email);
            req.setAttribute("phone",    phone);
            req.setAttribute("city",     city);
            // Repopulate role-specific fields so form doesn't reset
            repopulate(req, role);
            req.getRequestDispatcher("/WEB-INF/pages/Register.jsp").forward(req, resp);
            return;
        }

        // ── 4. Build model & persist ──────────────────────────
        try {
            boolean success;

            if ("shelter".equalsIgnoreCase(role)) {

                String shelterName     = trim(req.getParameter("shelterName"));
                String shelterType     = trim(req.getParameter("shelterType"));
                String operatingHours  = trim(req.getParameter("operatingHours"));
                String regNumber       = trim(req.getParameter("regNumber"));
                String address         = trim(req.getParameter("address"));
                String foodPreferences = trim(req.getParameter("foodPreferences"));
                Integer capacity       = parseIntOrNull(req.getParameter("capacity"));
                Integer mealsPerDay    = parseIntOrNull(req.getParameter("mealsPerDay"));

                Shelter shelter = new Shelter(
                    fullName, email, phone, city, password,
                    shelterName, shelterType, capacity, mealsPerDay,
                    operatingHours, regNumber, address, foodPreferences
                );
                success = registerDAO.registerShelter(shelter);

            } else {   // default → donor

                String orgName           = trim(req.getParameter("orgName"));
                String donorType         = trim(req.getParameter("donorType"));
                String donationFrequency = trim(req.getParameter("donationFrequency"));
                String avgQuantity       = trim(req.getParameter("avgQuantity"));
                String address           = trim(req.getParameter("address"));

                Donor donor = new Donor(
                    fullName, email, phone, city, password,
                    orgName, donorType, donationFrequency, avgQuantity, address
                );
                success = registerDAO.registerDonor(donor);
            }

            if (success) {
                // ✅ Registration complete — redirect to login
            	resp.sendRedirect(req.getContextPath() + "/login?registered=true");
            } else {
                req.setAttribute("errorMessage",
                    "Registration failed. Please try again.");
                repopulate(req, role);
                req.getRequestDispatcher("/WEB-INF/pages/Register.jsp").forward(req, resp);
            }

        } catch (SQLException e) {
            e.printStackTrace();
            req.setAttribute("errorMessage",
                "A database error occurred. Please try again later.");
            repopulate(req, role);
            req.getRequestDispatcher("/WEB-INF/pages/Register.jsp").forward(req, resp);
        }
    }

    // ── Helpers ───────────────────────────────────────────────

    /** Null-safe trim — returns empty string if param is null. */
    private String trim(String s) {
        return s == null ? "" : s.trim();
    }

    /** Parse integer; return null if blank or non-numeric. */
    private Integer parseIntOrNull(String s) {
        if (s == null || s.trim().isEmpty()) return null;
        try { return Integer.parseInt(s.trim()); }
        catch (NumberFormatException e) { return null; }
    }

    /** Re-set role-specific request attributes so the JSP can repopulate. */
    private void repopulate(HttpServletRequest req, String role) {
        if ("shelter".equalsIgnoreCase(role)) {
            req.setAttribute("shelterName",     trim(req.getParameter("shelterName")));
            req.setAttribute("address",         trim(req.getParameter("address")));
            req.setAttribute("capacity",        trim(req.getParameter("capacity")));
        } else {
            req.setAttribute("orgName",         trim(req.getParameter("orgName")));
            req.setAttribute("address",         trim(req.getParameter("address")));
        }
    }
}