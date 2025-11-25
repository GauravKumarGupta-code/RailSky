<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <title>Itinerary - RailSky</title>
            <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
            <style>
                .itinerary-card {
                    background: white;
                    padding: 40px;
                    border-radius: 8px;
                    box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
                    max-width: 600px;
                    margin: 0 auto;
                    border-top: 5px solid var(--primary-color);
                }

                .itinerary-header {
                    text-align: center;
                    margin-bottom: 30px;
                    border-bottom: 2px dashed #eee;
                    padding-bottom: 20px;
                }

                .itinerary-details {
                    display: grid;
                    grid-template-columns: 1fr 1fr;
                    gap: 20px;
                    margin-bottom: 30px;
                }

                .qr-code {
                    text-align: center;
                    margin-top: 30px;
                }

                .qr-placeholder {
                    width: 150px;
                    height: 150px;
                    background: #f0f0f0;
                    margin: 0 auto;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    color: #888;
                }
            </style>
        </head>

        <body>
            <jsp:include page="/WEB-INF/views/common/navbar.jsp" />

            <div class="container">
                <div class="itinerary-card">
                    <div class="itinerary-header">
                        <h1>E-Ticket</h1>
                        <p>RailSky Booking Confirmation</p>
                    </div>

                    <div class="itinerary-details">
                        <div>
                            <strong>PNR:</strong>
                            <p>${booking.pnr}</p>
                        </div>
                        <div>
                            <strong>Date:</strong>
                            <p>${booking.bookingDate}</p>
                        </div>
                        <div>
                            <strong>From:</strong>
                            <p>${booking.listing.routeSource}</p>
                        </div>
                        <div>
                            <strong>To:</strong>
                            <p>${booking.listing.routeDestination}</p>
                        </div>
                        <div>
                            <strong>Operator:</strong>
                            <p>${booking.listing.operator}</p>
                        </div>
                        <div>
                            <strong>Class:</strong>
                            <p>Economy / Standard</p>
                        </div>
                    </div>

                    <div class="qr-code">
                        <div class="qr-placeholder">QR Code</div>
                        <p>Scan for details</p>
                    </div>

                    <div style="text-align: center; margin-top: 30px;">
                        <button onclick="window.print()" class="btn">Print Ticket</button>
                    </div>
                </div>
            </div>
        </body>

        </html>