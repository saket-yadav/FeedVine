package com.FeedVine.controller;

import com.FeedVine.dao.PublicDataDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet({"/Home", "/Impact", "/About", "/Browse"})
public class AuthController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final PublicDataDAO publicDataDAO = new PublicDataDAO();

    public AuthController() {
        super();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String path = request.getServletPath();

        try {
            loadPublicStats(request);
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("dbError", "Could not load live platform data.");
        }

        if (path.equals("/Home")) {
            try {
                request.setAttribute("recentDonations", publicDataDAO.getRecentActiveDonations(6));
                request.setAttribute("categoryStats", publicDataDAO.getDonationCategories());
            } catch (SQLException e) {
                e.printStackTrace();
                request.setAttribute("dbError", "Could not load live home data.");
            }
            request.getRequestDispatcher("/WEB-INF/pages/Home.jsp")
                   .forward(request, response);

        } else if (path.equals("/Impact")) {      
            try {
                request.setAttribute("cityStats", publicDataDAO.getUsersByCity());
                request.setAttribute("categoryStats", publicDataDAO.getDonationCategories());
            } catch (SQLException e) {
                e.printStackTrace();
                request.setAttribute("dbError", "Could not load live impact data.");
            }
            request.getRequestDispatcher("/WEB-INF/pages/Impact.jsp")
                   .forward(request, response);

        } else if (path.equals("/About")) {     
            try {
                request.setAttribute("cityStats", publicDataDAO.getUsersByCity());
            } catch (SQLException e) {
                e.printStackTrace();
                request.setAttribute("dbError", "Could not load live about data.");
            }
            request.getRequestDispatcher("/WEB-INF/pages/About.jsp")
                   .forward(request, response);

        } else if (path.equals("/Browse")) {
            String search = request.getParameter("q");
            String category = request.getParameter("category");
            try {
                request.setAttribute("donations", publicDataDAO.getActiveDonations(search, category));
                request.setAttribute("categoryStats", publicDataDAO.getDonationCategories());
                request.setAttribute("q", search == null ? "" : search.trim());
                request.setAttribute("selectedCategory", category == null ? "" : category.trim());
            } catch (SQLException e) {
                e.printStackTrace();
                request.setAttribute("dbError", "Could not load available donations.");
            }
            request.getRequestDispatcher("/WEB-INF/pages/Browse.jsp")
                   .forward(request, response);

        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }

    private void loadPublicStats(HttpServletRequest request) throws SQLException {
        double completedKg = publicDataDAO.getCompletedKg();
        int completedClaims = publicDataDAO.getCompletedClaimsCount();
        int estimatedMeals = (int) Math.round(completedKg * 2);

        request.setAttribute("donorCount", publicDataDAO.getDonorCount());
        request.setAttribute("shelterCount", publicDataDAO.getShelterCount());
        request.setAttribute("activeListings", publicDataDAO.getActiveListingsCount());
        request.setAttribute("completedClaims", completedClaims);
        request.setAttribute("claimedClaims", publicDataDAO.getClaimedClaimsCount());
        request.setAttribute("completedKg", String.format("%.1f", completedKg));
        request.setAttribute("estimatedMeals", estimatedMeals);
    }
}
