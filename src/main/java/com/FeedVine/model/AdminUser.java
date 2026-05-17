package com.FeedVine.model;

import java.text.SimpleDateFormat;
import java.util.Date;

public class AdminUser {
    private int id;
    private String role;
    private String name;
    private String organizationName;
    private String email;
    private String phone;
    private String city;
    private Date createdAt;

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getOrganizationName() { return organizationName; }
    public void setOrganizationName(String organizationName) { this.organizationName = organizationName; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }

    public String getCity() { return city; }
    public void setCity(String city) { this.city = city; }

    public Date getCreatedAt() { return createdAt; }
    public void setCreatedAt(Date createdAt) { this.createdAt = createdAt; }

    public String getDisplayName() {
        return organizationName == null || organizationName.isBlank() ? name : organizationName;
    }

    public String getFormattedCreatedAt() {
        if (createdAt == null) {
            return "";
        }
        return new SimpleDateFormat("MMM dd, yyyy").format(createdAt);
    }
}
