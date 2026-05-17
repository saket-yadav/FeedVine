package com.FeedVine.dao;
import com.FeedVine.config.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.FeedVine.model.Donor;
import com.FeedVine.model.Shelter;
import com.FeedVine.util.PasswordUtil;

public class RegisterDAO {

    // ── Check if email already exists in either table ─────────
    public boolean emailExists(String email) throws SQLException {
        String donorSQL   = "SELECT id FROM donor   WHERE email = ?";
        String shelterSQL = "SELECT id FROM shelter WHERE email = ?";

        try (Connection conn = DBConnection.getConnection()) {
            try (PreparedStatement ps = conn.prepareStatement(donorSQL)) {
                ps.setString(1, email);
                ResultSet rs = ps.executeQuery();
                if (rs.next()) return true;
            }
            try (PreparedStatement ps = conn.prepareStatement(shelterSQL)) {
                ps.setString(1, email);
                ResultSet rs = ps.executeQuery();
                if (rs.next()) return true;
            }
        }
        return false;
    }

    // ── Insert Donor ──────────────────────────────────────────
    public boolean registerDonor(Donor donor) throws SQLException {
        String sql = "INSERT INTO donor "
                   + "(full_name, email, phone, city, password, org_name, "
                   + " donor_type, donation_freq, avg_quantity, address) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1,  donor.getFullName());
            ps.setString(2,  donor.getEmail());
            ps.setString(3,  donor.getPhone());
            ps.setString(4,  donor.getCity());
            ps.setString(5, PasswordUtil.hash(donor.getPassword())); 
            ps.setString(6,  donor.getOrgName());
            ps.setString(7,  donor.getDonorType());
            ps.setString(8,  donor.getDonationFrequency());
            ps.setString(9,  donor.getAvgQuantity());
            ps.setString(10, donor.getAddress());

            return ps.executeUpdate() == 1;
        }
    }

    // ── Insert Shelter ────────────────────────────────────────
    public boolean registerShelter(Shelter shelter) throws SQLException {
        String sql = "INSERT INTO shelter "
                   + "(full_name, email, phone, city, password, shelter_name, "
                   + " shelter_type, capacity, meals_per_day, operating_hours, "
                   + " reg_number, address, food_preferences) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1,  shelter.getFullName());
            ps.setString(2,  shelter.getEmail());
            ps.setString(3,  shelter.getPhone());
            ps.setString(4,  shelter.getCity());
            ps.setString(5, PasswordUtil.hash(shelter.getPassword()));  
            ps.setString(6,  shelter.getShelterName());
            ps.setString(7,  shelter.getShelterType());

            // capacity — nullable INT
            if (shelter.getCapacity() != null)
                ps.setInt(8, shelter.getCapacity());
            else
                ps.setNull(8, java.sql.Types.INTEGER);

            // mealsPerDay — nullable INT
            if (shelter.getMealsPerDay() != null)
                ps.setInt(9, shelter.getMealsPerDay());
            else
                ps.setNull(9, java.sql.Types.INTEGER);

            ps.setString(10, shelter.getOperatingHours());
            ps.setString(11, shelter.getRegNumber());
            ps.setString(12, shelter.getAddress());
            ps.setString(13, shelter.getFoodPreferences());

            return ps.executeUpdate() == 1;
        }
    }
}