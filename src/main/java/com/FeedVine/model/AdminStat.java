package com.FeedVine.model;

public class AdminStat {
    private String label;
    private int count;
    private double amount;

    public AdminStat() {}

    public AdminStat(String label, int count) {
        this.label = label;
        this.count = count;
        this.amount = count;
    }

    public AdminStat(String label, double amount) {
        this.label = label;
        this.amount = amount;
        this.count = (int) Math.round(amount);
    }

    public String getLabel() { return label; }
    public void setLabel(String label) { this.label = label; }

    public int getCount() { return count; }
    public void setCount(int count) { this.count = count; }

    public double getAmount() { return amount; }
    public void setAmount(double amount) { this.amount = amount; }

    public String getAmountLabel() {
        return String.format("%.1f", amount);
    }
}
