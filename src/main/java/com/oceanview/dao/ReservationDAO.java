package com.oceanview.dao;

import com.oceanview.model.Reservation;
import com.oceanview.util.DatabaseUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ReservationDAO {

    public boolean addReservation(Reservation res) {
        String sql = "INSERT INTO reservations (user_id, guest_name, address, contact_number, room_id, check_in, check_out, total_cost) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = com.oceanview.util.DatabaseUtil.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            if (res.getUserId() != null)
                ps.setInt(1, res.getUserId());
            else
                ps.setNull(1, Types.INTEGER);

            ps.setString(2, res.getGuestName());
            ps.setString(3, res.getAddress());
            ps.setString(4, res.getContactNumber());
            ps.setInt(5, res.getRoomId());
            ps.setDate(6, new java.sql.Date(res.getCheckIn().getTime()));
            ps.setDate(7, new java.sql.Date(res.getCheckOut().getTime()));
            ps.setDouble(8, res.getTotalCost());

            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public List<Reservation> getReservationsByUserId(int userId) {
        List<Reservation> list = new ArrayList<>();
        String sql = "SELECT * FROM reservations WHERE user_id = ?";
        try (Connection conn = com.oceanview.util.DatabaseUtil.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(extractReservation(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Reservation> getAllReservations() {
        List<Reservation> list = new ArrayList<>();
        String sql = "SELECT * FROM reservations";
        try (Connection conn = com.oceanview.util.DatabaseUtil.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql);
                ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(extractReservation(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    private Reservation extractReservation(ResultSet rs) throws SQLException {
        Reservation r = new Reservation();
        r.setReservationId(rs.getInt("reservation_id"));
        r.setUserId(rs.getInt("user_id"));
        r.setGuestName(rs.getString("guest_name"));
        r.setAddress(rs.getString("address"));
        r.setContactNumber(rs.getString("contact_number"));
        r.setRoomId(rs.getInt("room_id"));
        r.setCheckIn(rs.getDate("check_in"));
        r.setCheckOut(rs.getDate("check_out"));
        r.setTotalCost(rs.getDouble("total_cost"));
        return r;
    }

    public Reservation getReservationById(int id) {
        Reservation r = null;
        String sql = "SELECT * FROM reservations WHERE reservation_id = ?";
        try (Connection conn = com.oceanview.util.DatabaseUtil.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                r = extractReservation(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return r;
    }

    public List<Reservation> searchReservations(String query) {
        List<Reservation> list = new ArrayList<>();
        String sql = "SELECT * FROM reservations WHERE guest_name LIKE ? OR reservation_id LIKE ?";
        try (Connection conn = com.oceanview.util.DatabaseUtil.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, "%" + query + "%");
            ps.setString(2, "%" + query + "%");
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(extractReservation(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean deleteReservation(int id) {
        String sql = "DELETE FROM reservations WHERE reservation_id = ?";
        try (Connection conn = com.oceanview.util.DatabaseUtil.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
}
