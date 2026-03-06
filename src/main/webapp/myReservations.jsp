<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page
        import="com.oceanview.model.User, com.oceanview.dao.ReservationDAO, com.oceanview.model.Reservation, java.util.List"
        %>
        <% User user=(User) session.getAttribute("user"); if (user==null ||
            !"customer".equalsIgnoreCase(user.getRole())) { response.sendRedirect("login.jsp?error=Unauthorized");
            return; } ReservationDAO dao=new ReservationDAO(); List<Reservation> list =
            dao.getReservationsByUserId(user.getId());
            %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>My Stays | Ocean View Resort</title>
                <link rel="stylesheet" type="text/css" href="css/style.css">
                <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
            </head>

            <body class="app-wrapper">
                <div class="dashboard-container">
                    <%@ include file="header_top.jsp" %>

                        <main class="main-content">
                            <div style="margin-bottom: 2rem;">
                                <h1 style="font-size: 1.5rem; color: var(--primary);">My Reservations</h1>
                                <p style="color: #7f8c8d; font-size: 0.9rem;">Manage your upcoming vacations and review
                                    your past stays.</p>
                            </div>

                            <div class="card" style="padding: 0; overflow: hidden;">
                                <div class="table-container" style="margin-top: 0; border: none;">
                                    <table>
                                        <thead>
                                            <tr>
                                                <th>Booking ID</th>
                                                <th>Schedule</th>
                                                <th>Total Cost</th>
                                                <th>Action</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <% if (list.isEmpty()) { %>
                                                <tr>
                                                    <td colspan="4"
                                                        style="text-align: center; padding: 4rem; color: #999;">
                                                        <div style="font-size: 2rem; margin-bottom: 1rem;">🏖️</div>
                                                        <p>No bookings yet. Ready for an adventure?</p>
                                                        <br>
                                                        <a href="bookRoom.jsp" class="btn">Browse Rooms</a>
                                                    </td>
                                                </tr>
                                                <% } else { %>
                                                    <% for(Reservation r : list) { %>
                                                        <tr>
                                                            <td style="font-weight: 700;">#RES<%= r.getReservationId()
                                                                    %>
                                                            </td>
                                                            <td>
                                                                <div style="font-size: 0.85rem;"><strong>In:</strong>
                                                                    <%= r.getCheckIn() %>
                                                                </div>
                                                                <div style="font-size: 0.85rem;"><strong>Out:</strong>
                                                                    <%= r.getCheckOut() %>
                                                                </div>
                                                            </td>
                                                            <td style="font-weight: 700; color: var(--primary);">$<%=
                                                                    r.getTotalCost() %>
                                                            </td>
                                                            <td>
                                                                <a href="reservation?action=invoice&id=<%= r.getReservationId() %>"
                                                                    class="btn"
                                                                    style="padding: 0.5rem 1rem; font-size: 0.8rem;">Invoice</a>
                                                            </td>
                                                        </tr>
                                                        <% } %>
                                                            <% } %>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </main>
                </div>
            </body>

            </html>