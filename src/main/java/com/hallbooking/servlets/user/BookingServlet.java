package com.hallbooking.servlets.user;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.hallbooking.util.DBConnection;

@WebServlet("/BookingServlet")
public class BookingServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Session & authentication check
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user_id") == null) {
            response.sendRedirect(request.getContextPath() + "/user/login.jsp");
            return;
        }

        int user_id = (int) session.getAttribute("user_id");

        String hall_id      = request.getParameter("hall_id");
        String event_name   = request.getParameter("event_name");
        String booking_date = request.getParameter("booking_date");
        String start_time   = request.getParameter("start_time");
        String end_time     = request.getParameter("end_time");

        // Input validation
        if (hall_id == null || hall_id.trim().isEmpty() ||
            event_name == null || event_name.trim().isEmpty() ||
            booking_date == null || booking_date.trim().isEmpty() ||
            start_time == null || start_time.trim().isEmpty() ||
            end_time == null || end_time.trim().isEmpty()) {
            request.setAttribute("error", "All fields are required.");
            request.getRequestDispatcher("/user/bookHall.jsp").forward(request, response);
            return;
        }

        try (Connection con = DBConnection.getConnection()) {

            // CHECK AVAILABILITY
            String checkQuery = "SELECT * FROM bookings " +
                                "WHERE hall_id=? AND booking_date=? AND status='Approved' " +
                                "AND (start_time < ? AND end_time > ?)";

            try (PreparedStatement checkPs = con.prepareStatement(checkQuery)) {

                checkPs.setString(1, hall_id);
                checkPs.setString(2, booking_date);
                checkPs.setString(3, end_time);
                checkPs.setString(4, start_time);

                try (ResultSet checkRs = checkPs.executeQuery()) {
                    if (checkRs.next()) {
                        request.setAttribute("error", "Hall already booked for this time slot. Please try another time.");
                        request.getRequestDispatcher("/user/bookHall.jsp").forward(request, response);
                        return;
                    }
                }
            }

            // INSERT BOOKING
            String insertQuery = "INSERT INTO bookings(user_id, hall_id, event_name, booking_date, start_time, end_time, status) " +
                                 "VALUES(?,?,?,?,?,?,?)";

            try (PreparedStatement ps = con.prepareStatement(insertQuery)) {

                ps.setInt(1, user_id);
                ps.setString(2, hall_id);
                ps.setString(3, event_name);
                ps.setString(4, booking_date);
                ps.setString(5, start_time);
                ps.setString(6, end_time);
                ps.setString(7, "Pending");

                int i = ps.executeUpdate();

                if (i > 0) {
                    response.sendRedirect(request.getContextPath() + "/user/dashboard.jsp?bookingSuccess=true");
                } else {
                    request.setAttribute("error", "Booking failed. Please try again.");
                    request.getRequestDispatcher("/user/bookHall.jsp").forward(request, response);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "An error occurred. Please try again.");
            request.getRequestDispatcher("/user/bookHall.jsp").forward(request, response);
        }
    }
}