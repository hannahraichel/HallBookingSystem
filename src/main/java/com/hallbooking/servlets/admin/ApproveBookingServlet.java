package com.hallbooking.servlets.admin;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.hallbooking.util.DBConnection;

@WebServlet("/ApproveBookingServlet")
public class ApproveBookingServlet extends HttpServlet {

    // Changed from doGet to doPost — state-changing operations must use POST
    // to prevent CSRF and accidental triggering via URL or browser prefetch.
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Auth check — admin only
        HttpSession session = request.getSession(false);
        if (session == null || !"admin".equals(session.getAttribute("role"))) {
            response.sendRedirect(request.getContextPath() + "/user/login.jsp");
            return;
        }

        String idParam = request.getParameter("id");

        if (idParam == null || idParam.trim().isEmpty()) {
            request.setAttribute("error", "Booking ID is required.");
            request.getRequestDispatcher("/admin/adminDashboard.jsp").forward(request, response);
            return;
        }

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(
                     "UPDATE bookings SET status='Approved' WHERE booking_id=?")) {

            ps.setInt(1, Integer.parseInt(idParam.trim()));
            ps.executeUpdate();
            response.sendRedirect(request.getContextPath() + "/admin/adminDashboard.jsp");

        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid Booking ID.");
            request.getRequestDispatcher("/admin/adminDashboard.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "An error occurred. Please try again.");
            request.getRequestDispatcher("/admin/adminDashboard.jsp").forward(request, response);
        }
    }
}