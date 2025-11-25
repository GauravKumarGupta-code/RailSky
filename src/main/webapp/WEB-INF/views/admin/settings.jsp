<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <title>System Settings - RailSky</title>
            <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
        </head>

        <body>
            <jsp:include page="/WEB-INF/views/common/navbar.jsp" />

            <div class="page-header bg-admin animate-fade-in">
                <div class="page-header-content">
                    <h1>System Settings</h1>
                    <p>Configure application settings.</p>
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
                                    <th>Key</th>
                                    <th>Value</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${settings}" var="setting">
                                    <tr>
                                        <td>${setting.id}</td>
                                        <td><strong>${setting.keyName}</strong></td>
                                        <td>
                                            <input type="text" id="value-${setting.keyName}" value="${setting.value}"
                                                class="form-control" style="width: 100%;">
                                        </td>
                                        <td>
                                            <button onclick="updateSetting('${setting.keyName}')"
                                                class="btn btn-sm btn-primary">Update</button>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <script>
                function updateSetting(key) {
                    const value = document.getElementById('value-' + key).value;

                    fetch('${pageContext.request.contextPath}/admin/update-setting', {
                        method: 'POST',
                        headers: {
                            'Content-Type': 'application/x-www-form-urlencoded',
                        },
                        body: 'key=' + encodeURIComponent(key) + '&value=' + encodeURIComponent(value)
                    })
                        .then(response => response.json())
                        .then(data => {
                            if (data.success) {
                                alert('Setting updated successfully');
                            } else {
                                alert('Failed to update setting');
                            }
                        });
                }
            </script>
        </body>

        </html>