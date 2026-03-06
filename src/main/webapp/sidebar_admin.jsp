<div class="sidebar">
    <div class="logo">
        <h2>Ocean View</h2>
        <span
            style="font-size: 0.8rem; color: var(--accent); opacity: 0.8; letter-spacing: 2px; text-transform: uppercase;">Resort
            & Spa</span>
    </div>

    <nav>
        <a href="dashboard" class="<%= (request.getRequestURI().contains("dashboard") ||
            request.getRequestURI().contains("adminDashboard")) ? "active" : "" %>">
            <span class="icon">🏠</span> Dashboard
        </a>
        <a href="manageUsers.jsp" class="<%= request.getRequestURI().contains("manageUsers") ? "active" : "" %>">
            <span class="icon">👥</span> Staff Management
        </a>
        <a href="manageRooms.jsp" class="<%= request.getRequestURI().contains("manageRooms") ? "active" : "" %>">
            <span class="icon">🏨</span> Room Inventory
        </a>
        <a href="reservationList.jsp" class="<%= request.getRequestURI().contains("reservationList") ? "active" : ""
            %>">
            <span class="icon">📅</span> Reservations
        </a>
        <a href="reports" class="<%= request.getRequestURI().contains("reports") ? "active" : "" %>">
            <span class="icon">📊</span> Business Reports
        </a>
        <a href="activityLog.jsp" class="<%= request.getRequestURI().contains("activityLog") ? "active" : "" %>">
            <span class="icon">📜</span> Security Logs
        </a>
    </nav>

    <div class="sidebar-footer"
        style="margin-top: auto; padding-top: 2rem; border-top: 1px solid rgba(255,255,255,0.1);">
        <form action="auth" method="post" style="box-shadow:none; padding:0; background:transparent;">
            <input type="hidden" name="action" value="logout" />
            <button type="submit" class="btn btn-danger"
                style="width:100%; display: flex; align-items: center; justify-content: center; gap: 8px;">
                <span>🚪</span> Logout Account
            </button>
        </form>
    </div>
</div>

<style>
    .sidebar {
        display: flex;
        flex-direction: column;
    }

    .sidebar .logo {
        margin-bottom: 3rem;
        text-align: center;
    }

    .sidebar .icon {
        margin-right: 12px;
        font-size: 1.1rem;
    }

    .sidebar nav {
        flex: 1;
    }
</style>