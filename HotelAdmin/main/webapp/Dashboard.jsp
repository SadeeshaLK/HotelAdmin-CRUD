<!DOCTYPE html>
<html>
<head>
  <title>Admin Panel</title>
  <style>
    :root {
      --primary: #4a6fa5;
      --secondary: #166088;
      --light: #f8f9fa;
      --dark: #343a40;
      --success: #28a745;
      --danger: #dc3545;
    }
    body {
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      margin: 0;
      padding: 0;
      background-color: #f5f5f5;
    }
    .container {
      display: grid;
      grid-template-columns: 250px 1fr;
      min-height: 100vh;
    }
    .sidebar {
      background-color: var(--primary);
      color: white;
      padding: 20px;
    }
    .sidebar h2 {
      color: white;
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
      font-size: 1.1rem;
      display: block;
      padding: 8px;
      border-radius: 4px;
      transition: background-color 0.3s;
    }
    .sidebar a:hover {
      background-color: var(--secondary);
    }
    .main-content {
      padding: 20px;
    }
    .header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 30px;
    }
    .welcome {
      font-size: 1.5rem;
      color: var(--dark);
    }
    .filter {
      display: flex;
      align-items: center;
      gap: 10px;
    }
    .filter select {
      padding: 8px 12px;
      border-radius: 4px;
      border: 1px solid #ddd;
    }
    .stats-container {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
      gap: 20px;
      margin-bottom: 30px;
    }
    .stat-card {
      background-color: white;
      border-radius: 8px;
      padding: 20px;
      box-shadow: 0 2px 4px rgba(0,0,0,0.1);
    }
    .stat-card h3 {
      margin-top: 0;
      color: var(--secondary);
      border-bottom: 1px solid #eee;
      padding-bottom: 10px;
    }
    .stat-item {
      display: flex;
      justify-content: space-between;
      margin: 10px 0;
    }
    .stat-value {
      font-weight: bold;
    }
    .available {
      color: var(--success);
    }
    .occupied {
      color: var(--danger);
    }
  </style>
</head>
<body>
<div class="container">
  <!-- Sidebar Navigation -->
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

  <!-- Main Content -->
  <div class="main-content">
    <div class="header">
      <h1 class="welcome">Welcome, Admin</h1>
      <div class="filter">
        <label for="roomFilter">Filter Rooms:</label>
        <select id="roomFilter">
          <option>All</option>
          <option>Available</option>
          <option>Occupied</option>
          <option>Single</option>
          <option>Double</option>
        </select>
      </div>
    </div>

    <!-- Statistics Cards -->
    <div class="stats-container">
      <div class="stat-card">
        <h3>Total Number of Rooms</h3>
        <div class="stat-item">
          <span>Occupied</span>
          <span class="stat-value occupied">12</span>
        </div>
        <div class="stat-item">
          <span>Available</span>
          <span class="stat-value available">18</span>
        </div>
      </div>

      <div class="stat-card">
        <h3>Availability of Rooms</h3>
        <div class="stat-item">
          <span>Single</span>
          <span class="stat-value">15</span>
        </div>
        <div class="stat-item">
          <span>Double</span>
          <span class="stat-value">15</span>
        </div>
      </div>
    </div>

    <!-- Additional dashboard content can go here -->
  </div>
</div>

<script>
  // Simple filter functionality
  document.getElementById('roomFilter').addEventListener('change', function() {
    // This would typically make an AJAX call to filter rooms
    console.log('Filter changed to:', this.value);
    // In a real implementation, you would fetch filtered data here
  });
</script>
</body>
</html>
