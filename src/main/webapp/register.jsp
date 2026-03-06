<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <title>Register | Ocean View Resort</title>
        <link rel="stylesheet" type="text/css" href="css/style.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    </head>

    <body class="auth-wrapper">
        <div class="card auth-card" style="max-width: 480px;">
            <div style="text-align: center; margin-bottom: 2rem;">
                <i class="fas fa-user-plus" style="font-size: 2rem; color: var(--primary); margin-bottom: 1rem;"></i>
                <h1 style="font-size: 1.8rem; color: var(--primary);">Create Account</h1>
                <p style="color: #7f8c8d; font-size: 0.85rem;">Join our exclusive guest circle</p>
            </div>

            <% String error=request.getParameter("error"); if(error !=null) { %>
                <div
                    style="background: #fff5f5; color: #c53030; padding: 0.8rem; border-radius: 12px; margin-bottom: 1.5rem; font-size: 0.8rem; font-weight: 600; text-align: center;">
                    <i class="fas fa-exclamation-circle"></i>
                    <%= error %>
                </div>
                <% } %>

                    <form action="auth" method="post" style="box-shadow: none; padding: 0;">
                        <input type="hidden" name="action" value="register" />

                        <div class="form-group">
                            <label>Desired Username</label>
                            <input type="text" name="username" placeholder="e.g. jdoe88" required>
                        </div>

                        <div class="form-group">
                            <label>Full Name</label>
                            <input type="text" name="fullName" placeholder="John Doe" required>
                        </div>

                        <div class="form-group">
                            <label>Email Address</label>
                            <input type="email" name="contact" placeholder="name@example.com" required>
                        </div>

                        <div class="form-group">
                            <label>Secure Password</label>
                            <input type="password" name="password" placeholder="••••••••" required>
                        </div>

                        <button type="submit" class="btn"
                            style="width: 100%; padding: 1rem; border-radius: 14px; font-weight: 700; font-size: 0.95rem; margin-top: 1rem;">Register
                            Now</button>
                    </form>

                    <div style="margin-top: 2rem; text-align: center; font-size: 0.85rem; color: #7f8c8d;">
                        Already have an account? <a href="login.jsp"
                            style="color: var(--primary); font-weight: 700; text-decoration: none;">Sign In</a>
                    </div>
                    <div style="margin-top: 1.5rem; text-align: center;">
                        <a href="index.jsp" style="font-size: 0.8rem; color: #bdc3c7; text-decoration: none;"><i
                                class="fas fa-arrow-left"></i> Back to Home</a>
                    </div>
        </div>
    </body>

    </html>