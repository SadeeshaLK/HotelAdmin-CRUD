<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="Model.Room" %>
<%@ page import="java.util.List" %>

<!DOCTYPE html>
<html lang="en">
<head>
  <title>Room List</title>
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
    }
    th {
      background-color: #4a6fa5;
      color: white;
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
    <h1>Room List</h1>

    <%
      List<Room> rooms = (List<Room>) request.getAttribute("rooms");
      if (rooms == null || rooms.isEmpty()) {
    %>
      <p>No rooms found.</p>
    <%
      } else {
    %>
      <table>
        <thead>
          <tr>
            <th>Room ID</th>
            <th>Type</th>
            <th>Price</th>
            <th>Available</th>
            <th>Available Date</th>
          </tr>
        </thead>
        <tbody>
          <%
            for (Room room : rooms) {
          %>
            <tr>
              <td><%= room.getRoomId() %></td>
              <td><%= room.getType() %></td>
              <td>$<%= room.getPrice() %></td>
              <td><%= room.isAvailable() ? "Yes" : "No" %></td>
              <td><%= (room.getAvailableDate() != null) ? room.getAvailableDate() : "N/A" %></td>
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
