<%@ page import="java.sql.*" %>
<%@ page import="com.hallbooking.util.DBConnection" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard - HallSys</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<jsp:include page="../sidebar.jsp" />

<div class="main">
    <div class="topbar">
        <div class="topbar-title">Admin Dashboard</div>
    </div>

    <div class="page-body">
        
        <div class="card">
            <div class="card-header">
                <div class="card-title">Pending Booking Requests</div>
            </div>

            <div class="card-body" style="padding: 0;">
                <div class="table-wrap">
                    <table>
                        <thead>
                            <tr>
                                <th>User</th>
                                <th>Hall</th>
                                <th>Event</th>
                                <th>Date</th>
                                <th>Time</th>
                                <th>Status</th>
                                <th style="text-align: right;">Action</th>
                            </tr>
                        </thead>
                        <tbody>
                        <%
                        try (Connection con = DBConnection.getConnection();
                             PreparedStatement ps = con.prepareStatement(
                               "SELECT b.booking_id,u.name,h.hall_name,b.event_name,b.booking_date,b.start_time,b.end_time,b.status " +
                               "FROM bookings b " +
                               "JOIN users u ON b.user_id=u.id " +
                               "JOIN halls h ON b.hall_id=h.hall_id");
                             ResultSet rs = ps.executeQuery()) {
                            
                            boolean hasData = false;
                            while(rs.next()) {
                                hasData = true;
                                String status = rs.getString("status");
                                String statusClass = "pending";
                                if ("Approved".equalsIgnoreCase(status)) statusClass = "approved";
                                else if ("Rejected".equalsIgnoreCase(status)) statusClass = "rejected";
                        %>
                            <tr>
                                <td style="font-weight: 600; color: #fff;"><%= rs.getString("name") %></td>
                                <td><%= rs.getString("hall_name") %></td>
                                <td><%= rs.getString("event_name") %></td>
                                <td style="color: var(--primary); font-weight: 500;"><%= rs.getString("booking_date") %></td>
                                <td><span style="color: var(--muted);"><%= rs.getString("start_time") %> <span style="margin:0 4px;opacity:0.4;">—</span> <%= rs.getString("end_time") %></span></td>
                                <td><span class="status <%= statusClass %>"><%= status %></span></td>
                                <td style="text-align: right;">
                                    <% if ("Pending".equalsIgnoreCase(status)) { %>
                                        <form action="${pageContext.request.contextPath}/ApproveBookingServlet" method="post" style="display:inline;">
                                            <input type="hidden" name="id" value="<%=rs.getInt("booking_id")%>">
                                            <button type="submit" class="action-btn btn-approve">Approve</button>
                                        </form>
                                        <span style="margin:0 4px;"></span>
                                        <form action="${pageContext.request.contextPath}/RejectBookingServlet" method="post" style="display:inline;">
                                            <input type="hidden" name="id" value="<%=rs.getInt("booking_id")%>">
                                            <button type="submit" class="action-btn btn-reject">Reject</button>
                                        </form>
                                    <% } else { %>
                                        <span style="color: var(--muted); font-size: 12px; font-weight: 600; letter-spacing: 0.5px;">Resolved</span>
                                    <% } %>
                                </td>
                            </tr>
                        <%
                            }
                            if (!hasData) {
                        %>
                            <tr>
                                <td colspan="7" style="text-align: center; padding: 48px 0; color: var(--muted);">
                                    <div style="font-size: 32px; margin-bottom: 12px; opacity: 0.2;">🔔</div>
                                    <div style="font-size: 15px; font-weight: 500;">No requests</div>
                                    <div style="font-size: 13px; margin-top: 6px;">There are no booking requests to display.</div>
                                </td>
                            </tr>
                        <%
                            }
                        } catch(Exception e) { e.printStackTrace(); }
                        %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

    </div>
</div>

</body>
</html>
