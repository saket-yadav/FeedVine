package com.FeedVine.controller;

import com.FeedVine.dao.ShelterDashboardDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/shelter/claim")
public class ShelterClaimDonationController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private final ShelterDashboardDAO shelterDashboardDAO = new ShelterDashboardDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || !"shelter".equals(session.getAttribute("role"))) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        int shelterId = (int) session.getAttribute("userId");
        int donationId = parseId(req.getParameter("id"));

        if (donationId <= 0) {
            session.setAttribute("flashError", "Invalid donation selected.");
            resp.sendRedirect(req.getContextPath() + "/shelter/find");
            return;
        }

        try {
            boolean claimed = shelterDashboardDAO.claimDonation(shelterId, donationId);
            session.setAttribute(claimed ? "flashSuccess" : "flashError",
                    claimed ? "Donation claimed successfully." : "This donation is no longer available.");
        } catch (SQLException e) {
            e.printStackTrace();
            session.setAttribute("flashError", "Database error while claiming the donation.");
        }

        resp.sendRedirect(req.getContextPath() + "/shelter/find");
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        doPost(req, resp);
    }

    private int parseId(String raw) {
        try {
            return Integer.parseInt(raw);
        } catch (NumberFormatException e) {
            return 0;
        }
    }
}
