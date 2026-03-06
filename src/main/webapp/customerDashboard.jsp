<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.oceanview.model.User" %>
        <% User user=(User) session.getAttribute("user"); if (user==null ||
            !"customer".equalsIgnoreCase(user.getRole())) { response.sendRedirect("login.jsp?error=Unauthorized");
            return; } %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Guest Portal | Ocean View Resort</title>
                <link rel="stylesheet" type="text/css" href="css/style.css">
                <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
            </head>

            <body class="app-wrapper">
                <div class="dashboard-container">
                    <%@ include file="header_top.jsp" %>

                        <main class="main-content">
                            <div style="margin-bottom: 2rem;">
                                <h1 style="font-size: 1.5rem; color: var(--primary);">Welcome to Paradise</h1>
                                <p style="color: #7f8c8d; font-size: 0.9rem;">Hello, <%= user.getUsername() %>. Your
                                        sanctuary by the ocean awaits.</p>
                            </div>

                            <div class="dashboard-grid">
                                <div class="card" style="text-align: center;">
                                    <i class="fas fa-calendar-alt"
                                        style="font-size: 2rem; color: var(--primary); margin-bottom: 1rem;"></i>
                                    <h3 style="margin-bottom: 0.5rem;">Your Bookings</h3>
                                    <p style="font-size: 0.85rem; color: #666; margin-bottom: 1.5rem;">Manage your
                                        upcoming stays and history.</p>
                                    <a href="myReservations.jsp" class="btn" style="width: 100%;">View My Stays</a>
                                </div>
                                <div class="card" style="text-align: center;">
                                    <i class="fas fa-bed"
                                        style="font-size: 2rem; color: var(--primary); margin-bottom: 1rem;"></i>
                                    <h3 style="margin-bottom: 0.5rem;">New Reservation</h3>
                                    <p style="font-size: 0.85rem; color: #666; margin-bottom: 1.5rem;">Discover our
                                        luxury rooms and suites.</p>
                                    <a href="bookRoom.jsp" class="btn" style="width: 100%;">Book a Room</a>
                                </div>
                            </div>

                            <div class="card"
                                style="background: linear-gradient(rgba(108, 92, 231, 0.1), rgba(108, 92, 231, 0.1)); border: 1px dashed var(--primary);">
                                <h3 style="color: var(--primary); margin-bottom: 0.5rem;">Special Offer</h3>
                                <p style="color: #444; font-size: 0.9rem;">Enjoy 20% off on spa treatments during your
                                    stay! Contact the front desk for details.</p>
                            </div>
                        </main>
                </div>
            </body>

            </html>