package com.FeedVine.model;

public class Donor {
    private int id;
    private String fullName;
    private String email;
    private String phone;
    private String city;
    private String password;
    private String orgName;
    private String donorType;
    private String donationFrequency;
    private String avgQuantity;
    private String address;

    // ── Constructors ──────────────────────────────────────────
    public Donor() {}

    public Donor(String fullName, String email, String phone, String city,
                 String password, String orgName, String donorType,
                 String donationFrequency, String avgQuantity, String address) {
        this.fullName          = fullName;
        this.email             = email;
        this.phone             = phone;
        this.city              = city;
        this.password          = password;
        this.orgName           = orgName;
        this.donorType         = donorType;
        this.donationFrequency = donationFrequency;
        this.avgQuantity       = avgQuantity;
        this.address           = address;
    }

    // ── Getters & Setters ─────────────────────────────────────
    public int getId()                        { return id; }
    public void setId(int id)                 { this.id = id; }

    public String getFullName()               { return fullName; }
    public void setFullName(String fullName)  { this.fullName = fullName; }

    public String getEmail()                  { return email; }
    public void setEmail(String email)        { this.email = email; }

    public String getPhone()                  { return phone; }
    public void setPhone(String phone)        { this.phone = phone; }

    public String getCity()                   { return city; }
    public void setCity(String city)          { this.city = city; }

    public String getPassword()               { return password; }
    public void setPassword(String password)  { this.password = password; }

    public String getOrgName()                { return orgName; }
    public void setOrgName(String orgName)    { this.orgName = orgName; }

    public String getDonorType()              { return donorType; }
    public void setDonorType(String donorType){ this.donorType = donorType; }

    public String getDonationFrequency()               { return donationFrequency; }
    public void setDonationFrequency(String donationFrequency) {
        this.donationFrequency = donationFrequency;
    }

    public String getAvgQuantity()                     { return avgQuantity; }
    public void setAvgQuantity(String avgQuantity)     { this.avgQuantity = avgQuantity; }

    public String getAddress()                { return address; }
    public void setAddress(String address)    { this.address = address; }
}