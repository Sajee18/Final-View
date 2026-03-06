package com.oceanview.dao;

import com.oceanview.model.ActivityLog;
import com.oceanview.util.DatabaseUtil;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class ActivityLogDAO {

    public void logActivity(int userId, String actionDesc) {
        String sql = "INSERT INTO activity_log (user_id, action_desc) VALUES (?, ?)";
        try (Connection conn = com.oceanview.util.DatabaseUtil.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setString(2, actionDesc);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public List<ActivityLog> getAllLogs() {
        List<ActivityLog> logs = new ArrayList<>();
        String sql = "SELECT a.*, u.username FROM activity_log a LEFT JOIN users u ON a.user_id = u.id ORDER BY a.timestamp DESC";
        try (Connection conn = com.oceanview.util.DatabaseUtil.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql);
                ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                ActivityLog log = new ActivityLog();
                log.setId(rs.getInt("id"));
                log.setUserId(rs.getInt("user_id"));
                log.setActionDesc(rs.getString("action_desc"));
                log.setTimestamp(rs.getTimestamp("timestamp"));
                log.setUsername(rs.getString("username"));
                logs.add(log);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return logs;
    }
}
