package Model;

import java.util.Date;

public class Room {
    private String roomId;
    private String type;
    private double price;
    private boolean available;
    private Date availableDate;

    // Constructor with availableDate
    public Room(String roomId, String type, double price, boolean available, Date availableDate) {
        this.roomId = roomId;
        this.type = type;
        this.price = price;
        this.available = available;
        this.availableDate = availableDate;
    }

    // Constructor without availableDate
    public Room(String roomId, String type, double price, boolean available) {
        this(roomId, type, price, available, null);
    }

    // Getters and Setters
    public String getRoomId() {
        return roomId;
    }

    public String getType() {
        return type;
    }

    public void setType(String type) {
        this.type = type;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public boolean isAvailable() {
        return available;
    }

    public void setAvailable(boolean available) {
        this.available = available;
    }

    public Date getAvailableDate() {
        return availableDate;
    }

    public void setAvailableDate(Date availableDate) {
        this.availableDate = availableDate;
    }

    // to display the room as a string (useful for debugging/logging)
    @Override
    public String toString() {
        return "Room ID: " + roomId + ", Type: " + type + ", Price: " + price + ", Available: " + available + ", Available Date: " + (availableDate != null ? availableDate.toString() : "N/A");
    }

}

