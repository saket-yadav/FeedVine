package com.FeedVine.controller;

import com.FeedVine.dao.LoginDAO;
import com.FeedVine.model.Shelter;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet({"/shelter/profile", "/shelter/settings"})
public class ShelterProfileController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private final LoginDAO loginDAO = new LoginDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || !"shelter".equals(session.getAttribute("role"))) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        try {
            Shelter shelter = loginDAO.findShelterByEmail((String) session.getAttribute("userEmail"));
            req.setAttribute("shelter", shelter);
            req.setAttribute("shelterUserName", shelter != null ? shelter.getFullName() : session.getAttribute("userName"));
            req.setAttribute("shelterName", shelter != null ? shelter.getShelterName() : session.getAttribute("shelterName"));
            req.setAttribute("settingsMode", req.getServletPath().endsWith("/settings"));
        } catch (SQLException e) {
            e.printStackTrace();
            req.setAttribute("dbError", "Could not load shelter profile.");
        }

        req.getRequestDispatcher("/WEB-INF/pages/shelter/profile.jsp")
           .forward(req, resp);
    }
}
