<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <title>Admin Dashboard - RailSky</title>
            <link rel="stylesheet" href="<c:url value='/assets/css/style.css'/>">
        </head>

        <body>
            <jsp:include page="/WEB-INF/views/common/navbar.jsp" />

            <div class="page-header bg-admin animate-fade-in">
                <div class="page-header-content">
                    <h1>Admin Overview</h1>
                    <p>Monitor system performance and manage users.</p>
                </div>
            </div>

            <div class="container dashboard-container" style="padding-top: 2rem;">
                <div class="animate-fade-in">
                    <div class="stats-grid">
                        <div class="stat-card">
                            <div class="stat-icon">👥</div>
                            <div class="stat-info">
                                <h3>${totalUsers}</h3>
                                <p>Total Users</p>
                            </div>
                        </div>
                        <div class="stat-card">
                            <div class="stat-icon">📋</div>
                            <div class="stat-info">
                                <h3>${totalListings}</h3>
                                <p>Total Listings</p>
                            </div>
                        </div>
                        <div class="stat-card">
                            <div class="stat-icon" style="background: var(--warning);">⏳</div>
                            <div class="stat-info">
                                <h3>${pendingListings}</h3>
                                <p>Pending Approvals</p>
                            </div>
                        </div>
                        <div class="stat-card">
                            <div class="stat-icon" style="background: var(--success);">🎫</div>
                            <div class="stat-info">
                                <h3>${totalBookings}</h3>
                                <p>Total Bookings</p>
                            </div>
                        </div>
                    </div>

                    <div class="glass" style="padding: 2rem; border-radius: 16px; margin-top: 2rem;">
                        <h2 style="margin-bottom: 1.5rem;">Quick Actions</h2>
                        <div style="display: flex; gap: 1rem; flex-wrap: wrap;">
                            <a href="<c:url value='/admin/users'/>" class="btn btn-secondary">Manage Users</a>
                            <a href="<c:url value='/admin/listings'/>" class="btn btn-secondary">Manage Listings</a>
                            <a href="<c:url value='/admin/settings'/>" class="btn btn-secondary">System Settings</a>
                        </div>
                    </div>
                </div>
            </div>
        </body>

        </html>