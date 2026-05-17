package com.FeedVine.dao;

import com.FeedVine.config.DBConnection;
import com.FeedVine.model.Shelter;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ShelterDAO {

    public List<Shelter> getAllShelters() throws SQLException {
        return getShelters(null, "name");
    }

    public List<Shelter> getShelters(String search, String sort) throws SQLException {
        String orderBy = resolveOrderBy(sort);
        String sql = """
            SELECT id, full_name, email, phone, city, shelter_name, shelter_type,
                   capacity, meals_per_day, operating_hours, reg_number, address,
                   food_preferences
            FROM shelter
            WHERE (? = '' OR LOWER(COALESCE(shelter_name, '')) LIKE ?
                   OR LOWER(COALESCE(full_name, '')) LIKE ?
                   OR LOWER(COALESCE(city, '')) LIKE ?
                   OR LOWER(COALESCE(shelter_type, '')) LIKE ?
                   OR LOWER(COALESCE(address, '')) LIKE ?
                   OR LOWER(COALESCE(food_preferences, '')) LIKE ?)
            ORDER BY
            """ + orderBy;

        String q = search == null ? "" : search.trim().toLowerCase();
        String like = "%" + q + "%";

        List<Shelter> shelters = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, q);
            ps.setString(2, like);
            ps.setString(3, like);
            ps.setString(4, like);
            ps.setString(5, like);
            ps.setString(6, like);
            ps.setString(7, like);

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                shelters.add(mapShelter(rs));
            }
        }
        return shelters;
    }

    private String resolveOrderBy(String sort) {
        if ("city".equalsIgnoreCase(sort)) {
            return "city ASC, shelter_name ASC";
        }
        if ("capacity_desc".equalsIgnoreCase(sort)) {
            return "capacity DESC, shelter_name ASC";
        }
        if ("meals_desc".equalsIgnoreCase(sort)) {
            return "meals_per_day DESC, shelter_name ASC";
        }
        if ("type".equalsIgnoreCase(sort)) {
            return "shelter_type ASC, shelter_name ASC";
        }
        return "shelter_name ASC";
    }

    private Shelter mapShelter(ResultSet rs) throws SQLException {
        Shelter shelter = new Shelter();
        shelter.setId(rs.getInt("id"));
        shelter.setFullName(rs.getString("full_name"));
        shelter.setEmail(rs.getString("email"));
        shelter.setPhone(rs.getString("phone"));
        shelter.setCity(rs.getString("city"));
        shelter.setShelterName(rs.getString("shelter_name"));
        shelter.setShelterType(rs.getString("shelter_type"));
        shelter.setCapacity(readNullableInt(rs, "capacity"));
        shelter.setMealsPerDay(readNullableInt(rs, "meals_per_day"));
        shelter.setOperatingHours(rs.getString("operating_hours"));
        shelter.setRegNumber(rs.getString("reg_number"));
        shelter.setAddress(rs.getString("address"));
        shelter.setFoodPreferences(rs.getString("food_preferences"));
        return shelter;
    }

    private Integer readNullableInt(ResultSet rs, String column) throws SQLException {
        int value = rs.getInt(column);
        return rs.wasNull() ? null : value;
    }
}
