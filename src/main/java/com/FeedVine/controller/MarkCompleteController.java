package com.FeedVine.controller;

import com.FeedVine.dao.DonationDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/donor/donations/complete")
public class MarkCompleteController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final DonationDAO dao = new DonationDAO();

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
            int donationId = Integer.parseInt(req.getParameter("id"));
            dao.markCompleted(donationId, donorId);
        } catch (Exception e) {
            e.printStackTrace();
        }
        resp.sendRedirect(req.getContextPath() + "/donor/donations?success=Donation+marked+as+completed");
    }
}