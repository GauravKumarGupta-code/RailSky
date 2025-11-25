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

            <div class="container">
                <h1>Search Results</h1>
                <a href="${pageContext.request.contextPath}/traveler/dashboard" class="btn btn-secondary">New Search</a>

                <div class="listings-grid">
                    <c:forEach items="${listings}" var="listing">
                        <div class="card listing-card">
                            <div class="listing-header">
                                <span class="badge badge-${listing.type.toLowerCase()}">${listing.type}</span>
                                <h3>${listing.routeSource} &rarr; ${listing.routeDestination}</h3>
                            </div>
                            <div class="listing-details">
                                <p><strong>Operator:</strong> ${listing.operator}</p>
                                <p><strong>Departure:</strong> ${listing.departureTime}</p>
                                <p><strong>Arrival:</strong> ${listing.arrivalTime}</p>
                                <p class="price">$${listing.price}</p>
                            </div>
                            <form action="${pageContext.request.contextPath}/traveler/book" method="post">
                                <input type="hidden" name="listingId" value="${listing.id}">
                                <button type="submit" class="btn btn-primary btn-block">Book Now</button>
                            </form>
                        </div>
                    </c:forEach>
                    <c:if test="${empty listings}">
                        <p>No listings found matching your criteria.</p>
                    </c:if>
                </div>
            </div>
        </body>

        </html>