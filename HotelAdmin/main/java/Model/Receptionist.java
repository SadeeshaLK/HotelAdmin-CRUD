package Model;

import java.util.Date;

public class Receptionist extends Admin {

    //constructor
    public Receptionist(String password, String userID) {

        super(password, userID);
    }


    @Override
    public void displayCustomerInfo(User user) {

        super.displayCustomerInfo(user);
    }

    @Override
    public void displayRoomInfo(Room room) {
        super.displayRoomInfo(room);
    }

    @Override
    public void updateRoomAvailability(Room room, boolean available, Date availableDate) {
        super.updateRoomAvailability(room, available, availableDate);
    }

    @Override
    public void updateRoomPrice(Room room, double newPrice) {
        System.out.println("Permission Denied: Receptionist cannot update room price.");
    }

    @Override
    public void displayBookingInfo(Booking booking) {
        super.displayBookingInfo(booking);

    }

    @Override
    public boolean checkIfRoomIsBooked(String roomId, Booking[] bookings) {
        return super.checkIfRoomIsBooked(roomId, bookings);
    }

    @Override
    public void displayPaymentInfo(Payment payment) {
        System.out.println("Permission Denied: Receptionist cannot view payment details.");
    }

    @Override
    public void updatePaymentStatus(Payment payment, String status) {
        System.out.println("Permission Denied: Receptionist cannot update payment status.");
    }

}

