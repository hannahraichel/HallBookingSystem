<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Register - HallSys</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<div class="auth-body">

    <div class="auth-left">
        <div class="auth-left-content">
            <h1>Join HallSys<br>Today</h1>
            <p>Create an account to start reserving seminar halls instantly and stay on top of your schedule.</p>
        </div>
    </div>

    <div class="auth-right">
        <div class="auth-card">
            
            <div class="auth-heading">Create Account</div>
            <div class="auth-sub">Fill in your details to get started</div>

            <% 
                String error = (String) request.getAttribute("error");
                if (error != null) { 
            %>
                <div class="alert-error"><%= error %></div>
            <% } %>

            <form action="${pageContext.request.contextPath}/RegisterServlet" method="post">
                
                <div class="form-group">
                    <label>Full Name</label>
                    <input class="form-control" type="text" name="name" placeholder="John Doe" required>
                </div>
                
                <div class="form-group">
                    <label>Email Address</label>
                    <input class="form-control" type="email" name="email" placeholder="name@company.com" required>
                </div>
                
                <div class="form-group mb-4">
                    <label>Password</label>
                    <input class="form-control" type="password" name="password" placeholder="••••••••" required>
                </div>

                <div class="form-group" style="margin-top: 32px;">
                    <button type="submit" class="btn-primary" style="width: 100%;">Create Account</button>
                </div>
                
                <div class="text-center mt-4" style="font-size: 14px; color: var(--muted);">
                    Already have an account? <a href="${pageContext.request.contextPath}/user/login.jsp" class="auth-link">Sign in instead</a>
                </div>
            </form>

        </div>
    </div>

</div>

</body>
</html>