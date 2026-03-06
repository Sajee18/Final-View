<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.oceanview.model.User, com.oceanview.dao.RoomDAO, com.oceanview.model.Room, java.util.List" %>
        <% User user=(User) session.getAttribute("user"); if (user==null || (!"admin".equalsIgnoreCase(user.getRole())
            && !"staff".equalsIgnoreCase(user.getRole()))) { response.sendRedirect("login.jsp?error=Unauthorized");
            return; } String cin=request.getParameter("checkIn"); String cout=request.getParameter("checkOut"); %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Room Availability | Ocean View Resort</title>
                <link rel="stylesheet" type="text/css" href="css/style.css">
                <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
            </head>

            <body class="app-wrapper">
                <div class="dashboard-container">
                    <%@ include file="header_top.jsp" %>

                        <main class="main-content">
                            <div style="margin-bottom: 2rem;">
                                <h1 style="font-size: 1.5rem; color: var(--primary);">Availability Checker</h1>
                                <p style="color: #7f8c8d; font-size: 0.9rem;">Check real-time inventory for specific
                                    dates.</p>
                            </div>

                            <div class="card"
                                style="margin-bottom: 2rem; background: linear-gradient(135deg, var(--primary) 0%, #8e44ad 100%); color: white;">
                                <form action="room" method="get"
                                    style="box-shadow: none; padding: 0; background: transparent; display: flex; gap: 1.5rem; align-items: flex-end; flex-wrap: wrap;">
                                    <input type="hidden" name="action" value="checkAvailability">
                                    <div class="form-group" style="margin-bottom: 0; flex: 1; min-width: 200px;">
                                        <label style="color: white;">Check In</label>
                                        <input type="date" name="checkIn" value="<%= cin != null ? cin : "" %>" required
                                            style="background: rgba(255,255,255,0.9);">
                                    </div>
                                    <div class="form-group" style="margin-bottom: 0; flex: 1; min-width: 200px;">
                                        <label style="color: white;">Check Out</label>
                                        <input type="date" name="checkOut" value="<%= cout != null ? cout : "" %>"
                                            required style="background: rgba(255,255,255,0.9);">
                                    </div>
                                    <button type="submit" class="btn"
                                        style="background: var(--accent); color: var(--text-dark); border-radius: 12px; font-weight: 700; height: 48px;">Search</button>
                                </form>
                            </div>

                            <% if(request.getAttribute("availableRooms") !=null) { %>
                                <div class="card" style="padding: 0; overflow: hidden;">
                                    <div class="table-container" style="margin-top: 0; border: none;">
                                        <table>
                                            <thead>
                                                <tr>
                                                    <th>ID</th>
                                                    <th>Room Type</th>
                                                    <th>Rate/Night</th>
                                                    <th>Action</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <% List<Room> available = (List<Room>)
                                                        request.getAttribute("availableRooms");
                                                        if(available.isEmpty()) {
                                                        %>
                                                        <tr>
                                                            <td colspan="4"
                                                                style="text-align: center; padding: 3rem; color: #999;">
                                                                No rooms available for these dates.</td>
                                                        </tr>
                                                        <% } else { for(Room r : available) { String
                                                            bookUrl="addReservation.jsp?roomId=" + r.getId()
                                                            + "&checkIn=" + cin + "&checkOut=" + cout; %>
                                                            <tr>
                                                                <td style="font-weight: 700;">#<%= r.getId() %>
                                                                </td>
                                                                <td>
                                                                    <%= r.getRoomType() %>
                                                                </td>
                                                                <td style="font-weight: 700;">$<%= r.getRatePerNight()
                                                                        %>
                                                                </td>
                                                                <td>
                                                                    <a href="<%= bookUrl %>" class="btn"
                                                                        style="padding: 0.5rem 1rem; font-size: 0.8rem;">Select
                                                                        & Book</a>
                                                                </td>
                                                            </tr>
                                                            <% } } %>
                                            </tbody>
                                        </table>
                                    </div>
                                </div>
                                <% } %>

                                    <% String err=request.getParameter("error"); if(err !=null) { %>
                                        <div
                                            style="background: #fff5f5; color: #c53030; padding: 1rem; border-radius: 12px; margin-top: 2rem; font-size: 0.85rem; font-weight: 600;">
                                            <%= err %>
                                        </div>
                                        <% } %>
                        </main>
                </div>
            </body>

            </html>