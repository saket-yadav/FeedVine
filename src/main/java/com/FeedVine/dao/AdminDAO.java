package com.FeedVine.dao;

import com.FeedVine.config.DBConnection;
import com.FeedVine.model.AdminStat;
import com.FeedVine.model.AdminUser;
import com.FeedVine.model.Donation;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class AdminDAO {

    public int getDonorCount() throws SQLException {
        return count("SELECT COUNT(*) FROM donor");
    }

    public int getShelterCount() throws SQLException {
        return count("SELECT COUNT(*) FROM shelter");
    }

    public int getTotalUsers() throws SQLException {
        return getDonorCount() + getShelterCount();
    }

    public int getActiveListingsCount() throws SQLException {
        return count("SELECT COUNT(*) FROM donation WHERE status = 'ACTIVE'");
    }

    public int getCompletedClaimsCount() throws SQLException {
        return count("SELECT COUNT(*) FROM donation WHERE status = 'COMPLETED'");
    }

    public int getOpenFoodRequestsCount() throws SQLException {
        return count("SELECT COUNT(*) FROM food_request WHERE status IN ('open', 'partially_met')");
    }

    public double getTotalCompletedKg() throws SQLException {
        String sql = """
            SELECT COALESCE(SUM(quantity), 0)
            FROM donation
            WHERE status = 'COMPLETED'
              AND quantity_unit = 'kg'
            """;
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            return rs.next() ? rs.getDouble(1) : 0;
        }
    }

    public List<AdminUser> getAllUsers(String search, String sort) throws SQLException {
        String orderBy = "name ASC";
        if ("name_desc".equals(sort)) {
            orderBy = "name DESC";
        } else if ("city".equals(sort)) {
            orderBy = "city ASC, name ASC";
        } else if ("role".equals(sort)) {
            orderBy = "role ASC, name ASC";
        } else if ("newest".equals(sort)) {
            orderBy = "created_at DESC";
        }

        String sql = """
            SELECT *
            FROM (
                SELECT id, 'Donor' AS role, full_name AS name, org_name AS organization_name,
                       email, phone, city, created_at
                FROM donor
                UNION ALL
                SELECT id, 'Shelter' AS role, full_name AS name, shelter_name AS organization_name,
                       email, phone, city, created_at
                FROM shelter
            ) users
            WHERE (? = ''
               OR LOWER(name) LIKE ?
               OR LOWER(COALESCE(organization_name, '')) LIKE ?
               OR LOWER(email) LIKE ?
               OR LOWER(city) LIKE ?
               OR LOWER(role) LIKE ?)
            ORDER BY %s
            """.formatted(orderBy);

        String q = search == null ? "" : search.trim().toLowerCase();
        String like = "%" + q + "%";
        List<AdminUser> users = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, q);
            ps.setString(2, like);
            ps.setString(3, like);
            ps.setString(4, like);
            ps.setString(5, like);
            ps.setString(6, like);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                users.add(mapUser(rs));
            }
        }
        return users;
    }

    public List<AdminUser> getRecentUsers(int limit) throws SQLException {
        String sql = """
            SELECT *
            FROM (
                SELECT id, 'Donor' AS role, full_name AS name, org_name AS organization_name,
                       email, phone, city, created_at
                FROM donor
                UNION ALL
                SELECT id, 'Shelter' AS role, full_name AS name, shelter_name AS organization_name,
                       email, phone, city, created_at
                FROM shelter
            ) users
            ORDER BY created_at DESC
            LIMIT ?
            """;
        List<AdminUser> users = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, limit);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                users.add(mapUser(rs));
            }
        }
        return users;
    }

    public List<Donation> getRecentDonations(int limit) throws SQLException {
        String sql = """
            SELECT d.*, donor.full_name AS donor_name
            FROM donation d
            JOIN donor ON donor.id = d.donor_id
            ORDER BY d.created_at DESC
            LIMIT ?
            """;
        List<Donation> donations = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, limit);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Donation d = new Donation();
                d.setId(rs.getInt("id"));
                d.setDonorId(rs.getInt("donor_id"));
                d.setTitle(rs.getString("title"));
                d.setCategory(rs.getString("category"));
                d.setQuantity(rs.getDouble("quantity"));
                d.setQuantityUnit(rs.getString("quantity_unit"));
                d.setStatus(rs.getString("status"));
                d.setCreatedAt(rs.getTimestamp("created_at"));
                d.setDonorName(rs.getString("donor_name"));
                donations.add(d);
            }
        }
        return donations;
    }

    public List<AdminStat> getUsersByCity() throws SQLException {
        String sql = """
            SELECT city, SUM(total_count) AS total_count
            FROM (
                SELECT city, COUNT(*) AS total_count FROM donor GROUP BY city
                UNION ALL
                SELECT city, COUNT(*) AS total_count FROM shelter GROUP BY city
            ) c
            GROUP BY city
            ORDER BY total_count DESC, city ASC
            LIMIT 8
            """;
        return queryCountStats(sql);
    }

    public List<AdminStat> getDonationsByCategory() throws SQLException {
        String sql = """
            SELECT COALESCE(category, 'other') AS label, COUNT(*) AS total_count
            FROM donation
            GROUP BY COALESCE(category, 'other')
            ORDER BY total_count DESC
            LIMIT 8
            """;
        return queryCountStats(sql);
    }

    public List<AdminStat> getDonationStatusBreakdown() throws SQLException {
        String sql = """
            SELECT status AS label, COUNT(*) AS total_count
            FROM donation
            GROUP BY status
            ORDER BY total_count DESC
            """;
        return queryCountStats(sql);
    }

    public List<AdminStat> getCompletedKgByCategory() throws SQLException {
        String sql = """
            SELECT COALESCE(category, 'other') AS label, COALESCE(SUM(quantity), 0) AS total_amount
            FROM donation
            WHERE status = 'COMPLETED'
              AND quantity_unit = 'kg'
            GROUP BY COALESCE(category, 'other')
            ORDER BY total_amount DESC
            LIMIT 8
            """;
        List<AdminStat> stats = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                stats.add(new AdminStat(rs.getString("label"), rs.getDouble("total_amount")));
            }
        }
        return stats;
    }

    public boolean deleteUser(String role, int userId) throws SQLException {
        if ("donor".equalsIgnoreCase(role)) {
            return deleteDonor(userId);
        }
        if ("shelter".equalsIgnoreCase(role)) {
            return deleteShelter(userId);
        }
        return false;
    }

    private boolean deleteDonor(int donorId) throws SQLException {
        String deleteLogistics = "DELETE l FROM logistics l JOIN donation d ON d.id = l.donation_id WHERE d.donor_id = ?";
        String deleteClaims = "DELETE dc FROM donation_claim dc JOIN donation d ON d.id = dc.donation_id WHERE d.donor_id = ?";
        String deleteDonations = "DELETE FROM donation WHERE donor_id = ?";
        String deleteDonor = "DELETE FROM donor WHERE id = ?";

        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);
            try {
                executeDelete(conn, deleteLogistics, donorId);
                executeDelete(conn, deleteClaims, donorId);
                executeDelete(conn, deleteDonations, donorId);
                int deleted = executeDelete(conn, deleteDonor, donorId);
                conn.commit();
                return deleted > 0;
            } catch (SQLException e) {
                conn.rollback();
                throw e;
            } finally {
                conn.setAutoCommit(true);
            }
        }
    }

    private boolean deleteShelter(int shelterId) throws SQLException {
        String updateClaimedDonations = """
            UPDATE donation d
            JOIN donation_claim dc ON dc.donation_id = d.id
            SET d.status = 'ACTIVE'
            WHERE dc.shelter_id = ?
              AND d.status = 'CLAIMED'
            """;
        String deleteLogistics = "DELETE FROM logistics WHERE shelter_id = ?";
        String deleteClaims = "DELETE FROM donation_claim WHERE shelter_id = ?";
        String deleteNotifications = "DELETE FROM shelter_notification WHERE shelter_id = ?";
        String deleteRequests = "DELETE FROM food_request WHERE shelter_id = ?";
        String deleteShelter = "DELETE FROM shelter WHERE id = ?";

        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);
            try {
                executeDelete(conn, updateClaimedDonations, shelterId);
                executeDelete(conn, deleteLogistics, shelterId);
                executeDelete(conn, deleteClaims, shelterId);
                executeDelete(conn, deleteNotifications, shelterId);
                executeDelete(conn, deleteRequests, shelterId);
                int deleted = executeDelete(conn, deleteShelter, shelterId);
                conn.commit();
                return deleted > 0;
            } catch (SQLException e) {
                conn.rollback();
                throw e;
            } finally {
                conn.setAutoCommit(true);
            }
        }
    }

    private int count(String sql) throws SQLException {
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            return rs.next() ? rs.getInt(1) : 0;
        }
    }

    private List<AdminStat> queryCountStats(String sql) throws SQLException {
        List<AdminStat> stats = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                stats.add(new AdminStat(rs.getString("label"), rs.getInt("total_count")));
            }
        }
        return stats;
    }

    private int executeDelete(Connection conn, String sql, int id) throws SQLException {
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate();
        }
    }

    private AdminUser mapUser(ResultSet rs) throws SQLException {
        AdminUser user = new AdminUser();
        user.setId(rs.getInt("id"));
        user.setRole(rs.getString("role"));
        user.setName(rs.getString("name"));
        user.setOrganizationName(rs.getString("organization_name"));
        user.setEmail(rs.getString("email"));
        user.setPhone(rs.getString("phone"));
        user.setCity(rs.getString("city"));
        user.setCreatedAt(rs.getTimestamp("created_at"));
        return user;
    }
}
