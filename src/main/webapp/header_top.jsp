<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.oceanview.model.User" %>
        <% String role=(user !=null) ? user.getRole().toUpperCase() : "GUEST"; %>
            <header class="top-nav">
                <div class="nav-brand">OCEAN VIEW RESORT</div>

                <div class="nav-links">
                    <a href="dashboard" class="<%= (request.getRequestURI().contains("dashboard")) ? "active" : "" %>">
                        Dashboard
                    </a>

                    <% if ("ADMIN".equals(role)) { %>
                        <a href="manageRooms.jsp" class="<%= request.getRequestURI().contains("manageRooms") ? "active" : "" %>">Rooms</a>
                        <a href="reservationList.jsp" class="<%= request.getRequestURI().contains("reservationList") ? "active" : "" %>">Reservations</a>
                        <a href="manageUsers.jsp" class="<%= request.getRequestURI().contains("manageUsers") ? "active" : "" %>">Users</a>
                        <a href="activityLog.jsp" class="<%= request.getRequestURI().contains("activityLog") ? "active" : "" %>">Audit</a>
                        <% } else if ("STAFF".equals(role)) { %>
                            <a href="manageRooms.jsp" class="<%= request.getRequestURI().contains("manageRooms") ? "active" : "" %>">Rooms</a>
                            <a href="reservationList.jsp" class="<%= request.getRequestURI().contains("reservationList") ? "active" : "" %>">Bookings</a>
                            <a href="availabilityChecker.jsp" class="<%= request.getRequestURI().contains("availability") ? "active" : "" %>">Check</a>
                            <% } else if ("CUSTOMER".equals(role)) { %>
                                <a href="bookRoom.jsp" class="<%= request.getRequestURI().contains("bookRoom") ? "active" : "" %>">Book Now</a>
                                <a href="myReservations.jsp" class="<%= request.getRequestURI().contains("myReservations") ? "active" : "" %>">My Stays</a>
                                <% } %>
                </div>

                <div class="user-profile">
                    <span style="font-weight: 600; font-size: 0.85rem;">
                        <%= (user !=null) ? user.getUsername() : "Guest" %>
                    </span>
                    <a href="auth?action=logout"
                        style="color: var(--accent); font-size: 0.8rem; text-decoration: none; font-weight: 700;">LOGOUT</a>
                </div>
            </header>