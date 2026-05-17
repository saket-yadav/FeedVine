package com.FeedVine.model;

import java.util.Date;

public class Donation {

    private int     id;
    private int     donorId;
    private String  title;
    private String  description;
    private String  category;
    private double  quantity;
    private String  quantityUnit;   // "kg" | "units"
    private boolean isPerishable;
    private Date    expiryDate;
    private String  pickupAddress;
    private String  pickupTimeFrom;
    private String  pickupTimeTo;
    private String  status;         // ACTIVE | CLAIMED | COMPLETED | CANCELLED
    private String  imageFile;
    private Date    createdAt;

    // ── Populated via JOIN in some queries ────────────────────
    private String shelterName;
    private String donorName;

    // ── Constructors ──────────────────────────────────────────
    public Donation() {}

    // ── Getters & Setters ─────────────────────────────────────
    public int getId()                           { return id; }
    public void setId(int id)                    { this.id = id; }

    public int getDonorId()                      { return donorId; }
    public void setDonorId(int donorId)          { this.donorId = donorId; }

    public String getTitle()                     { return title; }
    public void setTitle(String title)           { this.title = title; }

    public String getDescription()               { return description; }
    public void setDescription(String d)         { this.description = d; }

    public String getCategory()                  { return category; }
    public void setCategory(String category)     { this.category = category; }

    public double getQuantity()                  { return quantity; }
    public void setQuantity(double quantity)     { this.quantity = quantity; }

    public String getQuantityUnit()              { return quantityUnit; }
    public void setQuantityUnit(String u)        { this.quantityUnit = u; }

    public boolean isPerishable()                { return isPerishable; }
    public void setPerishable(boolean p)         { this.isPerishable = p; }

    public Date getExpiryDate()                  { return expiryDate; }
    public void setExpiryDate(Date expiryDate)   { this.expiryDate = expiryDate; }

    public String getPickupAddress()             { return pickupAddress; }
    public void setPickupAddress(String a)       { this.pickupAddress = a; }

    public String getPickupTimeFrom()            { return pickupTimeFrom; }
    public void setPickupTimeFrom(String t)      { this.pickupTimeFrom = t; }

    public String getPickupTimeTo()              { return pickupTimeTo; }
    public void setPickupTimeTo(String t)        { this.pickupTimeTo = t; }

    public String getStatus()                    { return status; }
    public void setStatus(String status)         { this.status = status; }

    public String getImageFile()                 { return imageFile; }
    public void setImageFile(String imageFile)   { this.imageFile = imageFile; }

    public Date getCreatedAt()                   { return createdAt; }
    public void setCreatedAt(Date createdAt)     { this.createdAt = createdAt; }

    public String getShelterName()               { return shelterName; }
    public void setShelterName(String s)         { this.shelterName = s; }

    public String getDonorName()                 { return donorName; }
    public void setDonorName(String donorName)   { this.donorName = donorName; }

    // ── Convenience helpers used in JSP ───────────────────────

    /** Human-readable expiry countdown, e.g. "2d", "5h" */
    public String getExpiresIn() {
        if (expiryDate == null) return "N/A";
        long diff = expiryDate.getTime() - System.currentTimeMillis();
        if (diff <= 0) return "Expired";
        long hours = diff / (1000 * 60 * 60);
        if (hours < 24) return hours + "h";
        return (hours / 24) + "d";
    }

    /** Formatted creation date  e.g. "Oct 24, 2024" */
    public String getFormattedDate() {
        if (createdAt == null) return "";
        java.text.SimpleDateFormat sdf =
            new java.text.SimpleDateFormat("MMM dd, yyyy");
        return sdf.format(createdAt);
    }
}
