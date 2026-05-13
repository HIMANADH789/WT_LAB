package com.expense.controller;

import com.expense.dao.TransactionDAO;
import com.expense.model.Transaction;
import com.expense.model.User;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

public class DashboardServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("user");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        List<Transaction> transactions = new TransactionDAO().getTransactionsByUser(user.getId());
        double income = 0.0;
        double expense = 0.0;
        for (Transaction t : transactions) {
            if ("Income".equalsIgnoreCase(t.getType())) {
                income += t.getAmount();
            } else {
                expense += t.getAmount();
            }
        }

        req.setAttribute("incomeTotal", income);
        req.setAttribute("expenseTotal", expense);
        req.setAttribute("balance", income - expense);
        req.getRequestDispatcher("/dashboard.jsp").forward(req, resp);
    }
}
