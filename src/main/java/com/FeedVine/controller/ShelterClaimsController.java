package com.FeedVine.controller;

import com.FeedVine.dao.LoginDAO;
import com.FeedVine.dao.ShelterDashboardDAO;
import com.FeedVine.model.Shelter;
import com.FeedVine.model.ShelterClaim;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet({"/shelter/claims", "/shelter/claims/history"})
public class ShelterClaimsController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private final ShelterDashboardDAO shelterDashboardDAO = new ShelterDashboardDAO();
    private final LoginDAO loginDAO = new LoginDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || !"shelter".equals(session.getAttribute("role"))) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        int shelterId = (int) session.getAttribute("userId");

        try {
            Shelter shelter = loginDAO.findShelterByEmail((String) session.getAttribute("userEmail"));
            List<ShelterClaim> currentClaims = shelterDashboardDAO.getCurrentClaims(shelterId);
            List<ShelterClaim> claimHistory = shelterDashboardDAO.getClaimHistory(shelterId);

            req.setAttribute("shelter", shelter);
            req.setAttribute("shelterUserName", shelter != null ? shelter.getFullName() : session.getAttribute("userName"));
            req.setAttribute("shelterName", shelter != null ? shelter.getShelterName() : session.getAttribute("shelterName"));
            req.setAttribute("currentClaims", currentClaims);
            req.setAttribute("claimHistory", claimHistory);
        } catch (SQLException e) {
            e.printStackTrace();
            req.setAttribute("dbError", "Could not load your claims.");
        }

        req.getRequestDispatcher("/WEB-INF/pages/shelter/claims.jsp")
           .forward(req, resp);
    }
}
