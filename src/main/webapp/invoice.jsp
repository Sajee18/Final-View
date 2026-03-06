<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.oceanview.model.User, com.oceanview.model.Reservation" %>
        <% User user=(User) session.getAttribute("user"); if (user==null) {
            response.sendRedirect("login.jsp?error=Unauthorized"); return; } %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Booking Invoice | Ocean View Resort</title>
                <link rel="stylesheet" type="text/css" href="css/style.css">
                <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
                <style>
                    @media print {

                        .top-nav,
                        .btn,
                        .no-print {
                            display: none !important;
                        }

                        .dashboard-container {
                            background: white !important;
                            padding: 0 !important;
                        }

                        .main-content {
                            margin: 0 !important;
                            padding: 0 !important;
                            width: 100% !important;
                        }

                        .card {
                            box-shadow: none !important;
                            border: 1px solid #eee !important;
                        }
                    }
                </style>
            </head>

            <body class="app-wrapper">
                <div class="dashboard-container">
                    <%@ include file="header_top.jsp" %>

                        <main class="main-content">
                            <div style="margin-bottom: 2rem; display: flex; justify-content: space-between; align-items: center;"
                                class="no-print">
                                <h1 style="font-size: 1.5rem; color: var(--primary);">Reservation Invoice</h1>
                                <button onclick="window.print()" class="btn"><i class="fas fa-print"></i> Print</button>
                            </div>

                            <div class="card"
                                style="max-width: 800px; margin: 0 auto; padding: 3rem; background: white;">
                                <% if(request.getAttribute("res") !=null) { Reservation
                                    r=(Reservation)request.getAttribute("res"); %>
                                    <div
                                        style="display: flex; justify-content: space-between; margin-bottom: 3rem; border-bottom: 2px solid var(--bg-app); padding-bottom: 2rem;">
                                        <div>
                                            <h2 style="color: var(--primary); margin: 0;">OCEAN VIEW</h2>
                                            <p style="color: #666; font-size: 0.8rem; letter-spacing: 1px;">Luxury
                                                Resort Management System</p>
                                        </div>
                                        <div style="text-align: right;">
                                            <h3 style="color: #aaa; font-weight: 400; font-size: 0.9rem;">INVOICE</h3>
                                            <div style="font-size: 1.5rem; font-weight: 700; color: var(--primary);">
                                                #RES<%= r.getReservationId() %>
                                            </div>
                                            <p style="font-size: 0.8rem; color: #999;">
                                                <%= new java.util.Date() %>
                                            </p>
                                        </div>
                                    </div>

                                    <div
                                        style="display: grid; grid-template-columns: 1fr 1fr; gap: 2rem; margin-bottom: 3rem;">
                                        <div>
                                            <h5
                                                style="text-transform: uppercase; color: #aaa; margin-bottom: 0.5rem; font-size: 0.7rem;">
                                                Guest Information</h5>
                                            <p><strong>
                                                    <%= r.getGuestName() %>
                                                </strong></p>
                                            <p style="font-size: 0.85rem; color: #666;">
                                                <%= r.getContactNumber() %>
                                            </p>
                                            <p style="font-size: 0.85rem; color: #666;">
                                                <%= r.getAddress() %>
                                            </p>
                                        </div>
                                        <div>
                                            <h5
                                                style="text-transform: uppercase; color: #aaa; margin-bottom: 0.5rem; font-size: 0.7rem;">
                                                Stay Information</h5>
                                            <p><strong>Room ID:</strong>
                                                <%= r.getRoomId() %>
                                            </p>
                                            <p style="font-size: 0.85rem; color: #666;">Check In: <%= r.getCheckIn() %>
                                            </p>
                                            <p style="font-size: 0.85rem; color: #666;">Check Out: <%= r.getCheckOut()
                                                    %>
                                            </p>
                                        </div>
                                    </div>

                                    <div class="table-container"
                                        style="box-shadow: none; border: 1px solid var(--bg-app); margin-bottom: 3rem;">
                                        <table style="width: 100%;">
                                            <thead>
                                                <tr style="background: var(--bg-app);">
                                                    <th style="color: var(--primary);">Description</th>
                                                    <th style="color: var(--primary); text-align: right;">Amount</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <tr>
                                                    <td>Resort Accommodation & Services</td>
                                                    <td style="text-align: right; font-weight: 600;">$<%=
                                                            r.getTotalCost() %>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td>Service Tax & Amenities</td>
                                                    <td style="text-align: right; color: #27ae60;">Included</td>
                                                </tr>
                                            </tbody>
                                        </table>
                                    </div>

                                    <div style="text-align: right;">
                                        <p style="color: #777; font-size: 0.8rem;">TOTAL BALANCE</p>
                                        <h2 style="color: var(--primary); font-size: 2.5rem; margin-top: 0.2rem;">$<%=
                                                r.getTotalCost() %>
                                        </h2>
                                    </div>

                                    <div
                                        style="margin-top: 3rem; text-align: center; border-top: 1px solid var(--bg-app); padding-top: 2rem; color: #aaa; font-size: 0.75rem;">
                                        Thank you for staying with Ocean View Resort. We hope to see you again soon!
                                    </div>
                                    <% } else { %>
                                        <div style="text-align: center; padding: 3rem;">
                                            <p style="color: #999;">No reservation data found in request context.</p>
                                        </div>
                                        <% } %>
                            </div>
                        </main>
                </div>
            </body>

            </html>