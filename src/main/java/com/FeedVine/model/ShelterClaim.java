package com.FeedVine.model;

import java.text.SimpleDateFormat;
import java.util.Date;

public class ShelterClaim {
    private int id;
    private int donationId;
    private int donorId;
    private int shelterId;
    private String title;
    private String donorName;
    private String category;
    private double quantity;
    private String quantityUnit;
    private boolean perishable;
    private Date expiryDate;
    private String pickupAddress;
    private String pickupTimeFrom;
    private String pickupTimeTo;
    private String status;
    private String imageFile;
    private Date claimedAt;
    private Date completedAt;

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getDonationId() { return donationId; }
    public void setDonationId(int donationId) { this.donationId = donationId; }

    public int getDonorId() { return donorId; }
    public void setDonorId(int donorId) { this.donorId = donorId; }

    public int getShelterId() { return shelterId; }
    public void setShelterId(int shelterId) { this.shelterId = shelterId; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getDonorName() { return donorName; }
    public void setDonorName(String donorName) { this.donorName = donorName; }

    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }

    public double getQuantity() { return quantity; }
    public void setQuantity(double quantity) { this.quantity = quantity; }

    public String getQuantityUnit() { return quantityUnit; }
    public void setQuantityUnit(String quantityUnit) { this.quantityUnit = quantityUnit; }

    public boolean isPerishable() { return perishable; }
    public void setPerishable(boolean perishable) { this.perishable = perishable; }

    public Date getExpiryDate() { return expiryDate; }
    public void setExpiryDate(Date expiryDate) { this.expiryDate = expiryDate; }

    public String getPickupAddress() { return pickupAddress; }
    public void setPickupAddress(String pickupAddress) { this.pickupAddress = pickupAddress; }

    public String getPickupTimeFrom() { return pickupTimeFrom; }
    public void setPickupTimeFrom(String pickupTimeFrom) { this.pickupTimeFrom = pickupTimeFrom; }

    public String getPickupTimeTo() { return pickupTimeTo; }
    public void setPickupTimeTo(String pickupTimeTo) { this.pickupTimeTo = pickupTimeTo; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public String getImageFile() { return imageFile; }
    public void setImageFile(String imageFile) { this.imageFile = imageFile; }

    public Date getClaimedAt() { return claimedAt; }
    public void setClaimedAt(Date claimedAt) { this.claimedAt = claimedAt; }

    public Date getCompletedAt() { return completedAt; }
    public void setCompletedAt(Date completedAt) { this.completedAt = completedAt; }

    public String getQuantityLabel() {
        String unit = quantityUnit == null || quantityUnit.isBlank() ? "kg" : quantityUnit;
        return String.format("%.1f %s", quantity, unit);
    }

    public String getExpiresIn() {
        if (expiryDate == null) {
            return "No expiry";
        }

        long diff = expiryDate.getTime() - System.currentTimeMillis();
        if (diff <= 0) {
            return "Expired";
        }

        long minutes = diff / (1000 * 60);
        long hours = minutes / 60;
        if (hours < 1) {
            return minutes + "m";
        }
        if (hours < 24) {
            return hours + "h";
        }
        return (hours / 24) + "d";
    }

    public String getCompletedDate() {
        if (completedAt == null) {
            return "";
        }
        return new SimpleDateFormat("MMM dd, yyyy hh:mm a").format(completedAt);
    }

    public String getClaimedDate() {
        if (claimedAt == null) {
            return "";
        }
        return new SimpleDateFormat("MMM dd, yyyy hh:mm a").format(claimedAt);
    }

    public boolean isSuccessful() {
        return "COMPLETED".equalsIgnoreCase(status);
    }
}
