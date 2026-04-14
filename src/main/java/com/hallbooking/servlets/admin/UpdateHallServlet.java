package com.hallbooking.servlets.admin;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.hallbooking.util.DBConnection;

@WebServlet("/UpdateHallServlet")
public class UpdateHallServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Auth check — admin only
        HttpSession session = request.getSession(false);
        if (session == null || !"admin".equals(session.getAttribute("role"))) {
            response.sendRedirect(request.getContextPath() + "/user/login.jsp");
            return;
        }

        String hall_id_str = request.getParameter("hall_id");
        String hall_name   = request.getParameter("hall_name");
        String capacity    = request.getParameter("capacity");
        String location    = request.getParameter("location");

        // Input validation
        if (hall_id_str == null || hall_id_str.trim().isEmpty() ||
            hall_name == null || hall_name.trim().isEmpty() ||
            capacity == null || capacity.trim().isEmpty() ||
            location == null || location.trim().isEmpty()) {
            request.setAttribute("error", "All fields are required.");
            request.getRequestDispatcher("/admin/manageHalls.jsp").forward(request, response);
            return;
        }

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(
                     "UPDATE halls SET hall_name=?, capacity=?, location=? WHERE hall_id=?")) {

            ps.setString(1, hall_name.trim());
            ps.setInt(2, Integer.parseInt(capacity.trim()));
            ps.setString(3, location.trim());
            ps.setInt(4, Integer.parseInt(hall_id_str.trim()));

            ps.executeUpdate();
            response.sendRedirect(request.getContextPath() + "/admin/manageHalls.jsp");

        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid numeric value provided.");
            request.getRequestDispatcher("/admin/manageHalls.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "An error occurred. Please try again.");
            request.getRequestDispatcher("/admin/manageHalls.jsp").forward(request, response);
        }
    }
}