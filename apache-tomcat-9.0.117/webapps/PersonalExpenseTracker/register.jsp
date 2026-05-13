<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Register - Expense Tracker</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/style.css">
</head>
<body>
<div class="auth-container">
    <div class="card auth-card">
        <h2>Create Account</h2>
        <p class="subtext">Sign up to start tracking your money better.</p>
        <% if (request.getAttribute("error") != null) { %>
        <p class="error"><%= request.getAttribute("error") %></p>
        <% } %>
        <form action="<%= request.getContextPath() %>/register" method="post">
            <label>Name</label>
            <input type="text" name="name" required>

            <label>Email</label>
            <input type="email" name="email" required>

            <label>Password</label>
            <input type="password" name="password" required>

            <button class="btn btn-primary mt-16" type="submit">Register</button>
        </form>
        <p class="footer-note">Already registered? <a href="<%= request.getContextPath() %>/login.jsp">Login</a></p>
    </div>
</div>
</body>
</html>
