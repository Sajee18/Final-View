package com.oceanview.model;

import java.util.Date;

public class ActivityLog {
    private int id;
    private int userId;
    private String actionDesc;
    private Date timestamp;
    private String username; // derived for display

    public ActivityLog() {
    }

    public ActivityLog(int id, int userId, String actionDesc, Date timestamp) {
        this.id = id;
        this.userId = userId;
        this.actionDesc = actionDesc;
        this.timestamp = timestamp;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public String getActionDesc() {
        return actionDesc;
    }

    public void setActionDesc(String actionDesc) {
        this.actionDesc = actionDesc;
    }

    public Date getTimestamp() {
        return timestamp;
    }

    public void setTimestamp(Date timestamp) {
        this.timestamp = timestamp;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }
}
