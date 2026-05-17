// ── MarkClaimedController.java ────────────────────────────────────────────────
package com.FeedVine.controller;

import com.FeedVine.dao.DonationDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/donor/donations/claim")
public class MarkClaimedController extends HttpServlet {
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
        String idStr = req.getParameter("id");

        try {
            int donationId = Integer.parseInt(idStr);
            dao.markClaimed(donationId, donorId);
        } catch (Exception e) {
            e.printStackTrace();
        }
        resp.sendRedirect(req.getContextPath() + "/donor/donations");
    }
}