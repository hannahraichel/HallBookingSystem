<%@ page import="java.sql.*" %>
<%@ page import="com.hallbooking.util.DBConnection" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manage Halls - HallSys</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<jsp:include page="../sidebar.jsp" />

<div class="main">
    <div class="topbar">
        <div class="topbar-title">Manage Halls</div>
    </div>

    <div class="page-body">

        <!-- ADD HALL FORM -->
        <div class="card" style="margin-bottom: 32px; border-color: rgba(99, 102, 241, 0.3);">
            <div class="card-header" style="background: rgba(99, 102, 241, 0.05);">
                <div class="card-title" style="color: #818cf8;">Add New Hall</div>
            </div>

            <div class="card-body">
                <form action="${pageContext.request.contextPath}/AddHallServlet" method="post">
                    <div class="form-row">
                        <div class="form-group mb-0">
                            <label>Hall Name</label>
                            <input class="form-control" type="text" name="hall_name" placeholder="E.g. Main Auditorium" required>
                        </div>
                        <div class="form-group mb-0">
                            <label>Capacity</label>
                            <input class="form-control" type="number" name="capacity" placeholder="E.g. 50" required>
                        </div>
                    </div>
                    
                    <div class="form-group mt-4">
                        <label>Location</label>
                        <input class="form-control" type="text" name="location" placeholder="E.g. Ground Floor, Block B" required>
                    </div>

                    <div class="form-group" style="margin-top: 24px; margin-bottom: 0;">
                        <button type="submit" class="btn-primary" style="background: linear-gradient(135deg, #10b981, #059669);">+ Add Hall</button>
                    </div>
                </form>
            </div>
        </div>

        <!-- TABLE CARD -->
        <div class="card">
            <div class="card-header">
                <div class="card-title">Hall Directory</div>
            </div>

            <div class="card-body" style="padding: 0;">
                <div class="table-wrap">
                    <table>
                        <thead>
                            <tr>
                                <th style="width: 5%;">ID</th>
                                <th style="width: 25%;">Name</th>
                                <th style="width: 15%;">Capacity</th>
                                <th style="width: 30%;">Location</th>
                                <th style="text-align: right; width: 25%;">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                        <%
                        try (Connection con = DBConnection.getConnection();
                             PreparedStatement ps = con.prepareStatement("SELECT * FROM halls");
                             ResultSet rs = ps.executeQuery()) {
                            
                            boolean hasData = false;
                            while(rs.next()) {
                                hasData = true;
                        %>
                            <tr>
                                <td style="color: var(--muted);"><%=rs.getInt("hall_id")%></td>
                                
                                <form action="${pageContext.request.contextPath}/UpdateHallServlet" method="post">
                                <td>
                                    <input type="hidden" name="hall_id" value="<%=rs.getInt("hall_id")%>">
                                    <input class="input-inline" name="hall_name" value="<%=rs.getString("hall_name")%>" required style="width:100%; max-width:100%;">
                                </td>

                                <td>
                                    <input class="input-inline" type="number" name="capacity" value="<%=rs.getInt("capacity")%>" required style="width: 80px;">
                                </td>

                                <td>
                                    <input class="input-inline" name="location" value="<%=rs.getString("location")%>" required style="width:100%; max-width:100%;">
                                </td>

                                <td style="text-align: right;">
                                    <button type="submit" class="action-btn btn-edit">Update</button>
                                </form>
                                    <span style="margin:0 4px;"></span>
                                    <form action="${pageContext.request.contextPath}/DeleteHallServlet" method="post" style="display:inline;">
                                        <input type="hidden" name="id" value="<%=rs.getInt("hall_id")%>">
                                        <button type="submit" class="action-btn btn-delete">Delete</button>
                                    </form>
                                </td>
                            </tr>
                        <%
                            }
                            if (!hasData) {
                        %>
                            <tr>
                                <td colspan="5" style="text-align: center; padding: 48px 0; color: var(--muted);">
                                    <div style="font-size: 32px; margin-bottom: 12px; opacity: 0.2;">🏢</div>
                                    <div style="font-size: 15px; font-weight: 500;">No Halls Found</div>
                                    <div style="font-size: 13px; margin-top: 6px;">Add a new hall using the form above to get started.</div>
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