package com.FeedVine.dao;

import com.FeedVine.config.DBConnection;
import com.FeedVine.model.Donation;
import com.FeedVine.model.LogisticsEntry;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class DonationDAO {

    // ── Insert new donation ───────────────────────────────────
    public boolean insertDonation(Donation d) throws SQLException {
        String sql = """
            INSERT INTO donation
              (donor_id, title, description, category, quantity, quantity_unit,
               is_perishable, expiry_date, pickup_address, pickup_time_from,
               pickup_time_to, status, image_file)
            VALUES (?,?,?,?,?,?,?,?,?,?,?,'ACTIVE',?)
            """;
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, d.getDonorId());
            ps.setString(2, d.getTitle());
            ps.setString(3, d.getDescription());
            ps.setString(4, d.getCategory());
            ps.setDouble(5, d.getQuantity());
            ps.setString(6, d.getQuantityUnit());
            ps.setBoolean(7, d.isPerishable());
            ps.setDate(8, d.getExpiryDate() != null ? new java.sql.Date(d.getExpiryDate().getTime()) : null);
            ps.setString(9, d.getPickupAddress());
            ps.setString(10, d.getPickupTimeFrom());
            ps.setString(11, d.getPickupTimeTo());
            ps.setString(12, d.getImageFile());

            return ps.executeUpdate() > 0;
        }
    }

    // ── Active listings for a donor ───────────────────────────
    public List<Donation> getActiveDonations(int donorId) throws SQLException {
        String sql = """
            SELECT * FROM donation
            WHERE donor_id = ? AND status = 'ACTIVE'
            ORDER BY created_at DESC
            """;
        return queryList(sql, donorId);
    }

    // ── All donations for a donor (Donations page) ────────────
    public List<Donation> getAllDonations(int donorId) throws SQLException {
        String sql = """
            SELECT d.*, s.shelter_name
            FROM donation d
            LEFT JOIN donation_claim dc ON dc.donation_id = d.id
            LEFT JOIN shelter s ON s.id = dc.shelter_id
            WHERE d.donor_id = ?
            ORDER BY d.created_at DESC
            """;
        List<Donation> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, donorId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Donation don = map(rs);
                try { don.setShelterName(rs.getString("shelter_name")); } catch (Exception ignored) {}
                list.add(don);
            }
        }
        return list;
    }

    // ── Donation history (completed / claimed) ────────────────
    public List<Donation> getDonationHistory(int donorId) throws SQLException {
        String sql = """
            SELECT d.*, s.shelter_name
            FROM donation d
            LEFT JOIN donation_claim dc ON dc.donation_id = d.id
            LEFT JOIN shelter s ON s.id = dc.shelter_id
            WHERE d.donor_id = ? AND d.status IN ('COMPLETED','CLAIMED')
            ORDER BY d.updated_at DESC
            LIMIT 10
            """;
        List<Donation> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, donorId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Donation don = map(rs);
                try { don.setShelterName(rs.getString("shelter_name")); } catch (Exception ignored) {}
                list.add(don);
            }
        }
        return list;
    }

    // ── Total food saved (kg) for donor ──────────────────────
    public double getTotalFoodSaved(int donorId) throws SQLException {
        String sql = """
            SELECT COALESCE(SUM(quantity),0) FROM donation
            WHERE donor_id = ? AND quantity_unit='kg' AND status IN ('COMPLETED','CLAIMED')
            """;
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, donorId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getDouble(1);
        }
        return 0;
    }

    // ── Families helped  (rough estimate: 5 kg = 1 family) ───
    public int getFamiliesHelped(int donorId) throws SQLException {
        return (int) (getTotalFoodSaved(donorId) / 5);
    }

    // ── Total completed donations count ──────────────────────
    public int getTotalDonationsCount(int donorId) throws SQLException {
        String sql = "SELECT COUNT(*) FROM donation WHERE donor_id=? AND status IN ('COMPLETED','CLAIMED')";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, donorId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);
        }
        return 0;
    }

    // ── Mark donation as claimed ──────────────────────────────
    public boolean markClaimed(int donationId, int donorId) throws SQLException {
        String sql = "UPDATE donation SET status='CLAIMED' WHERE id=? AND donor_id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, donationId);
            ps.setInt(2, donorId);
            return ps.executeUpdate() > 0;
        }
    }

    // ── Mark donation as completed ────────────────────────────
    public boolean markCompleted(int donationId, int donorId) throws SQLException {
        String sql = "UPDATE donation SET status='COMPLETED' WHERE id=? AND donor_id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, donationId);
            ps.setInt(2, donorId);
            return ps.executeUpdate() > 0;
        }
    }

    // ── Get single donation ───────────────────────────────────
    public Donation getDonationById(int id) throws SQLException {
        String sql = "SELECT * FROM donation WHERE id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return map(rs);
        }
        return null;
    }

    // ── Update donation ───────────────────────────────────────
    public boolean updateDonation(Donation d) throws SQLException {
        String sql = """
            UPDATE donation SET
              title=?, description=?, category=?, quantity=?, quantity_unit=?,
              is_perishable=?, expiry_date=?, pickup_address=?,
              pickup_time_from=?, pickup_time_to=?
            WHERE id=? AND donor_id=?
            """;
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, d.getTitle());
            ps.setString(2, d.getDescription());
            ps.setString(3, d.getCategory());
            ps.setDouble(4, d.getQuantity());
            ps.setString(5, d.getQuantityUnit());
            ps.setBoolean(6, d.isPerishable());
            ps.setDate(7, d.getExpiryDate() != null ? new java.sql.Date(d.getExpiryDate().getTime()) : null);
            ps.setString(8, d.getPickupAddress());
            ps.setString(9, d.getPickupTimeFrom());
            ps.setString(10, d.getPickupTimeTo());
            ps.setInt(11, d.getId());
            ps.setInt(12, d.getDonorId());
            return ps.executeUpdate() > 0;
        }
    }

    // ── Logistics for a donor ─────────────────────────────────
    public List<LogisticsEntry> getLogisticsForDonor(int donorId) throws SQLException {
        String sql = """
            SELECT l.*, d.title AS donation_title, s.shelter_name
            FROM logistics l
            JOIN donation d ON d.id = l.donation_id
            LEFT JOIN shelter s ON s.id = l.shelter_id
            WHERE l.donor_id = ?
            ORDER BY l.created_at DESC
            """;
        List<LogisticsEntry> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, donorId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                LogisticsEntry e = new LogisticsEntry();
                e.setId(rs.getInt("id"));
                e.setDonationId(rs.getInt("donation_id"));
                e.setDonationTitle(rs.getString("donation_title"));
                e.setShelterName(rs.getString("shelter_name"));
                e.setPickupAddress(rs.getString("pickup_address"));
                e.setDeliveryAddress(rs.getString("delivery_address"));
                e.setDriverName(rs.getString("driver_name"));
                e.setDriverPhone(rs.getString("driver_phone"));
                e.setVehicleNumber(rs.getString("vehicle_number"));
                e.setPickupScheduled(rs.getTimestamp("pickup_scheduled"));
                e.setStatus(rs.getString("status"));
                e.setNotes(rs.getString("notes"));
                list.add(e);
            }
        }
        return list;
    }

    // ── Private helpers ───────────────────────────────────────
    private List<Donation> queryList(String sql, int donorId) throws SQLException {
        List<Donation> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, donorId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(map(rs));
        }
        return list;
    }

    private Donation map(ResultSet rs) throws SQLException {
        Donation d = new Donation();
        d.setId(rs.getInt("id"));
        d.setDonorId(rs.getInt("donor_id"));
        d.setTitle(rs.getString("title"));
        d.setDescription(rs.getString("description"));
        d.setCategory(rs.getString("category"));
        d.setQuantity(rs.getDouble("quantity"));
        d.setQuantityUnit(rs.getString("quantity_unit"));
        d.setPerishable(rs.getBoolean("is_perishable"));
        java.sql.Date exp = rs.getDate("expiry_date");
        if (exp != null) d.setExpiryDate(new java.util.Date(exp.getTime()));
        d.setPickupAddress(rs.getString("pickup_address"));
        d.setPickupTimeFrom(rs.getString("pickup_time_from"));
        d.setPickupTimeTo(rs.getString("pickup_time_to"));
        d.setStatus(rs.getString("status"));
        d.setImageFile(rs.getString("image_file"));
        d.setCreatedAt(rs.getTimestamp("created_at"));
        return d;
    }
}