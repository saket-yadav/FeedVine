package com.FeedVine.dao;

import com.FeedVine.config.DBConnection;
import com.FeedVine.model.Donation;
import com.FeedVine.model.ShelterClaim;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

public class ShelterDashboardDAO {

    public List<ShelterClaim> getCurrentClaims(int shelterId) throws SQLException {
        String sql = """
            SELECT dc.id AS claim_id, dc.claimed_at,
                   d.id AS donation_id, d.donor_id, d.title, d.category,
                   d.quantity, d.quantity_unit, d.is_perishable, d.expiry_date,
                   d.pickup_address, d.pickup_time_from, d.pickup_time_to,
                   d.status, d.image_file, d.updated_at,
                   donor.full_name AS donor_name
            FROM donation_claim dc
            JOIN donation d ON d.id = dc.donation_id
            JOIN donor ON donor.id = d.donor_id
            WHERE dc.shelter_id = ?
              AND d.status = 'CLAIMED'
            ORDER BY COALESCE(d.expiry_date, DATE(d.created_at)) ASC, dc.claimed_at DESC
            LIMIT 6
            """;
        return queryClaims(sql, shelterId);
    }

    public List<ShelterClaim> getClaimHistory(int shelterId) throws SQLException {
        String sql = """
            SELECT dc.id AS claim_id, dc.claimed_at,
                   d.id AS donation_id, d.donor_id, d.title, d.category,
                   d.quantity, d.quantity_unit, d.is_perishable, d.expiry_date,
                   d.pickup_address, d.pickup_time_from, d.pickup_time_to,
                   d.status, d.image_file, d.updated_at,
                   donor.full_name AS donor_name
            FROM donation_claim dc
            JOIN donation d ON d.id = dc.donation_id
            JOIN donor ON donor.id = d.donor_id
            WHERE dc.shelter_id = ?
              AND d.status IN ('COMPLETED', 'CANCELLED')
            ORDER BY d.updated_at DESC
            LIMIT 10
            """;
        return queryClaims(sql, shelterId);
    }

