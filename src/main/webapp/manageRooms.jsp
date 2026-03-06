<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.oceanview.model.User, com.oceanview.model.Room, com.oceanview.dao.RoomDAO, java.util.List" %>
        <% User user=(User) session.getAttribute("user"); if (user==null || (!"admin".equalsIgnoreCase(user.getRole())
            && !"staff".equalsIgnoreCase(user.getRole()))) { response.sendRedirect("login.jsp?error=Unauthorized");
            return; } RoomDAO dao=new RoomDAO(); List<Room> rooms = dao.getAllRooms();
            %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Manage Rooms | Ocean View Resort</title>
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
                                    <h1 style="font-size: 1.5rem; color: var(--primary);">Room Inventory</h1>
                                    <p style="color: #7f8c8d; font-size: 0.9rem;">Maintain and update the resort's
                                        accommodation catalog.</p>
                                </div>
                                <% if ("admin".equalsIgnoreCase(user.getRole())) { %>
                                    <button class="btn"
                                        onclick="document.getElementById('addRoomForm').scrollIntoView({behavior: 'smooth'})">
                                        Add New Room
                                    </button>
                                    <% } %>
                            </div>

                            <% String msg=request.getParameter("msg"); if(msg !=null) { %>
                                <div
                                    style="background: #f0fff4; color: #27ae60; padding: 1rem; border-radius: 12px; margin-bottom: 1.5rem; font-size: 0.85rem; font-weight: 600;">
                                    <%= msg %>
                                </div>
                                <% } %>

                                    <div class="card" style="padding: 0; overflow: hidden;">
                                        <div class="table-container" style="margin-top: 0; border: none;">
                                            <table>
                                                <thead>
                                                    <tr>
                                                        <th>ID</th>
                                                        <th>Category</th>
                                                        <th>Price/Night</th>
                                                        <th>Actions</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <% for(Room r : rooms) { %>
                                                        <tr>
                                                            <td style="font-weight: 700;">#<%= r.getId() %>
                                                            </td>
                                                            <td>
                                                                <%= r.getRoomType() %>
                                                            </td>
                                                            <td>$<%= r.getRatePerNight() %>
                                                            </td>
                                                            <td>
                                                                <% if ("admin".equalsIgnoreCase(user.getRole())) { %>
                                                                    <a href="room?action=delete&id=<%= r.getId() %>"
                                                                        style="color: #e74c3c; text-decoration: none;"
                                                                        onclick="return confirm('Delete this room?')">
                                                                        <i class="fas fa-trash"></i> Delete
                                                                    </a>
                                                                    <% } else { %>
                                                                        <span style="color: #ccc;">Staff Only</span>
                                                                        <% } %>
                                                            </td>
                                                        </tr>
                                                        <% } %>
                                                </tbody>
                                            </table>
                                        </div>
                                    </div>

                                    <% if ("admin".equalsIgnoreCase(user.getRole())) { %>
                                        <div id="addRoomForm" style="margin-top: 3rem;">
                                            <div class="card form-card">
                                                <h2 style="font-size: 1.2rem; margin-bottom: 1.5rem;">Add New Property
                                                </h2>
                                                <form action="room" method="post" style="box-shadow: none; padding: 0;">
                                                    <input type="hidden" name="action" value="add" />
                                                    <div class="form-group">
                                                        <label>Room Category</label>
                                                        <input type="text" name="roomType"
                                                            placeholder="e.g. Deluxe Ocean Suite" required>
                                                    </div>
                                                    <div class="form-group">
                                                        <label>Price per Night</label>
                                                        <input type="number" step="0.01" name="ratePerNight"
                                                            placeholder="450.00" required>
                                                    </div>
                                                    <button type="submit" class="btn" style="width: 100%;">Create
                                                        Room</button>
                                                </form>
                                            </div>
                                        </div>
                                        <% } %>
                        </main>
                </div>
            </body>

            </html>