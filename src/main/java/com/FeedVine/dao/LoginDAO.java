package com.FeedVine.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.FeedVine.model.Donor;
import com.FeedVine.model.Shelter;

public class LoginDAO {

    // ── Find Donor by email ───────────────────────────────────
    public Donor findDonorByEmail(String email) throws SQLException {
        String sql = "SELECT * FROM donor WHERE email = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                Donor d = new Donor();
                d.setId(rs.getInt("id"));
                d.setFullName(rs.getString("full_name"));
                d.setEmail(rs.getString("email"));
                d.setPassword(rs.getString("password"));
                d.setPhone(rs.getString("phone"));
                d.setCity(rs.getString("city"));
                return d;
            }
        }
        return null;
    }

    // ── Find Shelter by email ─────────────────────────────────
    public Shelter findShelterByEmail(String email) throws SQLException {
        String sql = "SELECT * FROM shelter WHERE email = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                Shelter s = new Shelter();
                s.setId(rs.getInt("id"));
                s.setFullName(rs.getString("full_name"));
                s.setEmail(rs.getString("email"));
                s.setPassword(rs.getString("password"));
                s.setPhone(rs.getString("phone"));
                s.setCity(rs.getString("city"));
                s.setShelterName(rs.getString("shelter_name"));
                return s;
            }
        }
        return null;
    }
}