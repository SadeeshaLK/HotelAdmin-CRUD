package Model;

public class Booking {
    private String userId;
    private String roomId;
    private String bookingDate;

    public Booking(String userId, String roomId, String bookingDate) {
        this.userId = userId;
        this.roomId = roomId;
        this.bookingDate = bookingDate;
    }

    public String toFileString() {
        return userId + "," + roomId + "," + bookingDate;
    }

    public String getUserId() {
        return userId;
    }

    public String getRoomId() {
        return roomId;
    }

    public String getBookingDate() {
        return bookingDate;
    }
}


