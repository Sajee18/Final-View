<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.oceanview.model.User" %>
        <% User user=(User) session.getAttribute("user"); if (user==null || !"admin".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect("login.jsp?error=Unauthorized"); return; } %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Financial Reports | Ocean View Admin</title>
                <link rel="stylesheet" type="text/css" href="css/style.css">
                <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
            </head>

            <body class="app-wrapper">
                <div class="dashboard-container">
                    <%@ include file="header_top.jsp" %>

                        <main class="main-content">
                            <div style="margin-bottom: 2rem;">
                                <h1 style="font-size: 1.5rem; color: var(--primary);">System Reports</h1>
                                <p style="color: #7f8c8d; font-size: 0.9rem;">Analytical overview of resort performance
                                    and revenue.</p>
                            </div>

                            <div class="dashboard-grid">
                                <div class="card metric-card"
                                    style="background: linear-gradient(135deg, var(--primary) 0%, #8e44ad 100%); color: white;">
                                    <div class="metric-value" style="color: white;">$<%=
                                            request.getAttribute("totalRevenue") !=null ?
                                            request.getAttribute("totalRevenue") : "0.00" %>
                                    </div>
                                    <div class="metric-label" style="color: rgba(255,255,255,0.8);">TOTAL REVENUE</div>
                                </div>
                                <div class="card metric-card">
                                    <div class="metric-value">
                                        <%= request.getAttribute("totalBookings") !=null ?
                                            request.getAttribute("totalBookings") : "0" %>
                                    </div>
                                    <div class="metric-label">TOTAL BOOKINGS</div>
                                </div>
                            </div>

                            <div class="card" style="margin-top: 2rem;">
                                <h3 style="margin-bottom: 1.5rem; color: var(--primary);">Performance Summary</h3>
                                <div
                                    style="border-left: 4px solid var(--accent); padding-left: 1.5rem; margin-top: 1rem;">
                                    <p style="font-size: 0.95rem; color: #444; line-height: 1.6;">
                                        Current booking volume shows stable growth. Recommended action: Monitor suite
                                        availability for the upcoming holiday season.
                                    </p>
                                </div>
                            </div>
                        </main>
                </div>
            </body>

            </html>