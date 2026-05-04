package com.FeedVine.controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/donor/dashboard")
public class DonorDashboardController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // Session data set by LoginController is already available in JSP
        // via ${sessionScope.userName} etc. Load any donor-specific data here
        // later (e.g., recent donations, stats).

        req.getRequestDispatcher("/WEB-INF/pages/donor/dashboard.jsp")
           .forward(req, resp);
    }
}