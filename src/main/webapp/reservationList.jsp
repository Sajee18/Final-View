<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page
        import="com.oceanview.model.User, com.oceanview.model.Reservation, com.oceanview.dao.ReservationDAO, java.util.List"
        %>
        <% User user=(User) session.getAttribute("user"); if (user==null || (!"admin".equalsIgnoreCase(user.getRole())
            && !"staff".equalsIgnoreCase(user.getRole()))) { response.sendRedirect("login.jsp?error=Unauthorized");
            return; } ReservationDAO dao=new ReservationDAO(); List<Reservation> reservations =
            dao.getAllReservations();
            %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Reservations | Ocean View Resort</title>
                <link rel="stylesheet" type="text/css" href="css/style.css">
                <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
            </head>

            <body class="app-wrapper">
                <div class="dashboard-container">
                    <%@ include file="header_top.jsp" %>

                        <main class="main-content">
                            <div
                                style="margin-bottom: 2rem; display: flex; justify-content: space-between; align-items: center;">
                                <div>
                                    <h1 style="font-size: 1.5rem; color: var(--primary);">Master Reservations</h1>
                                    <p style="color: #7f8c8d; font-size: 0.9rem;">Review and manage all guest bookings.
                                    </p>
                                </div>
                            </div>

                            <div class="card" style="padding: 0; overflow: hidden;">
                                <div class="table-container" style="margin-top: 0; border: none;">
                                    <table>
                                        <thead>
                                            <tr>
                                                <th>Ref ID</th>
                                                <th>Guest ID</th>
                                                <th>Room</th>
                                                <th>Check-In</th>
                                                <th>Check-Out</th>
                                                <th>Status</th>
                                                <th>Actions</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <% for(Reservation r : reservations) { %>
                                                <tr>
                                                    <td style="font-weight: 700;">#RES<%= r.getReservationId() %>
                                                    </td>
                                                    <td>
                                                        <%= r.getUserId() %>
                                                    </td>
                                                    <td>Room <%= r.getRoomId() %>
                                                    </td>
                                                    <td>
                                                        <%= r.getCheckIn() %>
                                                    </td>
                                                    <td>
                                                        <%= r.getCheckOut() %>
                                                    </td>
                                                    <td><span class="badge badge-pending">Confirmed</span></td>
                                                    <td>
                                                        <a href="reservation?action=invoice&id=<%= r.getReservationId() %>"
                                                            style="color: var(--primary); text-decoration: none; margin-right: 1rem;"
                                                            title="View Invoice">
                                                            <i class="fas fa-file-invoice"></i>
                                                        </a>
                                                        <a href="reservation?action=delete&id=<%= r.getReservationId() %>"
                                                            style="color: #e74c3c; text-decoration: none;"
                                                            onclick="return confirm('Cancel this reservation?')"
                                                            title="Cancel Booking">
                                                            <i class="fas fa-times-circle"></i>
                                                        </a>
                                                    </td>
                                                </tr>
                                                <% } %>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </main>
                </div>
            </body>

            </html>