<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <title>Manage Listings - RailSky</title>
            <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
        </head>

        <body>
            <jsp:include page="/WEB-INF/views/common/navbar.jsp" />

            <div class="page-header bg-admin animate-fade-in">
                <div class="page-header-content">
                    <h1>Manage Listings</h1>
                    <p>Review and approve agent listings.</p>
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
                                    <th>Type</th>
                                    <th>Route</th>
                                    <th>Operator</th>
                                    <th>Price</th>
                                    <th>Status</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${listings}" var="listing">
                                    <tr>
                                        <td>${listing.id}</td>
                                        <td><span class="badge badge-info">${listing.type}</span></td>
                                        <td>${listing.routeSource} → ${listing.routeDestination}</td>
                                        <td>${listing.operator}</td>
                                        <td>$${listing.price}</td>
                                        <td>
                                            <span
                                                class="badge badge-${listing.status == 'ACTIVE' ? 'success' : (listing.status == 'REJECTED' ? 'danger' : 'warning')}">
                                                ${listing.status}
                                            </span>
                                        </td>
                                        <td>
                                            <c:if test="${listing.status == 'PENDING'}">
                                                <button onclick="updateStatus(${listing.id}, 'APPROVE')"
                                                    class="btn btn-sm btn-success">Approve</button>
                                                <button onclick="updateStatus(${listing.id}, 'REJECT')"
                                                    class="btn btn-sm btn-danger">Reject</button>
                                            </c:if>
                                            <c:if test="${listing.status != 'PENDING'}">
                                                <span class="text-muted">-</span>
                                            </c:if>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <script>
                function updateStatus(id, action) {
                    if (!confirm('Are you sure you want to ' + action.toLowerCase() + ' this listing?')) return;

                    fetch('${pageContext.request.contextPath}/admin/approve-listing?id=' + id + '&action=' + action, {
                        method: 'POST'
                    })
                        .then(response => response.json())
                        .then(data => {
                            if (data.success) {
                                location.reload();
                            } else {
                                alert('Failed to update status');
                            }
                        });
                }
            </script>
        </body>

        </html>