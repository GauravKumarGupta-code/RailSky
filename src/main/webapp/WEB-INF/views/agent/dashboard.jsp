<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <title>Agent Dashboard - RailSky</title>
            <link rel="stylesheet" href="<c:url value='/assets/css/style.css'/>">
        </head>

        <body>
            <jsp:include page="/WEB-INF/views/common/navbar.jsp" />

            <div class="page-header bg-agent animate-fade-in">
                <div class="page-header-content">
                    <h1>Agent Dashboard</h1>
                    <p>Manage your listings and bookings.</p>
                </div>
            </div>

            <div class="container dashboard-container" style="padding-top: 2rem;">
                <div class="animate-fade-in">
                    <div class="glass" style="padding: 2.5rem; border-radius: 20px; margin-bottom: 3rem;">
                        <h2 style="margin-bottom: 0.5rem;">Welcome back, ${user.name}</h2>
                        <p style="color: var(--text-muted); margin-bottom: 2rem;">Manage your travel listings and track
                            your performance.</p>

                        <div style="display: flex; gap: 1rem;">
                            <a href="<c:url value='/agent/add-listing'/>" class="btn btn-primary">Add New Listing</a>
                            <a href="<c:url value='/agent/my-listings'/>" class="btn btn-secondary">View My Listings</a>
                        </div>
                    </div>

                    <h3 style="margin-bottom: 1.5rem;">Recent Listings</h3>
                    <div class="glass" style="border-radius: 16px; overflow: hidden; padding: 1rem;">
                        <table class="data-table">
                            <thead>
                                <tr>
                                    <th>Type</th>
                                    <th>Route</th>
                                    <th>Status</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${listings}" var="listing" end="4">
                                    <tr>
                                        <td>
                                            <span style="font-weight: 600;">${listing.type}</span>
                                        </td>
                                        <td>${listing.routeSource} ➝ ${listing.routeDestination}</td>
                                        <td>
                                            <span
                                                class="badge badge-${listing.status.toLowerCase()}">${listing.status}</span>
                                        </td>
                                    </tr>
                                </c:forEach>
                                <c:if test="${empty listings}">
                                    <tr>
                                        <td colspan="3"
                                            style="text-align: center; padding: 2rem; color: var(--text-muted);">
                                            No listings found. Create your first listing today!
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