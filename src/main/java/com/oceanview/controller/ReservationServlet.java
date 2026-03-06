package com.oceanview.controller;

import com.oceanview.dao.ReservationDAO;
import com.oceanview.dao.RoomDAO;
import com.oceanview.model.Reservation;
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
import java.util.concurrent.TimeUnit;

@WebServlet("/reservation")
public class ReservationServlet extends HttpServlet {
    private ReservationDAO resDAO = new ReservationDAO();
    private RoomDAO roomDAO = new RoomDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");
        if ("add".equals(action)) {
            try {
                int roomId = Integer.parseInt(request.getParameter("roomId"));
                Room room = roomDAO.getRoomById(roomId);

                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                Date checkIn = sdf.parse(request.getParameter("checkIn"));
                Date checkOut = sdf.parse(request.getParameter("checkOut"));

                long diffInMillies = Math.abs(checkOut.getTime() - checkIn.getTime());
                long diff = TimeUnit.DAYS.convert(diffInMillies, TimeUnit.MILLISECONDS);
                if (diff <= 0)
                    diff = 1; // Minimum 1 night stay

                double totalCost = diff * room.getRatePerNight();

                Reservation res = new Reservation();
                res.setUserId(user.getId());
                res.setGuestName(
                        "CUSTOMER".equalsIgnoreCase(user.getRole()) ? user.getName()
                                : request.getParameter("guestName"));
                res.setAddress(request.getParameter("address"));
                res.setContactNumber("CUSTOMER".equalsIgnoreCase(user.getRole()) ? user.getEmail()
                        : request.getParameter("contactNumber"));
                res.setRoomId(roomId);
                res.setCheckIn(checkIn);
                res.setCheckOut(checkOut);
                res.setTotalCost(totalCost);

                resDAO.addReservation(res);
                response.sendRedirect("myReservations.jsp?msg=Booking successful!");
            } catch (Exception e) {
                e.printStackTrace();
                response.sendRedirect("bookRoom.jsp?error=Invalid booking details.");
            }
        } else if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            resDAO.deleteReservation(id);
            response.sendRedirect("reservationList.jsp?msg=Reservation cancelled");
        } else if ("invoice".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Reservation res = resDAO.getReservationById(id);
            request.setAttribute("res", res);
            request.getRequestDispatcher("invoice.jsp").forward(request, response);
        }
    }
}
