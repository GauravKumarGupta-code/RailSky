<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>RailSky - Premium Travel</title>
            <link rel="stylesheet" href="<c:url value='/assets/css/style.css'/>">
        </head>

        <body>
            <jsp:include page="/WEB-INF/views/common/navbar.jsp" />

            <header class="hero-section animate-fade-in">
                <div class="hero-overlay"></div>
                <div class="hero-content">
                    <h1 class="hero-title animate-fade-in delay-100">Discover the World.</h1>
                    <p class="hero-subtitle animate-fade-in delay-200">Premium train and flight booking for the modern
                        traveler.</p>

                    <div class="floating-search animate-fade-in delay-300">
                        <div class="form-group">
                            <input type="text" placeholder="From where?">
                        </div>
                        <div style="color: #cbd5e1;">|</div>
                        <div class="form-group">
                            <input type="text" placeholder="To where?">
                        </div>
                        <div style="color: #cbd5e1;">|</div>
                        <div class="form-group">
                            <input type="date">
                        </div>
                        <button class="btn btn-primary"
                            onclick="window.location.href='${pageContext.request.contextPath}/traveler/dashboard'">Search</button>
                    </div>
                </div>
            </header>

            <section class="features-section">
                <div class="container">
                    <div class="grid-3">
                        <div class="feature-card">
                            <div class="feature-icon">🚄</div>
                            <h3>First Class Travel</h3>
                            <p style="color: var(--text-muted);">Access exclusive first-class inventory on major rail
                                networks worldwide.</p>
                        </div>
                        <div class="feature-card">
                            <div class="feature-icon">🔒</div>
                            <h3>Secure & Private</h3>
                            <p style="color: var(--text-muted);">Your data is encrypted with military-grade security
                                protocols.</p>
                        </div>
                        <div class="feature-card">
                            <div class="feature-icon">📱</div>
                            <h3>Digital Concierge</h3>
                            <p style="color: var(--text-muted);">24/7 support and instant e-tickets delivered to your
                                device.</p>
                        </div>
                    </div>
                </div>
            </section>
        </body>

        </html>