<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.expense.model.User" %>
<%
User user = (User) session.getAttribute("user");
if (user == null) {
    response.sendRedirect(request.getContextPath() + "/login.jsp");
    return;
}
%>
<!DOCTYPE html>
<html>
<head>
    <title>Add Transaction - Expense Tracker</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/style.css">
</head>
<body>
<div class="container">
    <div class="topbar">
        <div>
            <h2>Add Transaction</h2>
            <p class="subtext">Add your income or expense record.</p>
        </div>
        <div class="nav-links">
            <a class="btn btn-secondary" href="<%= request.getContextPath() %>/dashboard">Back to Dashboard</a>
            <a class="btn btn-primary" href="<%= request.getContextPath() %>/transactions">View Transactions</a>
        </div>
    </div>

    <div class="card auth-card" style="max-width:560px;">
        <% if (request.getAttribute("error") != null) { %>
        <p class="error"><%= request.getAttribute("error") %></p>
        <% } %>
        <form action="<%= request.getContextPath() %>/add" method="post">
            <label>Type</label>
            <select name="type" required>
                <option value="Income">Income</option>
                <option value="Expense">Expense</option>
            </select>

            <label>Category</label>
            <input type="text" name="category" required>

            <label>Amount</label>
            <input type="number" name="amount" step="0.01" min="0" required>

            <label>Description</label>
            <input type="text" name="description">

            <label>Date</label>
            <input type="date" name="date" required>

            <button class="btn btn-primary mt-16" type="submit">Save Transaction</button>
        </form>
    </div>
</div>
</body>
</html>
