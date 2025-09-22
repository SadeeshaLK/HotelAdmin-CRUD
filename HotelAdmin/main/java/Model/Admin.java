package Model;

import java.util.Date;

public class Admin {
    protected String userID;
    protected String password;

    //constructor
    public Admin(String password, String userID) {
        this.password = password;
        this.userID = userID;
    }
    //set password
    public void setPassword(String password) {
        if (password.length() == 6) {
            boolean hasNumber = false;
            boolean hasSpecialChar = false;

            for (int i = 0; i < password.length(); i++) {
                char c = password.charAt(i);

                if (Character.isDigit(c)) {
                    hasNumber = true;
                }

                if (!Character.isLetterOrDigit(c)) {
                    hasSpecialChar = true;
                }

            }
            if (hasNumber && hasSpecialChar) {
                this.password = password;
            } else {
                System.out.println("Enter a 6 character password with a special character and a number.");
            }
        } else {
            System.out.println("Password must be at least 6 characters.");
        }
    }

    //set user ID
    public void setUserID(String userID) {
        this.userID = userID;

    }

    //get user ID
    public String getUserID(){
        return userID;
    }


    //room methods
    public void displayRoomInfo(Room room) {
        System.out.println(room.toString());
    }


    public void updateRoomAvailability(Room room, boolean available, Date availableDate) {
        room.setAvailable(available);
        room.setAvailableDate(availableDate);
    }


    public void updateRoomPrice(Room room, double newPrice) {
        room.setPrice(newPrice);
    }


    //Booking methods
    public void displayBookingInfo(Booking booking) {
        System.out.println("Booking by User ID: " + booking.getUserId());
        System.out.println("Room ID: " + booking.getRoomId());
        System.out.println("Booking Date: " + booking.getBookingDate());
    }


    public boolean checkIfRoomIsBooked(String roomId, Booking[] bookings) {
        for (Booking booking : bookings) {
            if (booking.getRoomId().equals(roomId)) {
                return true;
            }
        }
        return false;
    }


    //customers
    public void displayCustomerInfo(User user) {
        System.out.println("Customer ID: " + user.getUserID());
        System.out.println("Name: " + user.getName());
        System.out.println("Email: " + user.getEmail());
    }



    //payments methods
    public void displayPaymentInfo(Payment payment) {

        System.out.println("Payment ID: " + payment.getPaymentId());
        System.out.println("Status: " + payment.getStatus());
    }

    public void updatePaymentStatus(Payment payment, String status) {
        payment.setStatus(status);
    }

}


