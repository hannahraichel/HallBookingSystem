package com.hallbooking.servlets.user;

import java.io.IOException;
import java.security.MessageDigest;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.hallbooking.util.DBConnection;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email    = request.getParameter("email");
        String password = request.getParameter("password");

        // Input validation
        if (email == null || email.trim().isEmpty() ||
            password == null || password.trim().isEmpty()) {
            request.setAttribute("error", "Email and password are required.");
            request.getRequestDispatcher("/user/login.jsp").forward(request, response);
            return;
        }

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(
                     "SELECT * FROM users WHERE email=?")) {

            ps.setString(1, email.trim());

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    String storedHash = rs.getString("password");
                    String inputHash  = hashPassword(password);

                    boolean authenticated = false;
                    
                    if (storedHash.equals(inputHash)) {
                        authenticated = true;
                    } else if (storedHash.equals(password)) {
                        // Legacy plaintext authentication success
                        authenticated = true;
                        // Transparently upgrade password to hash
                        try (PreparedStatement updatePs = con.prepareStatement(
                                "UPDATE users SET password=? WHERE id=?")) {
                            updatePs.setString(1, inputHash);
                            updatePs.setInt(2, rs.getInt("id"));
                            updatePs.executeUpdate();
                        }
                    }

                    if (authenticated) {

                        int    user_id = rs.getInt("id");
                        String role    = rs.getString("role");

                        // Invalidate old session before creating a new one (session fixation prevention)
                        request.getSession(false);
                        HttpSession session = request.getSession(true);
                        session.setAttribute("user_id", user_id);
                        session.setAttribute("role", role);

                        if ("admin".equals(role)) {
                            response.sendRedirect(request.getContextPath() + "/admin/adminDashboard.jsp");
                        } else {
                            response.sendRedirect(request.getContextPath() + "/user/dashboard.jsp");
                        }

                    } else {
                        request.setAttribute("error", "Invalid email or password.");
                        request.getRequestDispatcher("/user/login.jsp").forward(request, response);
                    }

                } else {
                    request.setAttribute("error", "Invalid email or password.");
                    request.getRequestDispatcher("/user/login.jsp").forward(request, response);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "An error occurred. Please try again.");
            request.getRequestDispatcher("/user/login.jsp").forward(request, response);
        }
    }

    /**
     * Hashes a password using SHA-256.
     * For production, prefer BCrypt (add bcrypt dependency to pom.xml).
     */
    private String hashPassword(String password) throws Exception {
        MessageDigest md = MessageDigest.getInstance("SHA-256");
        byte[] hash = md.digest(password.getBytes("UTF-8"));
        StringBuilder sb = new StringBuilder();
        for (byte b : hash) {
            sb.append(String.format("%02x", b));
        }
        return sb.toString();
    }
}