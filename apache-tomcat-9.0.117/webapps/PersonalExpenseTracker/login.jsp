<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login - Expense Tracker</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/style.css">
</head>
<body>
<div class="auth-container">
    <div class="card auth-card">
        <h2>Welcome Back</h2>
        <p class="subtext">Login to manage your expenses and income.</p>
        <% if (request.getAttribute("error") != null) { %>
        <p class="error"><%= request.getAttribute("error") %></p>
        <% } %>
        <form action="<%= request.getContextPath() %>/login" method="post">
            <label>Email</label>
            <input type="email" name="email" required>

            <label>Password</label>
            <input type="password" name="password" required>

            <button class="btn btn-primary mt-16" type="submit">Login</button>
        </form>
        <p class="footer-note">New user? <a href="<%= request.getContextPath() %>/register.jsp">Register here</a></p>
    </div>
</div>
</body>
</html>
