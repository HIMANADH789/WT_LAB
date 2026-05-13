package com.expense.controller;

import com.expense.dao.TransactionDAO;
import com.expense.model.Transaction;
import com.expense.model.User;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

public class AddTransactionServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("user");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        double amount;
        try {
            amount = Double.parseDouble(req.getParameter("amount"));
        } catch (NumberFormatException e) {
            req.setAttribute("error", "Amount must be a number.");
            req.getRequestDispatcher("/addTransaction.jsp").forward(req, resp);
            return;
        }

        Transaction t = new Transaction(
                user.getId(),
                req.getParameter("type"),
                req.getParameter("category"),
                amount,
                req.getParameter("description"),
                req.getParameter("date")
        );

        new TransactionDAO().addTransaction(t);
        resp.sendRedirect(req.getContextPath() + "/transactions");
    }
}
