<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.oceanview.model.User" %>
        <% User user=(User) session.getAttribute("user"); if (user==null || !"admin".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect("login.jsp?error=Unauthorized"); return; } %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Admin Dashboard | Ocean View Resort</title>
                <link rel="stylesheet" type="text/css" href="css/style.css">
                <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
            </head>

            <body class="app-wrapper">
                <div class="dashboard-container">
                    <%@ include file="header_top.jsp" %>

                        <main class="main-content">
                            <div style="margin-bottom: 2rem;">
                                <h1 style="font-size: 1.5rem; color: var(--primary);">System Overview</h1>
                                <p style="color: #7f8c8d; font-size: 0.9rem;">Welcome back, Administrator. Here is the
                                    resort's performance at a glance.</p>
                            </div>

                            <div class="dashboard-grid">
                                <div class="card metric-card">
                                    <div class="metric-value">
                                        <%= request.getAttribute("totalRooms") !=null ?
                                            request.getAttribute("totalRooms") : "0" %>
                                    </div>
                                    <div class="metric-label">TOTAL ROOMS</div>
                                </div>
                                <div class="card metric-card">
                                    <div class="metric-value">
                                        <%= request.getAttribute("totalReservations") !=null ?
                                            request.getAttribute("totalReservations") : "0" %>
                                    </div>
                                    <div class="metric-label">ACTIVE RESERVATIONS</div>
                                </div>
                                <div class="card metric-card">
                                    <div class="metric-value">
                                        <%= request.getAttribute("totalUsers") !=null ?
                                            request.getAttribute("totalUsers") : "0" %>
                                    </div>
                                    <div class="metric-label">REGISTERED USERS</div>
                                </div>
                                <div class="card metric-card">
                                    <div class="metric-value" style="color: var(--accent);">95%</div>
                                    <div class="metric-label">SYSTEM UPTIME</div>
                                </div>
                            </div>

                            <div class="dashboard-grid" style="grid-template-columns: 2fr 1fr;">
                                <div class="card">
                                    <h3 style="margin-bottom: 1.5rem;">Quick Management</h3>
                                    <div style="display: flex; gap: 1rem; flex-wrap: wrap;">
                                        <a href="manageRooms.jsp" class="btn">Manage Rooms</a>
                                        <a href="manageUsers.jsp" class="btn">Manage Users</a>
                                        <a href="reservationList.jsp" class="btn">View All Bookings</a>
                                        <a href="activityLog.jsp" class="btn"
                                            style="background: var(--text-dark);">System Audit</a>
                                    </div>
                                </div>
                                <div class="card">
                                    <h3 style="margin-bottom: 1.5rem;">System Status</h3>
                                    <p style="font-size: 0.9rem; margin-bottom: 1rem;">
                                        <span class="badge badge-fixed">Online</span> Database Connection
                                    </p>
                                    <p style="font-size: 0.9rem; margin-bottom: 1rem;">
                                        <span class="badge badge-fixed">Stable</span> Auth Server
                                    </p>
                                    <p style="font-size: 0.9rem;">
                                        <span class="badge badge-pending">Warning</span> Low Room Availability
                                        (Beachfront)
                                    </p>
                                </div>
                            </div>
                        </main>
                </div>
            </body>

            </html>