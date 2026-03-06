package com.oceanview.model;

public class Room {
    private int id;
    private String roomType;
    private double ratePerNight;

    public Room() {}

    public Room(int id, String roomType, double ratePerNight) {
        this.id = id;
        this.roomType = roomType;
        this.ratePerNight = ratePerNight;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getRoomType() { return roomType; }
    public void setRoomType(String roomType) { this.roomType = roomType; }
    public double getRatePerNight() { return ratePerNight; }
    public void setRatePerNight(double ratePerNight) { this.ratePerNight = ratePerNight; }
}
