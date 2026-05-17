package com.FeedVine.controller;

import com.FeedVine.dao.DonationDAO;
import com.FeedVine.model.Donation;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/donor/donations")
public class DonationsController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private final DonationDAO donationDAO = new DonationDAO();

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
            List<Donation> donations = donationDAO.getAllDonations(donorId);
            req.setAttribute("donations", donations);

            // Pass success message from redirect
            String success = req.getParameter("success");
            if (success != null && !success.isEmpty()) {
                req.setAttribute("successMessage", success);
            }
        } catch (SQLException e) {
            e.printStackTrace();
            req.setAttribute("dbError", "Could not load donations.");
        }

        req.getRequestDispatcher("/WEB-INF/pages/donor/donations.jsp")
           .forward(req, resp);
    }
}