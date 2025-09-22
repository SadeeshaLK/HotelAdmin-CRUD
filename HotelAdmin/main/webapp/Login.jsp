<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Login</title>
    <style>
        body { font-family: Arial; background: #f4f4f4; display: flex; justify-content: center; align-items: center; height: 100vh; }
        .login-container { background: white; padding: 2rem; border-radius: 8px; box-shadow: 0 0 10px rgba(0,0,0,0.1); width: 300px; }
        h2 { text-align: center; margin-bottom: 1.5rem; }
        .form-group { margin-bottom: 1rem; }
        input { width: 100%; padding: 0.5rem; border: 1px solid #ddd; border-radius: 4px; }
        button { width: 100%; padding: 0.75rem; background-color: #4CAF50; color: white; border: none; border-radius: 4px; cursor: pointer; }
        .signup-link { text-align: center; margin-top: 1rem; }
        .error { color: red; text-align: center; margin-bottom: 1rem; }
    </style>
</head>
<body>
<div class="login-container">
    <h2>Admin Login</h2>
    <% String error = request.getParameter("error"); %>
    <% if (error != null) { %>
        <div class="error">
            <% if ("InvalidCredentials".equals(error)) { %>Invalid credentials. Please try again.<% } %>
        </div>
    <% } %>
    <form action="<%=request.getContextPath()%>/adminLogin" method="post">
        <div class="form-group">
            <label for="userID">User ID</label>
            <input type="text" id="userID" name="userID" required>
        </div>
        <div class="form-group">
            <label for="password">Password</label>
            <input type="password" id="password" name="password" required>
        </div>
        <button type="submit">Login</button>
    </form>
    <div class="signup-link">
        Don't have an account? <a href="Signup.jsp">Sign up</a>
    </div>
</div>
</body>
</html>