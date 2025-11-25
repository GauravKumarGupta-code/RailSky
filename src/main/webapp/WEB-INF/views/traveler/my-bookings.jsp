<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <title>My Bookings - RailSky</title>
            <link rel="stylesheet" href="<c:url value='/assets/css/style.css'/>">
        </head>

        <body>
            <jsp:include page="/WEB-INF/views/common/navbar.jsp" />

            <div class="page-header bg-bookings animate-fade-in">
                <div class="page-header-content">
                    <h1>My Bookings</h1>
                    <p>Manage your upcoming journeys.</p>
                </div>
            </div>

            <div class="container dashboard-container" style="padding-top: 2rem;">
                <div class="animate-fade-in">
                    <div style="display: flex; justify-content: flex-end; align-items: center; margin-bottom: 2rem;">
                        <a href="<c:url value='/traveler/dashboard'/>" class="btn btn-primary">Book New Trip</a>
                    </div>

                    <div class="glass-card">
                        <table class="data-table">
                            <thead>
                                <tr>
                                    <th>PNR</th>
                                    <th>Route</th>
                                    <th>Date</th>
                                    <th>Status</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${bookings}" var="booking">
                                    <tr>
                                        <td><strong style="color: var(--primary);">${booking.pnr}</strong></td>
                                        <td>${booking.listing.routeSource} ➝ ${booking.listing.routeDestination}</td>
                                        <td>${booking.bookingDate}</td>
                                        <td>
                                            <span
                                                class="badge badge-${booking.status.toLowerCase()}">${booking.status}</span>
                                        </td>
                                        <td>
                                            <a href="<c:url value='/traveler/view-ticket?pnr=${booking.pnr}'/>"
                                                class="btn btn-sm btn-secondary">View Ticket</a>
                                        </td>
                                    </tr>
                                </c:forEach>
                                <c:if test="${empty bookings}">
                                    <tr>
                                        <td colspan="5"
                                            style="text-align: center; padding: 3rem; color: var(--text-muted);">
                                            No bookings found. Start your journey today!
                                        </td>
                                    </tr>
                                </c:if>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </body>

        </html>