package com.FeedVine.controller;

import com.FeedVine.dao.LoginDAO;
import com.FeedVine.dao.ShelterDashboardDAO;
import com.FeedVine.model.Donation;
import com.FeedVine.model.Shelter;
import com.FeedVine.model.ShelterClaim;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/shelter/dashboard")
public class ShelterDashboardController extends HttpServlet {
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
            Donation nearbyListing = shelterDashboardDAO.getLatestAvailableDonationForShelter(shelterId);

            int activeClaimsCount = shelterDashboardDAO.getActiveClaimsCount(shelterId);
            int unreadNotificationCount = shelterDashboardDAO.getUnreadNotificationCount(shelterId);

            req.setAttribute("shelter", shelter);
            req.setAttribute("shelterUserName", shelter != null ? shelter.getFullName() : session.getAttribute("userName"));
            req.setAttribute("shelterName", shelter != null ? shelter.getShelterName() : session.getAttribute("shelterName"));
            req.setAttribute("shelterTier", resolveTier(shelter));
            req.setAttribute("activeClaimsCount", activeClaimsCount);
            req.setAttribute("unreadNotificationCount", unreadNotificationCount);
            req.setAttribute("currentClaims", currentClaims);
            req.setAttribute("claimHistory", claimHistory);
            req.setAttribute("showNearbyAlert", nearbyListing != null);

            if (nearbyListing != null) {
                req.setAttribute("nearbyListingId", nearbyListing.getId());
                req.setAttribute("nearbyListingTitle", nearbyListing.getTitle());
                req.setAttribute("nearbyDonor", nearbyListing.getShelterName());
                req.setAttribute("nearbyDistance", "near your city");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            req.setAttribute("dbError", "Could not load shelter dashboard data.");
            req.setAttribute("showNearbyAlert", false);
        }

        req.getRequestDispatcher("/WEB-INF/pages/shelter/dashboard.jsp")
           .forward(req, resp);
    }

    private String resolveTier(Shelter shelter) {
        if (shelter == null || shelter.getCapacity() == null) {
            return "Registered Shelter";
        }
        if (shelter.getCapacity() >= 200) {
            return "Large Shelter";
        }
        if (shelter.getCapacity() >= 75) {
            return "Mid-size Shelter";
        }
        return "Community Shelter";
    }
}
