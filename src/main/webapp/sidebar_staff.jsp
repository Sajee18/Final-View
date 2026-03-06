<div class="sidebar">
    <div class="logo">
        <h2>Ocean View</h2>
        <span
            style="font-size: 0.8rem; color: var(--accent); opacity: 0.8; letter-spacing: 2px; text-transform: uppercase;">Staff
            Portal</span>
    </div>

    <nav>
        <a href="dashboard" class="<%= (request.getRequestURI().contains("dashboard") ||
            request.getRequestURI().contains("staff") && !request.getRequestURI().contains("manage_staff")) ? "active"
            : "" %>">
            <span class="icon">🏠</span> Dashboard
        </a>
        <a href="availabilityChecker.jsp" class="<%= request.getRequestURI().contains("availability") ? "active" : ""
            %>">
            <span class="icon">🔍</span> Room Finder
        </a>
        <a href="addReservation.jsp" class="<%= request.getRequestURI().contains("addReservation") ? "active" : "" %>">
            <span class="icon">➕</span> New Booking
        </a>
        <a href="reservationList.jsp" class="<%= request.getRequestURI().contains("reservationList") ? "active" : ""
            %>">
            <span class="icon">📅</span> Reservations
        </a>
    </nav>

    <div class="sidebar-footer"
        style="margin-top: auto; padding-top: 2rem; border-top: 1px solid rgba(255,255,255,0.1);">
        <form action="auth" method="post" style="box-shadow:none; padding:0; background:transparent;">
            <input type="hidden" name="action" value="logout" />
            <button type="submit" class="btn btn-danger"
                style="width:100%; display: flex; align-items: center; justify-content: center; gap: 8px;">
                <span>🚪</span> Logout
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