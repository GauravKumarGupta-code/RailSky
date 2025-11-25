<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <title>Traveler Dashboard - RailSky</title>
            <link rel="stylesheet" href="<c:url value='/assets/css/style.css'/>">
            <style>
                .search-card {
                    max-width: 900px;
                    margin: 0 auto;
                    padding: 2.5rem;
                    border-radius: 24px;
                }

                .search-grid {
                    display: grid;
                    grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
                    gap: 1.5rem;
                    align-items: end;
                }
            </style>
        </head>

        <body>
            <jsp:include page="/WEB-INF/views/common/navbar.jsp" />

            <div class="page-header bg-traveler animate-fade-in">
                <div class="page-header-content">
                    <h1>Explore the World</h1>
                    <p>Find your next adventure with RailSky.</p>
                </div>
            </div>

            <div class="container dashboard-container" style="padding-top: 2rem;">
                <div class="search-card animate-fade-in">
                    <h2 style="margin-bottom: 1.5rem;">Where to next?</h2>
                    <form action="${pageContext.request.contextPath}/traveler/search" method="get" class="search-grid">
                        <div class="form-group">
                            <label>From</label>
                            <input type="text" name="source" class="form-control" placeholder="City or Station">
                        </div>
                        <div class="form-group">
                            <label>To</label>
                            <input type="text" name="destination" class="form-control" placeholder="City or Station">
                        </div>
                        <div class="form-group">
                            <label>Date</label>
                            <input type="date" name="date" class="form-control">
                        </div>
                        <button type="submit" class="btn btn-primary" style="height: 48px;">Search Trains</button>
                    </form>
                </div>

                <h3 style="margin-top: 3rem; margin-bottom: 1.5rem;">Popular Destinations</h3>
                <div class="search-grid">
                    <div class="feature-card" style="padding: 1.5rem; text-align: center;">
                        <div style="font-size: 2rem; margin-bottom: 0.5rem;">🗼</div>
                        <h4>Paris</h4>
                        <p style="font-size: 0.9rem; color: var(--text-muted);">From $49</p>
                    </div>
                    <div class="feature-card" style="padding: 1.5rem; text-align: center;">
                        <div style="font-size: 2rem; margin-bottom: 0.5rem;">🗽</div>
                        <h4>New York</h4>
                        <p style="font-size: 0.9rem; color: var(--text-muted);">From $89</p>
                    </div>
                    <div class="feature-card" style="padding: 1.5rem; text-align: center;">
                        <div style="font-size: 2rem; margin-bottom: 0.5rem;">⛩️</div>
                        <h4>Tokyo</h4>
                        <p style="font-size: 0.9rem; color: var(--text-muted);">From $120</p>
                    </div>
                </div>
            </div>
        </body>

        </html>