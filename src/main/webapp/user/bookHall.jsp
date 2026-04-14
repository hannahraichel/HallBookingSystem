<%@ page import="java.sql.*" %>
<%@ page import="com.hallbooking.util.DBConnection" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Book Hall - HallSys</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<jsp:include page="../sidebar.jsp" />

<div class="main">
    <div class="topbar">
        <div class="topbar-title">Reserve a Seminar Hall</div>
    </div>

    <div class="page-body">
        
        <div class="card" style="max-width: 600px; padding: 32px;">
            <div class="card-title" style="margin-bottom: 24px;">Booking Details</div>
            
            <% 
                String error = (String) request.getAttribute("error");
                if (error != null) { 
            %>
                <div class="alert-error"><%= error %></div>
            <% } %>

            <form action="${pageContext.request.contextPath}/BookingServlet" method="post">
                
                <div class="form-group">
                    <label>Select Hall</label>
                    <select name="hall_id" class="form-control">
                        <%
                        try (Connection con = DBConnection.getConnection();
                             Statement st = con.createStatement();
                             ResultSet rs = st.executeQuery("SELECT * FROM halls")) {
                            
                            while(rs.next()) {
                        %>
                        <option value="<%=rs.getInt("hall_id")%>"><%=rs.getString("hall_name")%> (Capacity: <%=rs.getInt("capacity")%>)</option>
                        <%
                            }
                        } catch (Exception e) {}
                        %>
                    </select>
                </div>

                <div class="form-group">
                    <label>Event Name</label>
                    <input type="text" name="event_name" class="form-control" required placeholder="e.g. AI Symposium 2026">
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label>Booking Date</label>
                        <input type="date" name="booking_date" class="form-control" required>
                    </div>
                    <div class="form-group">
                        <!-- Empty spacer or could be used for other elements -->
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label>Start Time</label>
                        <input type="time" name="start_time" class="form-control" required>
                    </div>
                    
                    <div class="form-group">
                        <label>End Time</label>
                        <input type="time" name="end_time" class="form-control" required>
                    </div>
                </div>

                <div class="form-group" style="margin-top: 32px; margin-bottom: 0;">
                    <button type="submit" class="btn-primary" style="width: 100%;">Submit Booking Request</button>
                </div>
                
            </form>
        </div>

    </div>
</div>

</body>
</html>