<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <title>Reservation Bill</title>
        <link rel="stylesheet" type="text/css" href="css/style.css">
    </head>

    <body>
        <div class="container welcome-container">
            <h2>Bill Details</h2>
            <div style="background:#e9f7ea; padding:20px; border-radius:5px; margin-bottom:20px;">
                <p><strong>Room Type:</strong>
                    <%= request.getParameter("room") %>
                </p>
                <p><strong>Nights Stayed:</strong>
                    <%= request.getParameter("nights") %>
                </p>
                <h3 style="color:#28a745;">Total Cost: $<%= request.getParameter("cost") %>
                </h3>
            </div>
            <p>Your reservation was successful.</p>
            <a href="dashboard.jsp" class="btn">Return to Dashboard</a>
        </div>
    </body>

    </html>