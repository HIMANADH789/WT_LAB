<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.expense.model.Transaction" %>
<%@ page import="com.expense.model.User" %>
<%
User user = (User) session.getAttribute("user");
if (user == null) {
    response.sendRedirect(request.getContextPath() + "/login.jsp");
    return;
}

List<Transaction> transactions = (List<Transaction>) request.getAttribute("transactions");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Transactions - Expense Tracker</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/style.css">
</head>
<body>
<div class="container">
    <div class="topbar">
        <div>
            <h2>Your Transactions</h2>
            <p class="subtext">View, track, and remove entries when needed.</p>
        </div>
        <div class="nav-links">
            <a class="btn btn-primary" href="<%= request.getContextPath() %>/addTransaction.jsp">Add Transaction</a>
            <a class="btn btn-secondary" href="<%= request.getContextPath() %>/dashboard">Back to Dashboard</a>
        </div>
    </div>

    <div class="table-wrap">
        <table>
            <tr>
                <th>Type</th>
                <th>Category</th>
                <th>Amount</th>
                <th>Description</th>
                <th>Date</th>
                <th>Action</th>
            </tr>
            <% if (transactions != null && !transactions.isEmpty()) {
                for (Transaction t : transactions) { %>
            <tr>
                <td><%= t.getType() %></td>
                <td><%= t.getCategory() %></td>
                <td><%= t.getAmount() %></td>
                <td><%= t.getDescription() %></td>
                <td><%= t.getDate() %></td>
                <td><a class="btn btn-danger" href="<%= request.getContextPath() %>/delete?id=<%= t.getId() %>" onclick="return confirm('Delete this transaction?');">Delete</a></td>
            </tr>
            <%  }
            } else { %>
            <tr>
                <td class="center-text" colspan="6">No transactions found.</td>
            </tr>
            <% } %>
        </table>
    </div>
</div>
</body>
</html>
