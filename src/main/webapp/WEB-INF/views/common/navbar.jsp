<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

        <nav class="navbar">
            <div class="container">
                <a href="<c:url value='/'/>" class="navbar-brand">RailSky</a>
                <div class="navbar-nav">
                    <c:choose>
                        <c:when test="${not empty sessionScope.user}">
                            <c:if test="${sessionScope.user.role == 'ADMIN'}">
                                <a href="<c:url value='/admin/dashboard'/>">Dashboard</a>
                            </c:if>
                            <c:if test="${sessionScope.user.role == 'AGENT'}">
                                <a href="<c:url value='/agent/dashboard'/>">Dashboard</a>
                            </c:if>
                            <c:if test="${sessionScope.user.role == 'TRAVELER'}">
                                <a href="<c:url value='/traveler/dashboard'/>">Search</a>
                                <a href="<c:url value='/traveler/my-bookings'/>">My Bookings</a>
                            </c:if>
                            <span style="margin-left: 1rem; color: var(--text-muted); font-size: 0.9rem;">Hello,
                                ${sessionScope.user.name}</span>
                            <a href="<c:url value='/logout'/>" class="btn btn-sm btn-secondary"
                                style="margin-left: 1rem;">Logout</a>
                        </c:when>
                        <c:otherwise>
                            <a href="<c:url value='/login.jsp'/>">Login</a>
                            <a href="<c:url value='/register.jsp'/>" class="btn btn-sm btn-primary">Sign Up</a>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </nav>