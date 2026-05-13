package com.expense.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.ResultSet;

public class DBConnection {
    private static final String URL = "jdbc:h2:~/expense_db;AUTO_SERVER=TRUE";
    private static final String USER = "sa";
    private static final String PASSWORD = "";
    private static boolean initialized = false;

    private DBConnection() {}

    public static Connection getConnection() throws SQLException, ClassNotFoundException {
        Class.forName("org.h2.Driver");
        Connection conn = DriverManager.getConnection(URL, USER, PASSWORD);
        if (!initialized) {
            initializeDatabase(conn);
            initialized = true;
        }
        return conn;
    }

    private static void initializeDatabase(Connection conn) {
        try (Statement stmt = conn.createStatement()) {
            // Create users table
            stmt.executeUpdate("CREATE TABLE IF NOT EXISTS users (" +
                    "id INT PRIMARY KEY AUTO_INCREMENT, " +
                    "name VARCHAR(100) NOT NULL, " +
                    "email VARCHAR(120) NOT NULL UNIQUE, " +
                    "password VARCHAR(255) NOT NULL)");

            // Create transactions table
            stmt.executeUpdate("CREATE TABLE IF NOT EXISTS transactions (" +
                    "id INT PRIMARY KEY AUTO_INCREMENT, " +
                    "user_id INT NOT NULL, " +
                    "type VARCHAR(20) NOT NULL, " +
                    "category VARCHAR(100) NOT NULL, " +
                    "amount DECIMAL(12,2) NOT NULL, " +
                    "description VARCHAR(255), " +
                    "date DATE NOT NULL, " +
                    "FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE)");

            // Insert sample user if table is empty
            try (ResultSet rs = stmt.executeQuery("SELECT COUNT(*) FROM users")) {
                if (rs.next() && rs.getInt(1) == 0) {
                    stmt.executeUpdate("INSERT INTO users(name, email, password) VALUES ('Test User', 'test@example.com', 'test123')");
                }
            }

            // Insert sample transaction if table is empty
            try (ResultSet rs = stmt.executeQuery("SELECT COUNT(*) FROM transactions")) {
                if (rs.next() && rs.getInt(1) == 0) {
                    stmt.executeUpdate("INSERT INTO transactions(user_id, type, category, amount, description, date) VALUES (1, 'Expense', 'Food', 50.00, 'Lunch', CURRENT_DATE())");
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
