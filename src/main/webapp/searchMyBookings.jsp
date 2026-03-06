<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page
        import="com.oceanview.model.User, com.oceanview.dao.ReservationDAO, com.oceanview.model.Reservation, java.util.List"
        %>
        <% User user=(User) session.getAttribute("user"); if (user==null ||
            !"customer".equalsIgnoreCase(user.getRole())) { response.sendRedirect("login.jsp?error=Unauthorized");
            return; } %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Search Records | Ocean View Resort</title>
                <link rel="stylesheet" type="text/css" href="css/style.css">
            </head>

            <body class="main-wrapper">
                <jsp:include page="sidebar_customer.jsp" />

                <div class="main-content">
                    <header style="margin-bottom: 2.5rem;">
                        <h2>Search My Records</h2>
                        <p style="color: #666;">Quickly locate specific booking details using IDs or guest names.</p>
                    </header>

                    <div class="card" style="max-width: 100%; margin-bottom: 2rem; border-radius: 20px;">
                        <form action="reservation" method="post"
                            style="box-shadow: none; padding: 0; background: transparent; max-width: 100%; display: flex; gap: 1rem;">
                            <input type="hidden" name="action" value="search">
                            <div style="flex: 1; position: relative;">
                                <span
                                    style="position: absolute; left: 1rem; top: 50%; transform: translateY(-50%); color: #aaa;">🔍</span>
                                <input type="text" name="query" placeholder="Enter Booking ID or Lead Name..."
                                    style="padding-left: 3rem;" required>
                            </div>
                            <button type="submit" class="btn" style="padding: 0 2rem;">Search Database</button>
                        </form>
                    </div>

                    <% if(request.getAttribute("results") !=null) { %>
                        <div class="table-container">
                            <table>
                                <thead>
                                    <tr>
                                        <th>Booking ID</th>
                                        <th>Lead Guest</th>
                                        <th>Stay Interval</th>
                                        <th>Total Amount</th>
                                        <th style="text-align: right; padding-right: 2rem;">Action</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <% List<Reservation> results = (List<Reservation>) request.getAttribute("results");
                                            boolean found = false;
                                            for(Reservation r : results) {
                                            if (r.getUserId() != null && user != null &&
                                            r.getUserId().equals(user.getId())) {
                                            found = true;
                                            %>
                                            <tr>
                                                <td style="font-weight: 600; color: var(--secondary);">#<%=
                                                        r.getReservationId() %>
                                                </td>
                                                <td style="font-weight: 500;">
                                                    <%= r.getGuestName() %>
                                                </td>
                                                <td>
                                                    <div style="font-size: 0.85rem;">
                                                        <%= r.getCheckIn() %> → <%= r.getCheckOut() %>
                                                    </div>
                                                </td>
                                                <td style="font-weight: 700; color: var(--primary);">$<%=
                                                        r.getTotalCost() %>
                                                </td>
                                                <td style="text-align: right; padding-right: 2rem;">
                                                    <form action="reservation" method="post"
                                                        style="box-shadow:none; padding:0; margin:0; background: transparent;">
                                                        <input type="hidden" name="action" value="invoice">
                                                        <input type="hidden" name="id"
                                                            value="<%= r.getReservationId() %>">
                                                        <button type="submit" class="btn btn-secondary"
                                                            style="padding: 0.4rem 1rem; font-size: 0.8rem;">Invoice</button>
                                                    </form>
                                                </td>
                                            </tr>
                                            <% } } if(!found) { %>
                                                <tr>
                                                    <td colspan="5"
                                                        style="text-align: center; padding: 3rem; color: #999;">No
                                                        matching records found for your search.</td>
                                                </tr>
                                                <% } %>
                                </tbody>
                            </table>
                        </div>
                        <% } %>
                </div>
            </body>

            </html>