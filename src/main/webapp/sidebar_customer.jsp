<div class="sidebar">
    <div class="logo">
        <h2>Ocean View</h2>
        <span
            style="font-size: 0.8rem; color: var(--accent); opacity: 0.8; letter-spacing: 2px; text-transform: uppercase;">Guest
            Services</span>
    </div>

    <nav>
        <a href="dashboard" class="<%= (request.getRequestURI().contains("dashboard") ||
            request.getRequestURI().contains("customer")) ? "active" : "" %>">
            <span class="icon">🏠</span> My Home
        </a>
        <a href="bookRoom.jsp" class="<%= request.getRequestURI().contains("bookRoom") ? "active" : "" %>">
            <span class="icon">🏨</span> Book a Room
        </a>
        <a href="myReservations.jsp" class="<%= request.getRequestURI().contains("myReservations") ? "active" : "" %>">
            <span class="icon">👜</span> My Bookings
        </a>
        <a href="searchMyBookings.jsp" class="<%= request.getRequestURI().contains("searchMyBookings") ? "active" : ""
            %>">
            <span class="icon">🔍</span> Search Records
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