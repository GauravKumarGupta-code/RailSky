<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Login - RailSky</title>
            <link rel="stylesheet" href="<c:url value='/assets/css/style.css'/>">
        </head>

        <body>
            <div class="split-screen">
                <div class="split-left animate-fade-in">
                    <div class="split-content">
                        <h1>Journey Beyond Horizons.</h1>
                        <p style="font-size: 1.2rem; opacity: 0.9; margin-top: 1rem;">Experience the future of travel
                            with RailSky. Seamless, secure, and sophisticated.</p>
                    </div>
                </div>

                <div class="split-right">
                    <div class="auth-form-container animate-fade-in delay-200">
                        <div style="margin-bottom: 3rem;">
                            <h2 style="font-size: 2.5rem; margin-bottom: 0.5rem;">Welcome Back</h2>
                            <p style="color: var(--text-muted);">Please enter your details to sign in.</p>
                        </div>

                        <c:if test="${not empty param.registered}">
                            <div class="alert alert-success">
                                <span>✓</span> Registration successful! Please login.
                            </div>
                        </c:if>

                        <c:if test="${not empty error}">
                            <div class="alert alert-danger">
                                <span>⚠</span> ${error}
                            </div>
                        </c:if>

                        <form action="${pageContext.request.contextPath}/login" method="post">
                            <div class="form-group">
                                <label>Email Address</label>
                                <input type="email" name="email" placeholder="name@example.com" required>
                            </div>

                            <div class="form-group">
                                <label>Password</label>
                                <input type="password" name="password" placeholder="••••••••" required>
                            </div>

                            <button type="submit" class="btn btn-primary btn-block" style="margin-top: 1rem;">Sign
                                In</button>
                        </form>

                        <div style="margin-top: 2rem; text-align: center; color: var(--text-muted);">
                            Don't have an account? <a href="${pageContext.request.contextPath}/register.jsp"
                                style="color: var(--primary); font-weight: 600;">Create account</a>
                        </div>

                        <div
                            style="margin-top: 3rem; padding: 1.5rem; background: #f8fafc; border-radius: 12px; font-size: 0.85rem; color: var(--text-muted);">
                            <strong>Demo Access:</strong><br>
                            Admin: admin@railsky.com / admin123<br>
                            Traveler: user@railsky.com / user123
                        </div>
                    </div>
                </div>
            </div>
        </body>

        </html>