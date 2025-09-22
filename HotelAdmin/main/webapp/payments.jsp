<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="Model.Payment" %>
<%@ page import="java.text.SimpleDateFormat" %>

<!DOCTYPE html>
<html lang="en">
<head>
  <title>Payments</title>
  <style>
    body {
      font-family: Arial, sans-serif;
      margin: 0; padding: 0;
      background-color: #f5f5f5;
      display: grid;
      grid-template-columns: 250px 1fr;
      min-height: 100vh;
    }
    .sidebar {
      background-color: #4a6fa5;
      color: white;
      padding: 20px;
    }
    .sidebar h2 {
      margin-top: 0;
      border-bottom: 1px solid rgba(255,255,255,0.2);
      padding-bottom: 10px;
    }
    .sidebar ul {
      list-style: none;
      padding: 0;
    }
    .sidebar li {
      margin: 15px 0;
    }
    .sidebar a {
      color: white;
      text-decoration: none;
      display: block;
      padding: 8px;
      border-radius: 4px;
    }
    .sidebar a:hover {
      background-color: #166088;
    }
    .main-content {
      padding: 20px;
      background: white;
      margin: 20px;
      border-radius: 8px;
      box-shadow: 0 2px 5px rgba(0,0,0,0.1);
    }
    table {
      width: 100%;
      border-collapse: collapse;
      margin-top: 20px;
    }
    th, td {
      border: 1px solid #ddd;
      padding: 10px;
      text-align: left;
      vertical-align: middle;
    }
    th {
      background-color: #4a6fa5;
      color: white;
    }
    .action-btn {
      padding: 5px 10px;
      border: none;
      border-radius: 4px;
      cursor: pointer;
      color: white;
      font-weight: bold;
    }
    .edit-btn {
      background-color: #28a745;
    }
    .delete-btn {
      background-color: #dc3545;
    }
  </style>
</head>
<body>
  <div class="sidebar">
    <h2>Dashboard</h2>
    <ul>
      <li><a href="roomList.jsp">Room List</a></li>
            <li><a href="bookings.jsp">Bookings</a></li>
            <li><a href="customers.jsp">Customers</a></li>
            <li><a href="payments.jsp">Payments</a></li>
            <li><a href="reports.jsp">Reports</a></li>
    </ul>
  </div>

  <div class="main-content">
    <h1>Payment Records</h1>

    <%
      List<Payment> payments = (List<Payment>) request.getAttribute("payments");
      if (payments == null || payments.isEmpty()) {
    %>
      <p>No payments found.</p>
    <%
      } else {
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
    %>

      <table>
        <thead>
          <tr>
            <th>Payment ID</th>
            <th>Booking ID</th>
            <th>Amount</th>
            <th>Payment Method</th>
            <th>Payment Date</th>
            <th>Status</th>
            <th>Transaction ID</th>
            <th>Card Info</th>
            <th>Actions</th>
          </tr>
        </thead>
        <tbody>
          <%
            for (Payment payment : payments) {
          %>
            <tr>
              <td><%= payment.getPaymentId() %></td>
              <td><%= payment.getBookingId() %></td>
              <td>$<%= String.format("%.2f", payment.getAmount()) %></td>
              <td><%= payment.getPaymentMethod() %></td>
              <td><%= payment.getPaymentDate() != null ? sdf.format(payment.getPaymentDate()) : "" %></td>
              <td><%= payment.getStatus() %></td>
              <td><%= payment.getTransactionId() %></td>
              <td>
                <%
                  String cardInfo = "";
                  if(payment.getCardType() != null && !payment.getCardType().isEmpty()) {
                    cardInfo += payment.getCardType() + " ";
                  }
                  if(payment.getCardLastFour() != null && !payment.getCardLastFour().isEmpty()) {
                    cardInfo += "**** **** **** " + payment.getCardLastFour();
                  }
                  out.print(cardInfo);
                %>
              </td>
              <td>
                <form action="payment/edit" method="get" style="display:inline;">
                  <input type="hidden" name="id" value="<%= payment.getPaymentId() %>"/>
                  <button class="action-btn edit-btn" type="submit">Edit</button>
                </form>
                <form action="payment" method="post" style="display:inline;" onsubmit="return confirm('Are you sure you want to delete this payment?');">
                  <input type="hidden" name="paymentId" value="<%= payment.getPaymentId() %>"/>
                  <input type="hidden" name="action" value="delete"/>
                  <button class="action-btn delete-btn" type="submit">Delete</button>
                </form>
              </td>
            </tr>
          <%
            }
          %>
        </tbody>
      </table>
    <%
      }
    %>
  </div>
</body>
</html>
