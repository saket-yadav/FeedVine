package com.FeedVine.model;

import java.util.Date;

public class LogisticsEntry {

    private int    id;
    private int    donationId;
    private int    donorId;
    private int    shelterId;
    private String donationTitle;
    private String shelterName;
    private String pickupAddress;
    private String deliveryAddress;
    private String driverName;
    private String driverPhone;
    private String vehicleNumber;
    private Date   pickupScheduled;
    private Date   pickupActual;
    private Date   deliveryActual;
    private String status;   // PENDING | ASSIGNED | PICKED_UP | DELIVERED | FAILED
    private String notes;

    public LogisticsEntry() {}

    // ── Getters & Setters ─────────────────────────────────────
    public int getId()                              { return id; }
    public void setId(int id)                       { this.id = id; }

    public int getDonationId()                      { return donationId; }
    public void setDonationId(int donationId)       { this.donationId = donationId; }

    public int getDonorId()                         { return donorId; }
    public void setDonorId(int donorId)             { this.donorId = donorId; }

    public int getShelterId()                       { return shelterId; }
    public void setShelterId(int shelterId)         { this.shelterId = shelterId; }

    public String getDonationTitle()                { return donationTitle; }
    public void setDonationTitle(String t)          { this.donationTitle = t; }

    public String getShelterName()                  { return shelterName; }
    public void setShelterName(String s)            { this.shelterName = s; }

    public String getPickupAddress()                { return pickupAddress; }
    public void setPickupAddress(String a)          { this.pickupAddress = a; }

    public String getDeliveryAddress()              { return deliveryAddress; }
    public void setDeliveryAddress(String a)        { this.deliveryAddress = a; }

    public String getDriverName()                   { return driverName; }
    public void setDriverName(String n)             { this.driverName = n; }

    public String getDriverPhone()                  { return driverPhone; }
    public void setDriverPhone(String p)            { this.driverPhone = p; }

    public String getVehicleNumber()                { return vehicleNumber; }
    public void setVehicleNumber(String v)          { this.vehicleNumber = v; }

    public Date getPickupScheduled()                { return pickupScheduled; }
    public void setPickupScheduled(Date d)          { this.pickupScheduled = d; }

    public Date getPickupActual()                   { return pickupActual; }
    public void setPickupActual(Date d)             { this.pickupActual = d; }

    public Date getDeliveryActual()                 { return deliveryActual; }
    public void setDeliveryActual(Date d)           { this.deliveryActual = d; }

    public String getStatus()                       { return status; }
    public void setStatus(String status)            { this.status = status; }

    public String getNotes()                        { return notes; }
    public void setNotes(String notes)              { this.notes = notes; }

    /** Formatted scheduled pickup, e.g. "Oct 25, 2024  10:00 AM" */
    public String getFormattedPickupScheduled() {
        if (pickupScheduled == null) return "Not scheduled";
        java.text.SimpleDateFormat sdf =
            new java.text.SimpleDateFormat("MMM dd, yyyy  hh:mm a");
        return sdf.format(pickupScheduled);
    }

    /** CSS-friendly status label */
    public String getStatusLabel() {
        if (status == null) return "Pending";
        return switch (status) {
            case "ASSIGNED"  -> "Assigned";
            case "PICKED_UP" -> "Picked Up";
            case "DELIVERED" -> "Delivered";
            case "FAILED"    -> "Failed";
            default          -> "Pending";
        };
    }
}