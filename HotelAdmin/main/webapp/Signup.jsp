<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Sign Up</title>
    <style>
        body { font-family: Arial; background: #f4f4f4; display: flex; justify-content: center; align-items: center; height: 100vh; }
        .signup-container { background: white; padding: 2rem; border-radius: 8px; box-shadow: 0 0 10px rgba(0,0,0,0.1); width: 300px; }
        h2 { text-align: center; margin-bottom: 1.5rem; }
        .form-group { margin-bottom: 1rem; }
        input { width: 100%; padding: 0.5rem; border: 1px solid #ddd; border-radius: 4px; }
        button { width: 100%; padding: 0.75rem; background-color: #4CAF50; color: white; border: none; border-radius: 4px; cursor: pointer; }
        .password-requirements { font-size: 0.8rem; color: #666; margin-bottom: 1rem; }
        .error { color: red; text-align: center; margin-bottom: 1rem; }
    </style>
</head>
<body>
<div class="signup-container">
    <h2>Admin Sign Up</h2>
    <% String error = request.getParameter("error"); if (error != null) { %>
        <div class="error">
            <% if ("MissingFields".equals(error)) { %>Please fill in all fields.<% } %>
            <% if ("InvalidUserID".equals(error)) { %>UserID must be 5 characters: 2 letters + 3 digits.<% } %>
            <% if ("PasswordMismatch".equals(error)) { %>Passwords do not match.<% } %>
            <% if ("InvalidPassword".equals(error)) { %>Password must be 6 chars with at least 1 digit and 1 special char.<% } %>
            <% if ("UserExists".equals(error)) { %>User ID already exists.<% } %>
            <% if ("ServerError".equals(error)) { %>Something went wrong. Try again later.<% } %>
        </div>
    <% } %>
    <form action="<%=request.getContextPath()%>/adminSignup" method="post">
        <div class="form-group">
            <label for="userID">User ID</label>
            <input type="text" id="userID" name="userID" required>
        </div>
        <div class="form-group">
            <label for="password">Password</label>
            <input type="password" id="password" name="password" required>
        </div>
        <div class="form-group">
            <label for="confirmPassword">Confirm Password</label>
            <input type="password" id="confirmPassword" name="confirmPassword" required>
        </div>
        <div class="password-requirements">Password must be exactly 6 characters, with 1 digit and 1 special character.</div>
        <button type="submit">Sign Up</button>
    </form>
</div>
</body>
</html>