<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.oceanview.model.User" %>
        <% User user=(User) session.getAttribute("user"); if (user==null || !"staff".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect("login.jsp?error=Unauthorized"); return; } %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Staff Portal | Ocean View Resort</title>
                <link rel="stylesheet" type="text/css" href="css/style.css">
                <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
            </head>

            <body class="app-wrapper">
                <div class="dashboard-container">
                    <%@ include file="header_top.jsp" %>

                        <main class="main-content">
                            <div style="margin-bottom: 2rem;">
                                <h1 style="font-size: 1.5rem; color: var(--primary);">Front Desk Operations</h1>
                                <p style="color: #7f8c8d; font-size: 0.9rem;">Welcome, <%= user.getUsername() %>. Review
                                        guest arrivals and room status.</p>
                            </div>

                            <div class="dashboard-grid">
                                <div class="card metric-card">
                                    <div class="metric-value">05</div>
                                    <div class="metric-label">ARRIVALS TODAY</div>
                                </div>
                                <div class="card metric-card">
                                    <div class="metric-value">03</div>
                                    <div class="metric-label">DEPARTURES</div>
                                </div>
                                <div class="card metric-card">
                                    <div class="metric-value">02</div>
                                    <div class="metric-label">URGENT CLEANING</div>
                                </div>
                            </div>

                            <div class="card">
                                <h3 style="margin-bottom: 1.5rem;">Quick Tools</h3>
                                <div style="display: flex; gap: 1rem; flex-wrap: wrap;">
                                    <a href="availabilityChecker.jsp" class="btn">Check Availability</a>
                                    <a href="reservationList.jsp" class="btn">Process Bookings</a>
                                    <a href="manageRooms.jsp" class="btn" style="background: var(--text-dark);">Room
                                        Inventory</a>
                                </div>
                            </div>

                            <div class="card"
                                style="margin-top: 1.5rem; background: linear-gradient(rgba(255,255,255,0.9), rgba(255,255,255,0.9)), url('https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?auto=format&fit=crop&q=80&w=1000'); background-size: cover;">
                                <h3 style="color: var(--primary); margin-bottom: 0.5rem;">Staff Notice Board</h3>
                                <p style="color: #444; font-size: 0.9rem;">Please ensure all guest contact details are
                                    verified upon check-in for security protocols.</p>
                            </div>
                        </main>
                </div>
            </body>

            </html>