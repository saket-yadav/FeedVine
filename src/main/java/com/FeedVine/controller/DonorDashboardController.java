package com.FeedVine.controller;

import com.FeedVine.dao.DonationDAO;
import com.FeedVine.dao.LoginDAO;
import com.FeedVine.model.Donation;
import com.FeedVine.model.Donor;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/donor/dashboard")
public class DonorDashboardController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private final DonationDAO donationDAO = new DonationDAO();
    private final LoginDAO    loginDAO    = new LoginDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || !"donor".equals(session.getAttribute("role"))) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        int donorId = (int) session.getAttribute("userId");

        try {
            // ── Donor profile ──────────────────────────────────
            Donor donor = loginDAO.findDonorByEmail((String) session.getAttribute("userEmail"));

            // ── Impact stats ───────────────────────────────────
            double totalFoodSaved    = donationDAO.getTotalFoodSaved(donorId);
            int    familiesHelped    = donationDAO.getFamiliesHelped(donorId);
            int    totalDonations    = donationDAO.getTotalDonationsCount(donorId);

            // ── Milestone progress (Bronze=10, Silver=25, Gold=50 donations) ──
            String nextMilestone;
            int    milestoneTarget;
            if (totalDonations < 10) {
                nextMilestone   = "Bronze Badge Donor";
                milestoneTarget = 10;
            } else if (totalDonations < 25) {
                nextMilestone   = "Silver Badge Donor";
                milestoneTarget = 25;
            } else if (totalDonations < 50) {
                nextMilestone   = "Gold Badge Donor";
                milestoneTarget = 50;
            } else {
                nextMilestone   = "Platinum Badge Donor";
                milestoneTarget = 100;
            }
            int milestoneProgress = Math.min(100,
                (int) ((totalDonations * 100.0) / milestoneTarget));

            // ── Active listings (max 4 for dashboard) ─────────
            List<Donation> activeListings = donationDAO.getActiveDonations(donorId);

            // ── Recent donation history ────────────────────────
            List<Donation> donationHistory = donationDAO.getDonationHistory(donorId);

            // ── Set request attributes ─────────────────────────
            req.setAttribute("donor",             donor);
            req.setAttribute("donorName",         donor != null ? donor.getFullName().split(" ")[0] : "");
            req.setAttribute("donorFullName",     donor != null ? donor.getFullName() : "");
            req.setAttribute("donorTier",         resolveTier(totalDonations));
            req.setAttribute("totalFoodSaved",    String.format("%.1f", totalFoodSaved));
            req.setAttribute("familiesHelped",    familiesHelped);
            req.setAttribute("nextMilestone",     nextMilestone);
            req.setAttribute("milestoneProgress", milestoneProgress);
            req.setAttribute("activeListings",    activeListings);
            req.setAttribute("donationHistory",   donationHistory);

        } catch (SQLException e) {
            e.printStackTrace();
            req.setAttribute("dbError", "Could not load dashboard data.");
        }

        req.getRequestDispatcher("/WEB-INF/pages/donor/dashboard.jsp")
           .forward(req, resp);
    }

    private String resolveTier(int count) {
        if (count >= 50)  return "Gold Donor";
        if (count >= 25)  return "Silver Donor";
        if (count >= 10)  return "Bronze Donor";
        return "Registered Donor";
    }
}