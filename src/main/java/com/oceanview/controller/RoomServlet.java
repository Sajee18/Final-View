package com.oceanview.controller;

import com.oceanview.dao.ActivityLogDAO;
import com.oceanview.dao.RoomDAO;
import com.oceanview.model.Room;
import com.oceanview.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

@WebServlet("/room") // Unified with form action
public class RoomServlet extends HttpServlet {
    private RoomDAO roomDAO = new RoomDAO();
    private ActivityLogDAO logDAO = new ActivityLogDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("checkAvailability".equals(action)) {
            try {
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                Date checkIn = sdf.parse(request.getParameter("checkIn"));
                Date checkOut = sdf.parse(request.getParameter("checkOut"));
                List<Room> available = roomDAO.getAvailableRooms(checkIn, checkOut);
                request.setAttribute("availableRooms", available);
                request.getRequestDispatcher("availabilityChecker.jsp").forward(request, response);
            } catch (Exception e) {
                response.sendRedirect("availabilityChecker.jsp?error=Invalid Dates");
            }
            return;
        } else if ("delete".equals(action)) {
            doPost(request, response);
            return;
        }
        response.sendRedirect("manageRooms.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null || (!"ADMIN".equalsIgnoreCase(user.getRole()) && !"STAFF".equalsIgnoreCase(user.getRole()))) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");
        if ("add".equals(action) && "ADMIN".equalsIgnoreCase(user.getRole())) {
            String type = request.getParameter("roomType");
            String rateStr = request.getParameter("ratePerNight");
            if (type != null && rateStr != null) {
                roomDAO.addRoom(type, Double.parseDouble(rateStr));
                logDAO.logActivity(user.getId(), "Added new room: " + type);
                response.sendRedirect("manageRooms.jsp?msg=Room added successfully.");
            } else {
                response.sendRedirect("manageRooms.jsp?error=Missing information.");
            }
        } else if ("delete".equals(action) && "ADMIN".equalsIgnoreCase(user.getRole())) {
            int id = Integer.parseInt(request.getParameter("id"));
            roomDAO.deleteRoom(id);
            logDAO.logActivity(user.getId(), "Deleted room ID: " + id);
            response.sendRedirect("manageRooms.jsp?msg=Room removed successfully.");
        } else {
            response.sendRedirect("manageRooms.jsp");
        }
    }
}
