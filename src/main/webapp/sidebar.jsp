<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String role = (String) session.getAttribute("role");
    // Ensure safety
    if (role == null) {
        role = "";
    }
%>
<div class="sidebar">
    <div class="sidebar-logo">
        <div class="logo-icon">H</div>
        <div class="logo-text">HallSys</div>
    </div>
    
    <div class="sidebar-section">Menu</div>
    
    <% if ("admin".equals(role)) { %>
        <a href="${pageContext.request.contextPath}/admin/adminDashboard.jsp" class="nav-link">Admin Dashboard</a>
        <a href="${pageContext.request.contextPath}/admin/manageHalls.jsp" class="nav-link">Manage Halls</a>
    <% } else { %>
        <a href="${pageContext.request.contextPath}/user/dashboard.jsp" class="nav-link">Dashboard</a>
        <a href="${pageContext.request.contextPath}/user/bookHall.jsp" class="nav-link">Book Hall</a>
        <a href="${pageContext.request.contextPath}/MyBookingsServlet" class="nav-link">My Bookings</a>
    <% } %>

    <div class="sidebar-footer">
        <a href="${pageContext.request.contextPath}/LogoutServlet" class="logout-btn">Logout</a>
    </div>
</div>
