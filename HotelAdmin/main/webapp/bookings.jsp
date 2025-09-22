<%@ page import="java.util.List" %>
<%@ page import="Model.Booking" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <title>Booking List</title>
    <style>
        /* Basic reset and theme styles */
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f8;
            margin: 0;
            padding: 0;
            color: #333;
        }
        header {
            background-color: #003366;
            color: white;
            padding: 15px 20px;
        }
        header h1 {
            margin: 0;
            font-size: 24px;
        }
        nav {
            margin-top: 10px;
        }
        nav a {
            color: #aad8ff;
            text-decoration: none;
            margin-right: 15px;
            font-weight: bold;
        }
        nav a:hover {
            color: #fff;
        }
        .container {
            max-width: 900px;
            margin: 30px auto;
            background-color: white;
            padding: 20px 30px;
            box-shadow: 0 2px 8px rgb(0 0 0 / 0.1);
            border-radius: 5px;
        }
        h2 {
            color: #003366;
            margin-bottom: 20px;
            font-weight: 600;
            text-align: center;
        }
        table {
            width: 100%;
            border-collapse: collapse;
        }
        th, td {
            padding: 12px 15px;
            border: 1px solid #ddd;
            text-align: center;
        }
        th {
            background-color: #003366;
            color: white;
            font-weight: 600;
        }
        tr:nth-child(even) {
            background-color: #f9fbfc;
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
        }
        p.no-data {
            text-align: center;
            font-style: italic;
            color: #666;
            margin-top: 40px;
        }
    </style>
</head>
<body>

<header>
    <h1>Hotel Booking Management</h1>
    <nav>
        <a href="index.jsp">Home</a>
        <a href="roomList.jsp">Rooms</a>
        <a href="bookings.jsp">Bookings</a>
        <a href="customers.jsp">Customers</a>
        <a href="payments.jsp">Payments</a>
        <a href="reports.jsp">Reports</a>
    </nav>
</header>

<div class="container">
    <h2>Booking List</h2>

    <%
        List<Booking> bookings = (List<Booking>) request.getAttribute("bookings");
        if (bookings == null || bookings.isEmpty()) {
    %>
        <p class="no-data">No bookings found.</p>
    <%
        } else {
    %>

    <table>
        <thead>
            <tr>
                <th>User ID</th>
                <th>Room ID</th>
                <th>Booking Date</th>
            </tr>
        </thead>
        <tbody>
        <%
            for (Booking booking : bookings) {
        %>
            <tr>
                <td><%= booking.getUserId() %></td>
                <td><%= booking.getRoomId() %></td>
                <td><%= booking.getBookingDate() %></td>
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
