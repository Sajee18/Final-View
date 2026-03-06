package com.oceanview.controller;

import com.oceanview.dao.ActivityLogDAO;
import com.oceanview.dao.ReservationDAO;
import com.oceanview.dao.RoomDAO;
import com.oceanview.dao.UserDAO;
import com.oceanview.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String target = "index.jsp";

        if ("admin".equalsIgnoreCase(user.getRole())) {
            // Load metrics
            request.setAttribute("totalUsers", new UserDAO().getAllUsers().size());
            request.setAttribute("totalRooms", new RoomDAO().getAllRooms().size());
            request.setAttribute("totalReservations", new ReservationDAO().getAllReservations().size());
            target = "adminDashboard.jsp";
            new ActivityLogDAO().logActivity(user.getId(), "Admin accessed dashboard");
        } else if ("staff".equalsIgnoreCase(user.getRole())) {
            target = "staffDashboard.jsp";
            new ActivityLogDAO().logActivity(user.getId(), "Staff accessed dashboard");
        } else if ("customer".equalsIgnoreCase(user.getRole())) {
            target = "customerDashboard.jsp";
        }

        request.getRequestDispatcher(target).forward(request, response);
    }
}
