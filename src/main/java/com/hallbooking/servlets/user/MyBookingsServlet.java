package com.hallbooking.servlets.user;

import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.hallbooking.util.DBConnection;

@WebServlet("/MyBookingsServlet")
public class MyBookingsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Session & authentication check
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user_id") == null) {
            response.sendRedirect(request.getContextPath() + "/user/login.jsp");
            return;
        }

        int user_id = (int) session.getAttribute("user_id");

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(
                     "SELECT b.*, h.hall_name FROM bookings b " +
                     "JOIN halls h ON b.hall_id = h.hall_id " +
                     "WHERE b.user_id=?")) {

            ps.setInt(1, user_id);

            try (ResultSet rs = ps.executeQuery()) {

                // Convert ResultSet to a List of Maps so the connection can be safely closed
                // before the JSP renders — passing a live ResultSet to a JSP is unsafe.
                List<Map<String, Object>> bookings = new ArrayList<>();

                while (rs.next()) {
                    Map<String, Object> row = new HashMap<>();
                    row.put("booking_id",   rs.getInt("booking_id"));
                    row.put("hall_name",    rs.getString("hall_name"));
                    row.put("event_name",   rs.getString("event_name"));
                    row.put("booking_date", rs.getString("booking_date"));
                    row.put("start_time",   rs.getString("start_time"));
                    row.put("end_time",     rs.getString("end_time"));
                    row.put("status",       rs.getString("status"));
                    bookings.add(row);
                }

                request.setAttribute("bookings", bookings);
                request.getRequestDispatcher("/user/myBookings.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Unable to load bookings. Please try again.");
            request.getRequestDispatcher("/user/myBookings.jsp").forward(request, response);
        }
    }
}