    public List<Donation> getAvailableDonationsForShelter(int shelterId) throws SQLException {
        String sql = """
            SELECT d.*, donor.full_name AS donor_name
            FROM donation d
            JOIN donor ON donor.id = d.donor_id
            WHERE d.status = 'ACTIVE'
              AND NOT EXISTS (
                  SELECT 1 FROM donation_claim dc WHERE dc.donation_id = d.id
              )
            ORDER BY
              CASE WHEN d.expiry_date IS NULL THEN 1 ELSE 0 END,
              d.expiry_date ASC,
              d.created_at DESC
            """;

        List<Donation> donations = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Donation donation = mapDonation(rs);
                donation.setDonorName(rs.getString("donor_name"));
                donations.add(donation);
            }
        }
        return donations;
    }

    public int getActiveClaimsCount(int shelterId) throws SQLException {
        String sql = """
            SELECT COUNT(*)
            FROM donation_claim dc
            JOIN donation d ON d.id = dc.donation_id
            WHERE dc.shelter_id = ?
              AND d.status = 'CLAIMED'
            """;
        return queryCount(sql, shelterId);
    }

    public int getUnreadNotificationCount(int shelterId) throws SQLException {
        String sql = "SELECT COUNT(*) FROM shelter_notification WHERE shelter_id = ? AND is_read = 0";
        return queryCount(sql, shelterId);
    }

    public Donation getLatestAvailableDonationForShelter(int shelterId) throws SQLException {
        String sql = """
            SELECT d.*, donor.full_name AS donor_name
            FROM donation d
            JOIN donor ON donor.id = d.donor_id
            JOIN shelter s ON s.id = ?
            WHERE d.status = 'ACTIVE'
              AND (donor.city = s.city OR d.pickup_address LIKE CONCAT('%', s.city, '%'))
              AND NOT EXISTS (
                  SELECT 1 FROM donation_claim dc WHERE dc.donation_id = d.id
              )
            ORDER BY d.created_at DESC
            LIMIT 1
            """;
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, shelterId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Donation donation = mapDonation(rs);
                donation.setShelterName(rs.getString("donor_name"));
                return donation;
            }
        }
        return null;
    }

    public boolean markCollected(int shelterId, int donationId) throws SQLException {
        String updateDonation = """
            UPDATE donation d
            JOIN donation_claim dc ON dc.donation_id = d.id
            SET d.status = 'COMPLETED'
            WHERE d.id = ?
              AND dc.shelter_id = ?
              AND d.status = 'CLAIMED'
            """;
        String updateLogistics = """
            UPDATE logistics
            SET status = 'DELIVERED',
                delivery_actual = CURRENT_TIMESTAMP
            WHERE donation_id = ?
              AND shelter_id = ?
              AND status <> 'DELIVERED'
            """;
        String insertNotification = """
            INSERT INTO shelter_notification (shelter_id, title, message, type)
            VALUES (?, 'Donation collected', 'Your claimed donation was marked as completed.', 'success')
            """;

        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);
            try (PreparedStatement ps = conn.prepareStatement(updateDonation)) {
                ps.setInt(1, donationId);
                ps.setInt(2, shelterId);
                int updated = ps.executeUpdate();
                if (updated == 0) {
                    conn.rollback();
                    return false;
                }
            }

            try (PreparedStatement ps = conn.prepareStatement(updateLogistics)) {
                ps.setInt(1, donationId);
                ps.setInt(2, shelterId);
                ps.executeUpdate();
            }

            try (PreparedStatement ps = conn.prepareStatement(insertNotification)) {
                ps.setInt(1, shelterId);
                ps.executeUpdate();
            }

            conn.commit();
            return true;
        }
    }

    public boolean claimDonation(int shelterId, int donationId) throws SQLException {
        String selectDonation = """
            SELECT donor_id, pickup_address
            FROM donation
            WHERE id = ?
              AND status = 'ACTIVE'
            FOR UPDATE
            """;
        String insertClaim = "INSERT INTO donation_claim (donation_id, shelter_id) VALUES (?, ?)";
        String updateDonation = "UPDATE donation SET status = 'CLAIMED' WHERE id = ? AND status = 'ACTIVE'";
        String selectShelterAddress = "SELECT address FROM shelter WHERE id = ?";
        String insertLogistics = """
            INSERT INTO logistics
              (donation_id, donor_id, shelter_id, pickup_address, delivery_address, status)
            VALUES (?, ?, ?, ?, ?, 'PENDING')
            """;
        String insertNotification = """
            INSERT INTO shelter_notification (shelter_id, title, message, type)
            VALUES (?, 'Donation claimed', 'The donation was added to your active claims.', 'success')
            """;

        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);
            try {
                int donorId;
                String pickupAddress;
                try (PreparedStatement ps = conn.prepareStatement(selectDonation)) {
                    ps.setInt(1, donationId);
                    ResultSet rs = ps.executeQuery();
                    if (!rs.next()) {
                        conn.rollback();
                        return false;
                    }
                    donorId = rs.getInt("donor_id");
                    pickupAddress = rs.getString("pickup_address");
                }

                String deliveryAddress = null;
                try (PreparedStatement ps = conn.prepareStatement(selectShelterAddress)) {
                    ps.setInt(1, shelterId);
                    ResultSet rs = ps.executeQuery();
                    if (rs.next()) {
                        deliveryAddress = rs.getString("address");
                    }
                }

                try (PreparedStatement ps = conn.prepareStatement(insertClaim)) {
                    ps.setInt(1, donationId);
                    ps.setInt(2, shelterId);
                    ps.executeUpdate();
                }

                try (PreparedStatement ps = conn.prepareStatement(updateDonation)) {
                    ps.setInt(1, donationId);
                    if (ps.executeUpdate() == 0) {
                        conn.rollback();
                        return false;
                    }
                }

                try (PreparedStatement ps = conn.prepareStatement(insertLogistics)) {
                    ps.setInt(1, donationId);
                    ps.setInt(2, donorId);
                    ps.setInt(3, shelterId);
                    ps.setString(4, pickupAddress);
                    ps.setString(5, deliveryAddress);
                    ps.executeUpdate();
                }

                try (PreparedStatement ps = conn.prepareStatement(insertNotification)) {
                    ps.setInt(1, shelterId);
                    ps.executeUpdate();
                }

                conn.commit();
                return true;
            } catch (SQLException e) {
                conn.rollback();
                throw e;
            } finally {
                conn.setAutoCommit(true);
            }
        }
    }

    private List<ShelterClaim> queryClaims(String sql, int shelterId) throws SQLException {
        List<ShelterClaim> claims = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, shelterId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                claims.add(mapClaim(rs, shelterId));
            }
        }
        return claims;
    }

    private int queryCount(String sql, int shelterId) throws SQLException {
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, shelterId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        }
        return 0;
    }

    private ShelterClaim mapClaim(ResultSet rs, int shelterId) throws SQLException {
        ShelterClaim claim = new ShelterClaim();
        claim.setId(rs.getInt("claim_id"));
        claim.setDonationId(rs.getInt("donation_id"));
        claim.setDonorId(rs.getInt("donor_id"));
        claim.setShelterId(shelterId);
        claim.setTitle(rs.getString("title"));
        claim.setDonorName(rs.getString("donor_name"));
        claim.setCategory(rs.getString("category"));
        claim.setQuantity(rs.getDouble("quantity"));
        claim.setQuantityUnit(rs.getString("quantity_unit"));
        claim.setPerishable(rs.getBoolean("is_perishable"));
        claim.setPickupAddress(rs.getString("pickup_address"));
        claim.setPickupTimeFrom(rs.getString("pickup_time_from"));
        claim.setPickupTimeTo(rs.getString("pickup_time_to"));
        claim.setStatus(rs.getString("status"));
        claim.setImageFile(rs.getString("image_file"));

        java.sql.Date expiry = rs.getDate("expiry_date");
        if (expiry != null) {
            claim.setExpiryDate(new java.util.Date(expiry.getTime()));
        }

        Timestamp claimedAt = rs.getTimestamp("claimed_at");
        if (claimedAt != null) {
            claim.setClaimedAt(claimedAt);
        }

        Timestamp completedAt = rs.getTimestamp("updated_at");
        if (completedAt != null) {
            claim.setCompletedAt(completedAt);
        }

        return claim;
    }

    private Donation mapDonation(ResultSet rs) throws SQLException {
        Donation donation = new Donation();
        donation.setId(rs.getInt("id"));
        donation.setDonorId(rs.getInt("donor_id"));
        donation.setTitle(rs.getString("title"));
        donation.setDescription(rs.getString("description"));
        donation.setCategory(rs.getString("category"));
        donation.setQuantity(rs.getDouble("quantity"));
        donation.setQuantityUnit(rs.getString("quantity_unit"));
        donation.setPerishable(rs.getBoolean("is_perishable"));
        donation.setPickupAddress(rs.getString("pickup_address"));
        donation.setPickupTimeFrom(rs.getString("pickup_time_from"));
        donation.setPickupTimeTo(rs.getString("pickup_time_to"));
        donation.setStatus(rs.getString("status"));
        donation.setImageFile(rs.getString("image_file"));
        donation.setCreatedAt(rs.getTimestamp("created_at"));

        java.sql.Date expiry = rs.getDate("expiry_date");
        if (expiry != null) {
            donation.setExpiryDate(new java.util.Date(expiry.getTime()));
        }

        return donation;
    }
}
