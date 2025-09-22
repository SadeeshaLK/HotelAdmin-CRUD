package Model;

import jakarta.servlet.annotation.WebServlet;

import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;

@WebServlet("/payments")
public class Payment {
    private int paymentId;
    private int bookingId;
    private double amount;
    private String paymentMethod;
    private Date paymentDate;
    private String status;
    private String transactionId;

    private String cardLastFour;
    private String cardType;
    private String cardHolderName;
    private String cardExpiryMonth;
    private String cardExpiryYear;

    // Constructors
    public Payment() {
    }

    public Payment(int paymentId, int bookingId, double amount, String paymentMethod,
                   Date paymentDate, String status, String transactionId) {
        this.paymentId = paymentId;
        this.bookingId = bookingId;
        this.amount = amount;
        this.paymentMethod = paymentMethod;
        this.paymentDate = paymentDate;
        this.status = status;
        this.transactionId = transactionId;
    }

    public Payment(int paymentId, int bookingId, double amount, String paymentMethod,
                   Date paymentDate, String status, String transactionId,
                   String cardLastFour, String cardType, String cardHolderName,
                   String cardExpiryMonth, String cardExpiryYear) {
        this(paymentId, bookingId, amount, paymentMethod, paymentDate, status, transactionId);
        this.cardLastFour = cardLastFour;
        this.cardType = cardType;
        this.cardHolderName = cardHolderName;
        this.cardExpiryMonth = cardExpiryMonth;
        this.cardExpiryYear = cardExpiryYear;
    }

    // Getters and setters
    public int getPaymentId() {
        return paymentId;
    }
    public void setPaymentId(int paymentId) {
        this.paymentId = paymentId;
    }
    public int getBookingId() {
        return bookingId;
    }
    public void setBookingId(int bookingId) {
        this.bookingId = bookingId;
    }
    public double getAmount() {
        return amount;
    }
    public void setAmount(double amount) {
        this.amount = amount;
    }
    public String getPaymentMethod() {
        return paymentMethod;
    }
    public void setPaymentMethod(String paymentMethod) {
        this.paymentMethod = paymentMethod;
    }
    public Date getPaymentDate() {
        return paymentDate;
    }
    public void setPaymentDate(Date paymentDate) {
        this.paymentDate = paymentDate;
    }
    public String getStatus() {
        return status;
    }
    public void setStatus(String status) {
        this.status = status;
    }
    public String getTransactionId() {
        return transactionId;
    }
    public void setTransactionId(String transactionId) {
        this.transactionId = transactionId;
    }
    public String getCardLastFour() {
        return cardLastFour;
    }
    public void setCardLastFour(String cardLastFour) {
        this.cardLastFour = cardLastFour;
    }
    public String getCardType() {
        return cardType;
    }
    public void setCardType(String cardType) {
        this.cardType = cardType;
    }
    public String getCardHolderName() {
        return cardHolderName;
    }
    public void setCardHolderName(String cardHolderName) {
        this.cardHolderName = cardHolderName;
    }
    public String getCardExpiryMonth() {
        return cardExpiryMonth;
    }
    public void setCardExpiryMonth(String cardExpiryMonth) {
        this.cardExpiryMonth = cardExpiryMonth;
    }
    public String getCardExpiryYear() {
        return cardExpiryYear;
    }
    public void setCardExpiryYear(String cardExpiryYear) {
        this.cardExpiryYear = cardExpiryYear;
    }

    // Optional: formatted card number (e.g. **** **** **** 1234)
    public String getFormattedCardNumber() {
        if (cardLastFour != null && !cardLastFour.isEmpty()) {
            return "**** **** **** " + cardLastFour;
        }
        return "";
    }

    @Override
    public String toString() {
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        return "Payment{" +
                "paymentId=" + paymentId +
                ", bookingId=" + bookingId +
                ", amount=" + amount +
                ", paymentMethod='" + paymentMethod + '\'' +
                ", paymentDate=" + (paymentDate != null ? sdf.format(paymentDate) : "null") +
                ", status='" + status + '\'' +
                ", transactionId='" + transactionId + '\'' +
                ", cardLastFour='" + cardLastFour + '\'' +
                ", cardType='" + cardType + '\'' +
                ", cardHolderName='" + cardHolderName + '\'' +
                ", cardExpiryMonth='" + cardExpiryMonth + '\'' +
                ", cardExpiryYear='" + cardExpiryYear + '\'' +
                '}';
    }
}
