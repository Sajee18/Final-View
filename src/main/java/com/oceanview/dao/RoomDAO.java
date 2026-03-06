package com.oceanview.dao;

import com.oceanview.model.Room;
import com.oceanview.util.DatabaseUtil;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class RoomDAO {
    public List<Room> getAllRooms() {
        List<Room> rooms = new ArrayList<>();
        String sql = "SELECT * FROM rooms";
        try (Connection conn = com.oceanview.util.DatabaseUtil.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql);
                ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                rooms.add(new Room(rs.getInt("id"), rs.getString("room_type"), rs.getDouble("rate_per_night")));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return rooms;
    }

    public Room getRoomById(int id) {
        Room r = null;
        String sql = "SELECT * FROM rooms WHERE id = ?";
        try (Connection conn = com.oceanview.util.DatabaseUtil.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                r = new Room(rs.getInt("id"), rs.getString("room_type"), rs.getDouble("rate_per_night"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return r;
    }

    public boolean addRoom(String type, double rate) {
        String sql = "INSERT INTO rooms (room_type, rate_per_night) VALUES (?, ?)";
        try (Connection conn = com.oceanview.util.DatabaseUtil.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, type);
            ps.setDouble(2, rate);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean updateRoom(int id, String type, double rate) {
        String sql = "UPDATE rooms SET room_type = ?, rate_per_night = ? WHERE id = ?";
        try (Connection conn = com.oceanview.util.DatabaseUtil.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, type);
            ps.setDouble(2, rate);
            ps.setInt(3, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean deleteRoom(int id) {
        String sql = "DELETE FROM rooms WHERE id = ?";
        try (Connection conn = com.oceanview.util.DatabaseUtil.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public List<Room> getAvailableRooms(java.util.Date checkIn, java.util.Date checkOut) {
        List<Room> rooms = new ArrayList<>();
        String sql = "SELECT * FROM rooms WHERE id NOT IN (" +
                "SELECT room_id FROM reservations WHERE check_in < ? AND check_out > ?" +
                ")";
        try (Connection conn = com.oceanview.util.DatabaseUtil.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setDate(1, new java.sql.Date(checkOut.getTime()));
            ps.setDate(2, new java.sql.Date(checkIn.getTime()));
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                rooms.add(new Room(rs.getInt("id"), rs.getString("room_type"), rs.getDouble("rate_per_night")));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return rooms;
    }
}
