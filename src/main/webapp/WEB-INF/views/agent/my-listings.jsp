<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <title>My Listings - RailSky</title>
            <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
        </head>

        <body>
            <jsp:include page="/WEB-INF/views/common/navbar.jsp" />

            <div class="container">
                <h1>My Listings</h1>
                <a href="${pageContext.request.contextPath}/agent/add-listing" class="btn">Add New Listing</a>

                <table class="data-table">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Type</th>
                            <th>Route</th>
                            <th>Schedule</th>
                            <th>Operator</th>
                            <th>Price</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${listings}" var="listing">
                            <tr>
                                <td>${listing.id}</td>
                                <td>${listing.type}</td>
                                <td>${listing.routeSource} -> ${listing.routeDestination}</td>
                                <td>${listing.departureTime}</td>
                                <td>${listing.operator}</td>
                                <td>$${listing.price}</td>
                                <td><span class="badge badge-${listing.status.toLowerCase()}">${listing.status}</span>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </body>

        </html>