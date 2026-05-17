package com.FeedVine.controller;

import com.FeedVine.dao.AdminDAO;
import com.FeedVine.model.AdminUser;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/admin/users")
public class AdminUsersController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final AdminDAO adminDAO = new AdminDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String search = trim(req.getParameter("q"));
        String sort = trim(req.getParameter("sort"));

        try {
            List<AdminUser> users = adminDAO.getAllUsers(search, sort);
            req.setAttribute("users", users);
            req.setAttribute("q", search);
            req.setAttribute("sort", sort.isEmpty() ? "name_asc" : sort);
        } catch (SQLException e) {
            e.printStackTrace();
            req.setAttribute("dbError", "Could not load users.");
        }

        req.getRequestDispatcher("/WEB-INF/pages/admin/users.jsp")
           .forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = trim(req.getParameter("action"));
        String role = trim(req.getParameter("role"));
        int userId = parseId(req.getParameter("id"));

        HttpSession session = req.getSession();
        if (!"delete".equals(action) || userId <= 0 || role.isEmpty()) {
            session.setAttribute("flashError", "Invalid user action.");
            resp.sendRedirect(req.getContextPath() + "/admin/users");
            return;
        }

        try {
            boolean deleted = adminDAO.deleteUser(role, userId);
            session.setAttribute(deleted ? "flashSuccess" : "flashError",
                    deleted ? "User deleted successfully." : "Could not delete that user.");
        } catch (SQLException e) {
            e.printStackTrace();
            session.setAttribute("flashError", "Database error while deleting user.");
        }

        resp.sendRedirect(req.getContextPath() + "/admin/users");
    }

    private String trim(String value) {
        return value == null ? "" : value.trim();
    }

    private int parseId(String raw) {
        try {
            return Integer.parseInt(raw);
        } catch (NumberFormatException e) {
            return 0;
        }
    }
}
