package com.FeedVine.controller;

import com.FeedVine.dao.AdminDAO;

import java.io.IOException;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/admin/dashboard")
public class AdminDashboardController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final AdminDAO adminDAO = new AdminDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        try {
            req.setAttribute("totalUsers", adminDAO.getTotalUsers());
            req.setAttribute("donorCount", adminDAO.getDonorCount());
            req.setAttribute("shelterCount", adminDAO.getShelterCount());
            req.setAttribute("activeListings", adminDAO.getActiveListingsCount());
            req.setAttribute("completedClaims", adminDAO.getCompletedClaimsCount());
            req.setAttribute("openRequests", adminDAO.getOpenFoodRequestsCount());
            req.setAttribute("totalCompletedKg", String.format("%.1f", adminDAO.getTotalCompletedKg()));
            req.setAttribute("recentUsers", adminDAO.getRecentUsers(6));
            req.setAttribute("recentDonations", adminDAO.getRecentDonations(6));
            req.setAttribute("cityStats", adminDAO.getUsersByCity());
            req.setAttribute("categoryStats", adminDAO.getDonationsByCategory());
        } catch (SQLException e) {
            e.printStackTrace();
            req.setAttribute("dbError", "Could not load admin dashboard data.");
        }

        req.getRequestDispatcher("/WEB-INF/pages/admin/dashboard.jsp")
           .forward(req, resp);
    }
}
