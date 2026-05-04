package com.FeedVine.model;

public class Shelter {
    private int id;
    private String fullName;
    private String email;
    private String phone;
    private String city;
    private String password;
    private String shelterName;
    private String shelterType;
    private Integer capacity;
    private Integer mealsPerDay;
    private String operatingHours;
    private String regNumber;
    private String address;
    private String foodPreferences;

    // ── Constructors ──────────────────────────────────────────
    public Shelter() {}

    public Shelter(String fullName, String email, String phone, String city,
                   String password, String shelterName, String shelterType,
                   Integer capacity, Integer mealsPerDay, String operatingHours,
                   String regNumber, String address, String foodPreferences) {
        this.fullName        = fullName;
        this.email           = email;
        this.phone           = phone;
        this.city            = city;
        this.password        = password;
        this.shelterName     = shelterName;
        this.shelterType     = shelterType;
        this.capacity        = capacity;
        this.mealsPerDay     = mealsPerDay;
        this.operatingHours  = operatingHours;
        this.regNumber       = regNumber;
        this.address         = address;
        this.foodPreferences = foodPreferences;
    }

    // ── Getters & Setters ─────────────────────────────────────
    public int getId()                           { return id; }
    public void setId(int id)                    { this.id = id; }

    public String getFullName()                  { return fullName; }
    public void setFullName(String fullName)     { this.fullName = fullName; }

    public String getEmail()                     { return email; }
    public void setEmail(String email)           { this.email = email; }

    public String getPhone()                     { return phone; }
    public void setPhone(String phone)           { this.phone = phone; }

    public String getCity()                      { return city; }
    public void setCity(String city)             { this.city = city; }

    public String getPassword()                  { return password; }
    public void setPassword(String password)     { this.password = password; }

    public String getShelterName()               { return shelterName; }
    public void setShelterName(String shelterName){ this.shelterName = shelterName; }

    public String getShelterType()               { return shelterType; }
    public void setShelterType(String shelterType){ this.shelterType = shelterType; }

    public Integer getCapacity()                 { return capacity; }
    public void setCapacity(Integer capacity)    { this.capacity = capacity; }

    public Integer getMealsPerDay()              { return mealsPerDay; }
    public void setMealsPerDay(Integer mealsPerDay){ this.mealsPerDay = mealsPerDay; }

    public String getOperatingHours()            { return operatingHours; }
    public void setOperatingHours(String operatingHours){ this.operatingHours = operatingHours; }

    public String getRegNumber()                 { return regNumber; }
    public void setRegNumber(String regNumber)   { this.regNumber = regNumber; }

    public String getAddress()                   { return address; }
    public void setAddress(String address)       { this.address = address; }

    public String getFoodPreferences()               { return foodPreferences; }
    public void setFoodPreferences(String foodPreferences){ this.foodPreferences = foodPreferences; }
}