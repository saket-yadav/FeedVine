package com.FeedVine.controller;

import com.FeedVine.dao.DonationDAO;
import com.FeedVine.model.LogisticsEntry;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/donor/logistics")
public class LogisticsController extends HttpServlet {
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
            List<LogisticsEntry> logistics = donationDAO.getLogisticsForDonor(donorId);
            req.setAttribute("logistics", logistics);
        } catch (SQLException e) {
            e.printStackTrace();
            req.setAttribute("dbError", "Could not load logistics data.");
        }

        req.getRequestDispatcher("/WEB-INF/pages/donor/logistics.jsp")
           .forward(req, resp);
    }
}