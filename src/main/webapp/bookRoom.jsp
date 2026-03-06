<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.oceanview.model.User, com.oceanview.dao.RoomDAO, com.oceanview.model.Room" %>
        <% User user=(User) session.getAttribute("user"); if (user==null ||
            !"customer".equalsIgnoreCase(user.getRole())) { response.sendRedirect("login.jsp?error=Unauthorized");
            return; } %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Book a Room | Ocean View Resort</title>
                <link rel="stylesheet" type="text/css" href="css/style.css">
                <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
            </head>

            <body class="app-wrapper">
                <div class="dashboard-container">
                    <%@ include file="header_top.jsp" %>

                        <main class="main-content">
                            <div style="margin-bottom: 2rem;">
                                <h1 style="font-size: 1.5rem; color: var(--primary);">Reserve Your Paradise</h1>
                                <p style="color: #7f8c8d; font-size: 0.9rem;">Complete the form below to book your
                                    luxury stay.</p>
                            </div>

                            <% if(request.getParameter("error") !=null) { %>
                                <div
                                    style="background: #fff5f5; color: #c53030; padding: 1rem; border-radius: 12px; margin-bottom: 2rem; font-size: 0.85rem; font-weight: 600;">
                                    <%= request.getParameter("error") %>
                                </div>
                                <% } %>

                                    <div class="card" style="max-width: 800px; margin: 0 auto;">
                                        <form action="reservation" method="post"
                                            style="box-shadow: none; padding: 0; background: transparent;">
                                            <input type="hidden" name="action" value="add">

                                            <div
                                                style="display: grid; grid-template-columns: 1fr 1fr; gap: 1.5rem; margin-bottom: 1.5rem;">
                                                <div class="form-group">
                                                    <label>Email Address</label>
                                                    <input type="email" name="email"
                                                        value="<%= user.getEmail() != null ? user.getEmail() : "" %>"
                                                        required>
                                                </div>
                                                <div class="form-group">
                                                    <label>Room Category</label>
                                                    <select name="roomId" required
                                                        style="width: 100%; padding: 0.8rem; border-radius: 12px; border: 2px solid var(--bg-app);">
                                                        <% RoomDAO rdao=new RoomDAO(); for(Room r : rdao.getAllRooms())
                                                            { %>
                                                            <option value="<%= r.getId() %>">
                                                                <%= r.getRoomType() %> ($<%= r.getRatePerNight() %> /
                                                                        night)
                                                            </option>
                                                            <% } %>
                                                    </select>
                                                </div>
                                            </div>

                                            <div class="form-group">
                                                <label>Home Address</label>
                                                <textarea name="address"
                                                    style="width: 100%; height: 80px; padding: 1rem; border-radius: 12px; border: 2px solid var(--bg-app); font-family: inherit;"
                                                    placeholder="Street, City, Zip" required></textarea>
                                            </div>

                                            <div
                                                style="display: grid; grid-template-columns: 1fr 1fr; gap: 1.5rem; margin-bottom: 2rem;">
                                                <div class="form-group">
                                                    <label>Check In Date</label>
                                                    <input type="date" name="checkIn" required>
                                                </div>
                                                <div class="form-group">
                                                    <label>Check Out Date</label>
                                                    <input type="date" name="checkOut" required>
                                                </div>
                                            </div>

                                            <div style="text-align: center;">
                                                <button type="submit" class="btn"
                                                    style="min-width: 300px; padding: 1.2rem; border-radius: 15px;">Confirm
                                                    Reservation</button>
                                                <p style="margin-top: 1rem; font-size: 0.8rem; color: #999;">Final total
                                                    will be calculated upon arrival.</p>
                                            </div>
                                        </form>
                                    </div>
                        </main>
                </div>
            </body>

            </html>