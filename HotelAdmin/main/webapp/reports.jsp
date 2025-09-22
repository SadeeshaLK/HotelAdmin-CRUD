<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <title>Reports</title>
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
    h1 {
      margin-bottom: 1rem;
    }
    .report-section {
      margin-top: 20px;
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
    <h1>Reports</h1>
    <div class="report-section">
      <h2>Occupancy Rate</h2>
      <p>Here you can display charts or data summaries about room occupancy.</p>
    </div>
    <div class="report-section">
      <h2>Revenue Reports</h2>
      <p>Summary of payments and revenue earned over time.</p>
    </div>
    <div class="report-section">
      <h2>Customer Reports</h2>
      <p>Insights on customer bookings and demographics.</p>
    </div>
  </div>
</body>
</html>
