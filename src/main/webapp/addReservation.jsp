<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.oceanview.model.User, com.oceanview.dao.RoomDAO, com.oceanview.model.Room" %>
        <% User user=(User) session.getAttribute("user"); if (user==null || (!"admin".equalsIgnoreCase(user.getRole())
            && !"staff".equalsIgnoreCase(user.getRole()))) { response.sendRedirect("login.jsp?error=Unauthorized");
            return; } String rid=request.getParameter("roomId"); String cin=request.getParameter("checkIn"); String
            cout=request.getParameter("checkOut"); if (cin==null) cin="" ; if (cout==null) cout="" ; %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Add Reservation | Ocean View Resort</title>
                <link rel="stylesheet" type="text/css" href="css/style.css">
                <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
            </head>

            <body class="app-wrapper">
                <div class="dashboard-container">
                    <%@ include file="header_top.jsp" %>

                        <main class="main-content">
                            <div style="margin-bottom: 2rem;">
                                <h1 style="font-size: 1.5rem; color: var(--primary);">Quick Reservation</h1>
                                <p style="color: #7f8c8d; font-size: 0.9rem;">Manual booking entry for walk-in guests.
                                </p>
                            </div>

                            <% String err=request.getParameter("error"); if(err !=null) { %>
                                <div
                                    style="background: #fff5f5; color: #c53030; padding: 1rem; border-radius: 12px; margin-bottom: 2rem; font-size: 0.85rem; font-weight: 600;">
                                    <%= err %>
                                </div>
                                <% } %>

                                    <div class="card" style="max-width: 800px; margin: 0 auto;">
                                        <form action="reservation" method="post"
                                            style="box-shadow: none; padding: 0; background: transparent;">
                                            <input type="hidden" name="action" value="add">

                                            <h4 style="margin-bottom: 1.5rem; color: var(--primary); font-size: 1rem;">
                                                Guest Details</h4>
                                            <div class="form-group">
                                                <label>Full Name</label>
                                                <input type="text" name="guestName" placeholder="Search or Enter Name"
                                                    required>
                                            </div>

                                            <div
                                                style="display: grid; grid-template-columns: 1fr 1fr; gap: 1.5rem; margin-bottom: 1.5rem;">
                                                <div class="form-group">
                                                    <label>Contact Number</label>
                                                    <input type="text" name="contactNumber" required>
                                                </div>
                                                <div class="form-group">
                                                    <label>Room Assignment</label>
                                                    <select name="roomId" required
                                                        style="width: 100%; padding: 0.8rem; border-radius: 12px; border: 2px solid var(--bg-app);">
                                                        <% RoomDAO rdao=new RoomDAO(); for(Room r : rdao.getAllRooms())
                                                            { String selected=(rid !=null &&
                                                            rid.equals(String.valueOf(r.getId()))) ? "selected" : "" ;
                                                            %>
                                                            <option value="<%= r.getId() %>" <%=selected %>><%=
                                                                    r.getRoomType() %> ($<%= r.getRatePerNight() %>)
                                                            </option>
                                                            <% } %>
                                                    </select>
                                                </div>
                                            </div>

                                            <div class="form-group">
                                                <label>Billing Address</label>
                                                <input type="text" name="address" required>
                                            </div>

                                            <h4
                                                style="margin: 2rem 0 1.5rem 0; color: var(--primary); font-size: 1rem;">
                                                Stay Schedule</h4>
                                            <div
                                                style="display: grid; grid-template-columns: 1fr 1fr; gap: 1.5rem; margin-bottom: 2rem;">
                                                <div class="form-group">
                                                    <label>Check In</label>
                                                    <input type="date" name="checkIn" value="<%= cin %>" required>
                                                </div>
                                                <div class="form-group">
                                                    <label>Check Out</label>
                                                    <input type="date" name="checkOut" value="<%= cout %>" required>
                                                </div>
                                            </div>

                                            <div style="text-align: center;">
                                                <button type="submit" class="btn"
                                                    style="min-width: 300px; padding: 1.2rem; border-radius: 15px;">Create
                                                    Booking</button>
                                            </div>
                                        </form>
                                    </div>
                        </main>
                </div>
            </body>

            </html>