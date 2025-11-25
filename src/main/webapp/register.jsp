<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Register - RailSky</title>
            <link rel="stylesheet" href="<c:url value='/assets/css/style.css'/>">
        </head>

        <body>
            <div class="split-screen">
                <div class="split-left animate-fade-in"
                    style="background-image: url('https://images.unsplash.com/photo-1436491865332-7a61a109cc05?auto=format&fit=crop&q=80');">
                    <div class="split-content">
                        <h1>Start Your Adventure.</h1>
                        <p style="font-size: 1.2rem; opacity: 0.9; margin-top: 1rem;">Join thousands of travelers
                            exploring the world with RailSky.</p>
                    </div>
                </div>

                <div class="split-right">
                    <div class="auth-form-container animate-fade-in delay-200">
                        <div style="margin-bottom: 3rem;">
                            <h2 style="font-size: 2.5rem; margin-bottom: 0.5rem;">Create Account</h2>
                            <p style="color: var(--text-muted);">Sign up for free and start booking.</p>
                        </div>

                        <c:if test="${not empty error}">
                            <div class="alert alert-danger">
                                <span>⚠</span> ${error}
                            </div>
                        </c:if>

                        <form action="${pageContext.request.contextPath}/register" method="post">
                            <div class="form-group">
                                <label>Full Name</label>
                                <input type="text" name="name" placeholder="John Doe" required>
                            </div>

                            <div class="form-group">
                                <label>Email Address</label>
                                <input type="email" name="email" placeholder="name@example.com" required>
                            </div>

                            <div class="form-group">
                                <label>Password</label>
                                <input type="password" name="password" placeholder="••••••••" required>
                            </div>

                            <div class="form-group">
                                <label>I want to be a:</label>
                                <select name="role">
                                    <option value="TRAVELER">Traveler</option>
                                    <option value="AGENT">Travel Agent</option>
                                </select>
                            </div>

                            <button type="submit" class="btn btn-primary btn-block" style="margin-top: 1rem;">Create
                                Account</button>
                        </form>

                        <div style="margin-top: 2rem; text-align: center; color: var(--text-muted);">
                            Already have an account? <a href="${pageContext.request.contextPath}/login.jsp"
                                style="color: var(--primary); font-weight: 600;">Sign in</a>
                        </div>
                    </div>
                </div>
            </div>
        </body>

        </html>