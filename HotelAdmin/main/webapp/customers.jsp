<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="Model.User" %>
<%@ page import="java.util.List" %>

<!DOCTYPE html>
<html lang="en">
<head>
  <title>Customers</title>
  <style>
    body {
      font-family: Arial, sans-serif;
      margin: 0; padding: 0;
      background-color: #f5f5f5;
      display: grid;
      grid-template-columns: 250px 1fr;
      min-height: 100vh;
      color: #333;
    }
    .sidebar {
      background-color: #003366; /* Changed to match Booking header color */
      color: white;
      padding: 20px;
      min-height: 100vh;
    }
    .sidebar h2 {
      margin-top: 0;
      border-bottom: 1px solid rgba(255,255,255,0.2);
      padding-bottom: 10px;
      font-weight: 600;
      font-size: 24px;
    }
    .sidebar ul {
      list-style: none;
      padding: 0;
      margin-top: 15px;
    }
    .sidebar li {
      margin: 15px 0;
    }
    .sidebar a {
      color: white;
      text-decoration: none;
      display: block;
      padding: 10px 8px;
      border-radius: 4px;
      font-weight: bold;
      font-size: 16px;
    }
    .sidebar a:hover {
      background-color: #166088;
    }
    .main-content {
      background: white;
      margin: 20px;
      padding: 30px 40px;
      border-radius: 8px;
      box-shadow: 0 2px 8px rgb(0 0 0 / 0.1);
    }
    h1 {
      color: #003366;
      font-weight: 600;
      margin-bottom: 20px;
      text-align: center;
    }
    table {
      width: 100%;
      border-collapse: collapse;
      margin-top: 10px;
    }
    th, td {
      padding: 12px 15px;
      border: 1px solid #ddd;
      text-align: left;
    }
    th {
      background-color: #003366;
      color: white;
      font-weight: 600;
    }
    tr:nth-child(even) {
      background-color: #f9fbfc;
    }
    p.no-data {
      text-align: center;
      font-style: italic;
      color: #666;
      margin-top: 40px;
    }
    footer {
      background-color: #003366;
      color: white;
      text-align: center;
      padding: 12px 0;
      position: fixed;
      bottom: 0;
      width: 100%;
      font-size: 14px;
      grid-column: 1 / span 2;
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
    <h1>Customer List</h1>

    <%
      List<User> users = (List<User>) request.getAttribute("users");
      if (users == null || users.isEmpty()) {
    %>
      <p class="no-data">No customers found.</p>
    <%
      } else {
    %>
      <table>
        <thead>
          <tr>
            <th>User ID</th>
            <th>Name</th>
            <th>Username</th>
            <th>Email</th>
          </tr>
        </thead>
        <tbody>
          <%
            for (User user : users) {
          %>
            <tr>
              <td><%= user.getUserID() %></td>
              <td><%= user.getName() %></td>
              <td><%= user.getUserName() %></td>
              <td><%= user.getEmail() %></td>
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

  <footer>
    &copy; 2025 Hotel Booking Management System
  </footer>

</body>
</html>
