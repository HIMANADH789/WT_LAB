package com.expense.controller;

import com.expense.dao.TransactionDAO;
import com.expense.model.User;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

public class DeleteTransactionServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("user");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        try {
            int id = Integer.parseInt(req.getParameter("id"));
            new TransactionDAO().deleteTransaction(id, user.getId());
        } catch (NumberFormatException ignored) {
            // Ignore invalid IDs and redirect to the list page.
        }

        resp.sendRedirect(req.getContextPath() + "/transactions");
    }
}
