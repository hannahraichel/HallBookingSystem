<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login - HallSys</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<div class="auth-body">

    <div class="auth-left">
        <div class="auth-left-content">
            <h1>Hall Booking<br>System</h1>
            <p>Seamlessly reserve seminar halls and manage your organization's events with our premium booking platform.</p>
        </div>
    </div>

    <div class="auth-right">
        <div class="auth-card">
            
            <div class="auth-heading">Welcome back</div>
            <div class="auth-sub">Enter your credentials to access your account</div>

            <% 
                String error = (String) request.getAttribute("error");
                if (error != null) { 
            %>
                <div class="alert-error"><%= error %></div>
            <% } %>

            <% 
                String registered = request.getParameter("registered");
                if ("true".equals(registered)) { 
            %>
                <div class="alert-error" style="background: rgba(16,185,129,0.1); border-color: rgba(16,185,129,0.3); color: #34d399;">Registration successful! Please login.</div>
            <% } %>

            <form action="${pageContext.request.contextPath}/LoginServlet" method="post">
                <div class="form-group">
                    <label>Email Address</label>
                    <input class="form-control" type="text" name="email" placeholder="name@company.com" required>
                </div>
                
                <div class="form-group mb-4">
                    <label>Password</label>
                    <input class="form-control" type="password" name="password" placeholder="••••••••" required>
                </div>

                <div class="form-group" style="margin-top: 32px;">
                    <button type="submit" class="btn-primary" style="width: 100%;">Sign In</button>
                </div>
                
                <div class="text-center mt-4" style="font-size: 14px; color: var(--muted);">
                    Don't have an account? <a href="${pageContext.request.contextPath}/user/register.jsp" class="auth-link">Create one</a>
                </div>
            </form>

        </div>
    </div>

</div>

</body>
</html>