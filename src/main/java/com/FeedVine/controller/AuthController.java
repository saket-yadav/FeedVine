package com.FeedVine.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet({"/Home", "/Impact", "/About"})
public class AuthController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public AuthController() {
        super();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String path = request.getServletPath();

        if (path.equals("/Home")) {
            request.getRequestDispatcher("/WEB-INF/pages/Home.jsp")
                   .forward(request, response);

        } else if (path.equals("/Impact")) {      
            request.getRequestDispatcher("/WEB-INF/pages/Impact.jsp")
                   .forward(request, response);

        } else if (path.equals("/About")) {     
            request.getRequestDispatcher("/WEB-INF/pages/About.jsp")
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
}