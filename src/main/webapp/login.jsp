<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <title>Login | Ocean View Resort</title>
        <link rel="stylesheet" type="text/css" href="css/style.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    </head>

    <body class="auth-wrapper">
        <div class="card auth-card">
            <div style="text-align: center; margin-bottom: 2rem;">
                <i class="fas fa-umbrella-beach"
                    style="font-size: 2rem; color: var(--primary); margin-bottom: 1rem;"></i>
                <h1 style="font-size: 1.8rem; color: var(--primary);">Welcome Back</h1>
                <p style="color: #7f8c8d; font-size: 0.85rem;">Ocean View Management Portal</p>
            </div>

            <% String error=request.getParameter("error"); if(error !=null) { %>
                <div
                    style="background: #fff5f5; color: #c53030; padding: 0.8rem; border-radius: 12px; margin-bottom: 1.5rem; font-size: 0.8rem; font-weight: 600; text-align: center;">
                    <i class="fas fa-exclamation-circle"></i>
                    <%= error %>
                </div>
                <% } %>

                    <% String msg=request.getParameter("msg"); if(msg !=null) { %>
                        <div
                            style="background: #f0fff4; color: #27ae60; padding: 0.8rem; border-radius: 12px; margin-bottom: 1.5rem; font-size: 0.8rem; font-weight: 600; text-align: center;">
                            <i class="fas fa-check-circle"></i>
                            <%= msg %>
                        </div>
                        <% } %>

                            <form action="auth" method="post" style="box-shadow: none; padding: 0;">
                                <input type="hidden" name="action" value="login" />
                                <div class="form-group">
                                    <label>Username</label>
                                    <input type="text" name="username" placeholder="Enter your resort ID" required>
                                </div>
                                <div class="form-group">
                                    <label>Password</label>
                                    <input type="password" name="password" placeholder="••••••••" required>
                                </div>
                                <button type="submit" class="btn"
                                    style="width: 100%; padding: 1rem; border-radius: 14px; font-weight: 700; font-size: 0.95rem;">Secure
                                    Sign In</button>
                            </form>

                            <div style="margin-top: 2rem; text-align: center; font-size: 0.85rem; color: #7f8c8d;">
                                New to the family? <a href="register.jsp"
                                    style="color: var(--primary); font-weight: 700; text-decoration: none;">Create
                                    Account</a>
                            </div>
                            <div style="margin-top: 1.5rem; text-align: center;">
                                <a href="index.jsp" style="font-size: 0.8rem; color: #bdc3c7; text-decoration: none;"><i
                                        class="fas fa-arrow-left"></i> Back to Home</a>
                            </div>
        </div>
    </body>

    </html>