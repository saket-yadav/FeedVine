package com.FeedVine.dao;

import com.FeedVine.config.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class PasswordResetDAO {

    public boolean emailExists(String role, String email) throws SQLException {
        String table = resolveTable(role);
        if (table == null) {
            return false;
        }

        String sql = "SELECT 1 FROM " + table + " WHERE email = ? LIMIT 1";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();
            return rs.next();
        }
    }

    public boolean updatePassword(String role, String email, String hashedPassword) throws SQLException {
        String table = resolveTable(role);
        if (table == null) {
            return false;
        }

        String sql = "UPDATE " + table + " SET password = ? WHERE email = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, hashedPassword);
            ps.setString(2, email);
            return ps.executeUpdate() > 0;
        }
    }

    private String resolveTable(String role) {
        if ("donor".equalsIgnoreCase(role)) {
            return "donor";
        }
        if ("shelter".equalsIgnoreCase(role)) {
            return "shelter";
        }
        return null;
    }
}
