package com.FeedVine.controller;

import com.FeedVine.dao.DonationDAO;
import com.FeedVine.model.Donation;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;

@WebServlet("/donor/donations/new")
public class NewDonationController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private final DonationDAO donationDAO = new DonationDAO();

    // ── GET: show the new-donation form ───────────────────────
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        guardSession(req, resp);
        req.getRequestDispatcher("/WEB-INF/pages/donor/new_donation.jsp")
           .forward(req, resp);
    }

    // ── POST: save new donation ───────────────────────────────
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        guardSession(req, resp);
        req.setCharacterEncoding("UTF-8");

        HttpSession session = req.getSession(false);
        int donorId = (int) session.getAttribute("userId");

        // ── Collect form fields ───────────────────────────────
        String title         = trim(req.getParameter("title"));
        String description   = trim(req.getParameter("description"));
        String category      = trim(req.getParameter("category"));
        String quantityStr   = trim(req.getParameter("quantity"));
        String quantityUnit  = trim(req.getParameter("quantityUnit"));
        String perishableStr = req.getParameter("isPerishable");
        String expiryDateStr = trim(req.getParameter("expiryDate"));
        String pickupAddress = trim(req.getParameter("pickupAddress"));
        String timeFrom      = trim(req.getParameter("pickupTimeFrom"));
        String timeTo        = trim(req.getParameter("pickupTimeTo"));

        // ── Validation ────────────────────────────────────────
        if (title.isEmpty() || quantityStr.isEmpty()) {
            req.setAttribute("error", "Title and quantity are required.");
            req.getRequestDispatcher("/WEB-INF/pages/donor/new_donation.jsp")
               .forward(req, resp);
            return;
        }

        double quantity;
        try {
            quantity = Double.parseDouble(quantityStr);
        } catch (NumberFormatException e) {
            req.setAttribute("error", "Quantity must be a valid number.");
            req.getRequestDispatcher("/WEB-INF/pages/donor/new_donation.jsp")
               .forward(req, resp);
            return;
        }

        // ── Build model ───────────────────────────────────────
        Donation d = new Donation();
        d.setDonorId(donorId);
        d.setTitle(title);
        d.setDescription(description);
        d.setCategory(category);
        d.setQuantity(quantity);
        d.setQuantityUnit(quantityUnit.isEmpty() ? "kg" : quantityUnit);
        d.setPerishable("on".equalsIgnoreCase(perishableStr) || "true".equalsIgnoreCase(perishableStr));
        d.setPickupAddress(pickupAddress);
        d.setPickupTimeFrom(timeFrom);
        d.setPickupTimeTo(timeTo);
        d.setImageFile(null);   // file upload can be added later

        if (!expiryDateStr.isEmpty()) {
            try {
                Date expiry = new SimpleDateFormat("yyyy-MM-dd").parse(expiryDateStr);
                d.setExpiryDate(expiry);
            } catch (Exception ignored) {}
        }

        // ── Persist ───────────────────────────────────────────
        try {
            boolean ok = donationDAO.insertDonation(d);
            if (ok) {
                resp.sendRedirect(req.getContextPath()
                    + "/donor/donations?success=Donation+posted+successfully");
            } else {
                req.setAttribute("error", "Could not save donation. Please try again.");
                req.getRequestDispatcher("/WEB-INF/pages/donor/new_donation.jsp")
                   .forward(req, resp);
            }
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Database error: " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/pages/donor/new_donation.jsp")
               .forward(req, resp);
        }
    }

    // ── Helpers ───────────────────────────────────────────────
    private void guardSession(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        HttpSession s = req.getSession(false);
        if (s == null || !"donor".equals(s.getAttribute("role"))) {
            resp.sendRedirect(req.getContextPath() + "/login");
        }
    }

    private String trim(String s) { return s == null ? "" : s.trim(); }
}