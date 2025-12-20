<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <title>Search Results - RailSky</title>
            <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
        </head>

        <body>
            <jsp:include page="/WEB-INF/views/common/navbar.jsp" />

            <div style="padding-top: 100px;"></div>

            <div class="container">
                <h1>Search Results</h1>
                <a href="${pageContext.request.contextPath}/traveler/dashboard" class="btn btn-secondary"
                    style="margin-bottom: 2rem;">New Search</a>

                <div class="listings-grid">
                    <c:forEach items="${listings}" var="listing">
                        <div class="feature-card" style="padding: 2rem;">
                            <div class="listing-header"
                                style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 1rem;">
                                <span class="badge"
                                    style="background: var(--accent); color: white; padding: 0.25rem 0.75rem; border-radius: 50px; font-size: 0.8rem;">${listing.type}</span>
                                <h3 style="font-size: 1.2rem; margin: 0;">${listing.routeSource} &rarr;
                                    ${listing.routeDestination}</h3>
                            </div>
                            <div class="listing-details" style="margin-bottom: 1.5rem; color: var(--text-muted);">
                                <p><strong>Operator:</strong> ${listing.operator}</p>
                                <p><strong>Departure:</strong> ${listing.departureTime}</p>
                                <p><strong>Arrival:</strong> ${listing.arrivalTime}</p>
                                <p class="price"
                                    style="font-size: 1.5rem; color: var(--primary); font-weight: 700; margin-top: 0.5rem;">
                                    $${listing.price}</p>
                            </div>
                            <form action="${pageContext.request.contextPath}/traveler/book" method="post">
                                <input type="hidden" name="listingId" value="${listing.id}">
                                <button type="submit" class="btn btn-primary btn-block">Book Now</button>
                            </form>
                        </div>
                    </c:forEach>
                    <c:if test="${empty listings}">
                        <div class="alert alert-danger">
                            No listings found matching your criteria.
                        </div>
                    </c:if>
                </div>
            </div>
        </body>

        </html>