<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <title>Manage Users - RailSky</title>
            <%@ page contentType="text/html;charset=UTF-8" language="java" %>
                <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
                    <!DOCTYPE html>
                    <html lang="en">

                    <head>
                        <meta charset="UTF-8">
                        <title>Manage Users - RailSky</title>
                        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
                    </head>

        <body>
            <jsp:include page="/WEB-INF/views/common/navbar.jsp" />

            <div class="page-header bg-admin animate-fade-in">
                <div class="page-header-content">
                    <h1>Manage Users</h1>
                    <p>View and manage registered users.</p>
                </div>
            </div>

            <div class="container dashboard-container" style="padding-top: 2rem;">
                <div class="animate-fade-in">
                    <div style="margin-bottom: 2rem;">
                        <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-secondary">← Back to
                            Dashboard</a>
                    </div>

                    <div class="glass-card">
                        <table class="data-table">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Name</th>
                                    <th>Email</th>
                                    <th>Role</th>
                                    <th>Created At</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${users}" var="user">
                                    <tr>
                                        <td>${user.id}</td>
                                        <td><strong>${user.name}</strong></td>
                                        <td>${user.email}</td>
                                        <td><span class="badge badge-${user.role.toLowerCase()}">${user.role}</span>
                                        </td>
                                        <td>${user.createdAt}</td>
                                        <td>
                                            <form action="${pageContext.request.contextPath}/admin/delete-user"
                                                method="post" style="display:inline;"
                                                onsubmit="return confirm('Are you sure you want to delete this user?');">
                                                <input type="hidden" name="id" value="${user.id}">
                                                <button type="submit" class="btn btn-sm btn-danger">Delete</button>
                                            </form>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

        </body>

        </html>