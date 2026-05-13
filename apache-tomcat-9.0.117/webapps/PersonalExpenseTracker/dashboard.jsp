<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.expense.model.User" %>
<%
User user = (User) session.getAttribute("user");
if (user == null) {
    response.sendRedirect(request.getContextPath() + "/login.jsp");
    return;
}
Object incomeObj = request.getAttribute("incomeTotal");
Object expenseObj = request.getAttribute("expenseTotal");
Object balanceObj = request.getAttribute("balance");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard - Expense Tracker</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/style.css">
</head>
<body>
<div class="container">
    <div class="topbar">
        <div>
            <h2>Welcome, <%= user.getName() %></h2>
            <p class="subtext">Track your spending and keep your finances healthy.</p>
        </div>
        <div class="nav-links">
            <a class="btn btn-primary" href="<%= request.getContextPath() %>/addTransaction.jsp">Add Transaction</a>
            <a class="btn btn-secondary" href="<%= request.getContextPath() %>/transactions">View Transactions</a>
            <a class="btn btn-danger" href="<%= request.getContextPath() %>/logout">Logout</a>
        </div>
    </div>

    <div class="stats-grid">
        <div class="card stat-card">
            <div class="stat-label">Total Income</div>
            <div class="stat-value income"><%= incomeObj != null ? incomeObj : 0 %></div>
        </div>
        <div class="card stat-card">
            <div class="stat-label">Total Expense</div>
            <div class="stat-value expense"><%= expenseObj != null ? expenseObj : 0 %></div>
        </div>
        <div class="card stat-card">
            <div class="stat-label">Balance</div>
            <div class="stat-value"><%= balanceObj != null ? balanceObj : 0 %></div>
        </div>
    </div>
</div>
</body>
</html>
