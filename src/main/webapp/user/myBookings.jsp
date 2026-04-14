<%@ page import="java.sql.*" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Bookings - HallSys</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<jsp:include page="../sidebar.jsp" />

<div class="main">
    <div class="topbar">
        <div class="topbar-title">My Bookings</div>
    </div>

    <div class="page-body">
        
        <div class="card">
            <div class="card-header">
                <div class="card-title">Booking History</div>
            </div>

            <div class="card-body" style="padding: 0;">
                <div class="table-wrap">
                    <table>
                        <thead>
                            <tr>
                                <th>Hall</th>
                                <th>Event Name</th>
                                <th>Date</th>
                                <th>Schedule</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                        <%
                        List<Map<String, Object>> bookings = (List<Map<String, Object>>) request.getAttribute("bookings");
                        if (bookings != null && !bookings.isEmpty()) {
                            for (Map<String, Object> row : bookings) {
                                String status = (String) row.get("status");
                                String statusClass = "pending";
                                if ("Approved".equalsIgnoreCase(status)) statusClass = "approved";
                                else if ("Rejected".equalsIgnoreCase(status)) statusClass = "rejected";
                        %>
                            <tr>
                                <td style="font-weight: 600; color: #fff;"><%= row.get("hall_name") %></td>
                                <td><%= row.get("event_name") %></td>
                                <td style="color: var(--primary); font-weight: 500;"><%= row.get("booking_date") %></td>
                                <td><span style="color: var(--muted);"><%= row.get("start_time") %> <span style="margin:0 4px;opacity:0.4;">—</span> <%= row.get("end_time") %></span></td>
                                <td><span class="status <%= statusClass %>"><%= status %></span></td>
                            </tr>
                        <%
                            }
                        } else {
                        %>
                            <tr>
                                <td colspan="5" style="text-align: center; padding: 48px 0; color: var(--muted);">
                                    <div style="font-size: 32px; margin-bottom: 12px; opacity: 0.2;">📅</div>
                                    <div style="font-size: 15px; font-weight: 500;">No bookings found</div>
                                    <div style="font-size: 13px; margin-top: 6px;">You haven't requested any seminar halls yet.</div>
                                </td>
                            </tr>
                        <%
                        }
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