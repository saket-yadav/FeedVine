package com.FeedVine.controller;

import com.FeedVine.dao.AdminDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/admin/analytics")
public class AdminAnalyticsController extends HttpServlet {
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
            req.setAttribute("cityStats", adminDAO.getUsersByCity());
            req.setAttribute("categoryStats", adminDAO.getDonationsByCategory());
            req.setAttribute("statusStats", adminDAO.getDonationStatusBreakdown());
            req.setAttribute("completedKgByCategory", adminDAO.getCompletedKgByCategory());
        } catch (SQLException e) {
            e.printStackTrace();
            req.setAttribute("dbError", "Could not load analytics data.");
        }

        req.getRequestDispatcher("/WEB-INF/pages/admin/analytics.jsp")
           .forward(req, resp);
    }
}
