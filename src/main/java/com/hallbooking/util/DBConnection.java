package com.hallbooking.util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    // Move these to environment variables or a properties file for production.
    // Example: System.getenv("DB_URL"), System.getenv("DB_USER"), System.getenv("DB_PASS")
    private static final String URL  = "jdbc:mysql://localhost:3307/hall_booking_system?useSSL=false&serverTimezone=UTC";
    private static final String USER = "root";
    private static final String PASS = "";

    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new RuntimeException("MySQL JDBC Driver not found.", e);
        }
    }

    public static Connection getConnection() throws Exception {
        return DriverManager.getConnection(URL, USER, PASS);
    }
}