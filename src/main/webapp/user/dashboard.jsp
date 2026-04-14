<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Dashboard - HallSys</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<jsp:include page="../sidebar.jsp" />

<div class="main">
    <div class="topbar">
        <div class="topbar-title">Dashboard Overview</div>
    </div>

    <div class="page-body">
        
        <% 
            String success = request.getParameter("bookingSuccess");
            if ("true".equals(success)) { 
        %>
            <div class="alert-error" style="background: rgba(16,185,129,0.1); border-color: rgba(16,185,129,0.3); color: #34d399;">
                Booking was placed successfully!
            </div>
        <% } %>

        <div class="stats-row" style="grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));">
            <div class="card p-3" style="padding: 24px;">
                <h5 style="margin-bottom: 12px; color: var(--muted); font-size: 14px; text-transform: uppercase; letter-spacing: 1px;">Book a Hall</h5>
                <p style="margin-bottom: 24px; font-size: 14px; color: var(--text);">Need a space for your next event? Reserve one of our premium seminar halls instantly.</p>
                <a href="${pageContext.request.contextPath}/user/bookHall.jsp" class="btn-primary">Book Now</a>
            </div>

            <div class="card p-3" style="padding: 24px;">
                <h5 style="margin-bottom: 12px; color: var(--muted); font-size: 14px; text-transform: uppercase; letter-spacing: 1px;">My Bookings</h5>
                <p style="margin-bottom: 24px; font-size: 14px; color: var(--text);">View your upcoming and past reservations, and check their approval status.</p>
                <a href="${pageContext.request.contextPath}/MyBookingsServlet" class="btn-primary" style="background: linear-gradient(135deg, #10b981, #059669);">View Bookings</a>
            </div>
        </div>
    </div>
</div>

</body>
</html>