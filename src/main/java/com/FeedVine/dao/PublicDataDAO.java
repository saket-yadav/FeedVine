package com.FeedVine.dao;

import com.FeedVine.config.DBConnection;
import com.FeedVine.model.AdminStat;
import com.FeedVine.model.Donation;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class PublicDataDAO {

    public int getDonorCount() throws SQLException {
        return count("SELECT COUNT(*) FROM donor");
    }

    public int getShelterCount() throws SQLException {
        return count("SELECT COUNT(*) FROM shelter");
    }

    public int getActiveListingsCount() throws SQLException {
        return count("SELECT COUNT(*) FROM donation WHERE status = 'ACTIVE'");
    }

    public int getCompletedClaimsCount() throws SQLException {
        return count("SELECT COUNT(*) FROM donation WHERE status = 'COMPLETED'");
    }

    public int getClaimedClaimsCount() throws SQLException {
        return count("SELECT COUNT(*) FROM donation WHERE status = 'CLAIMED'");
    }

    public double getCompletedKg() throws SQLException {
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

    public List<Donation> getActiveDonations(String search, String category) throws SQLException {
        String sql = """
            SELECT d.*, donor.full_name AS donor_name, donor.city AS donor_city
            FROM donation d
            JOIN donor ON donor.id = d.donor_id
            WHERE d.status = 'ACTIVE'
              AND (? = '' OR LOWER(d.title) LIKE ? OR LOWER(COALESCE(d.description, '')) LIKE ?
                   OR LOWER(COALESCE(d.category, '')) LIKE ? OR LOWER(donor.full_name) LIKE ?
                   OR LOWER(donor.city) LIKE ?)
              AND (? = '' OR LOWER(COALESCE(d.category, '')) = ?)
            ORDER BY
              CASE WHEN d.expiry_date IS NULL THEN 1 ELSE 0 END,
              d.expiry_date ASC,
              d.created_at DESC
            """;
        String q = search == null ? "" : search.trim().toLowerCase();
        String cat = category == null ? "" : category.trim().toLowerCase();
        String like = "%" + q + "%";

        List<Donation> donations = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, q);
            ps.setString(2, like);
            ps.setString(3, like);
            ps.setString(4, like);
            ps.setString(5, like);
            ps.setString(6, like);
            ps.setString(7, cat);
            ps.setString(8, cat);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                donations.add(mapDonation(rs));
            }
        }
        return donations;
    }

    public List<Donation> getRecentActiveDonations(int limit) throws SQLException {
        String sql = """
            SELECT d.*, donor.full_name AS donor_name, donor.city AS donor_city
            FROM donation d
            JOIN donor ON donor.id = d.donor_id
            WHERE d.status = 'ACTIVE'
            ORDER BY d.created_at DESC
            LIMIT ?
            """;
        List<Donation> donations = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, limit);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                donations.add(mapDonation(rs));
            }
        }
        return donations;
    }

    public List<AdminStat> getDonationCategories() throws SQLException {
        String sql = """
            SELECT COALESCE(category, 'other') AS label, COUNT(*) AS total_count
            FROM donation
            WHERE status = 'ACTIVE'
            GROUP BY COALESCE(category, 'other')
            ORDER BY total_count DESC, label ASC
            """;
        return queryStats(sql);
    }

    public List<AdminStat> getUsersByCity() throws SQLException {
        String sql = """
            SELECT city AS label, SUM(total_count) AS total_count
            FROM (
                SELECT city, COUNT(*) AS total_count FROM donor GROUP BY city
                UNION ALL
                SELECT city, COUNT(*) AS total_count FROM shelter GROUP BY city
            ) c
            GROUP BY city
            ORDER BY total_count DESC, label ASC
            LIMIT 6
            """;
        return queryStats(sql);
    }

    private int count(String sql) throws SQLException {
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            return rs.next() ? rs.getInt(1) : 0;
        }
    }

    private List<AdminStat> queryStats(String sql) throws SQLException {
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

    private Donation mapDonation(ResultSet rs) throws SQLException {
        Donation d = new Donation();
        d.setId(rs.getInt("id"));
        d.setDonorId(rs.getInt("donor_id"));
        d.setTitle(rs.getString("title"));
        d.setDescription(rs.getString("description"));
        d.setCategory(rs.getString("category"));
        d.setQuantity(rs.getDouble("quantity"));
        d.setQuantityUnit(rs.getString("quantity_unit"));
        d.setPerishable(rs.getBoolean("is_perishable"));
        java.sql.Date expiry = rs.getDate("expiry_date");
        if (expiry != null) {
            d.setExpiryDate(new java.util.Date(expiry.getTime()));
        }
        d.setPickupAddress(rs.getString("pickup_address"));
        d.setPickupTimeFrom(rs.getString("pickup_time_from"));
        d.setPickupTimeTo(rs.getString("pickup_time_to"));
        d.setStatus(rs.getString("status"));
        d.setImageFile(rs.getString("image_file"));
        d.setCreatedAt(rs.getTimestamp("created_at"));
        d.setDonorName(rs.getString("donor_name"));
        try {
            d.setShelterName(rs.getString("donor_city"));
        } catch (SQLException ignored) {}
        return d;
    }
}
