package com.FeedVine.controller;

import com.FeedVine.dao.ShelterDAO;
import com.FeedVine.model.Shelter;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/donor/shelters")
public class DonorSheltersController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private final ShelterDAO shelterDAO = new ShelterDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || !"donor".equals(session.getAttribute("role"))) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String search = req.getParameter("search");
        String sort = req.getParameter("sort");

        try {
            List<Shelter> shelters = shelterDAO.getShelters(search, sort);
            req.setAttribute("shelters", shelters);
            req.setAttribute("shelterCount", shelters.size());
            req.setAttribute("search", search == null ? "" : search.trim());
            req.setAttribute("sort", sort == null ? "name" : sort);
            req.setAttribute("donorFullName", session.getAttribute("userName"));
        } catch (SQLException e) {
            e.printStackTrace();
            req.setAttribute("dbError", "Could not load shelters from the database.");
            req.setAttribute("shelters", List.of());
            req.setAttribute("shelterCount", 0);
            req.setAttribute("search", search == null ? "" : search.trim());
            req.setAttribute("sort", sort == null ? "name" : sort);
            req.setAttribute("donorFullName", session.getAttribute("userName"));
        }

        req.getRequestDispatcher("/WEB-INF/pages/donor/shelters.jsp")
           .forward(req, resp);
    }
}
