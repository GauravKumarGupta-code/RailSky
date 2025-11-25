<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <title>Ticket Details - RailSky</title>
            <link rel="stylesheet" href="<c:url value='/assets/css/style.css'/>">
            <style>
                .boarding-pass {
                    max-width: 800px;
                    margin: 0 auto;
                    background: white;
                    border-radius: 24px;
                    box-shadow: 0 20px 50px rgba(0, 0, 0, 0.1);
                    overflow: hidden;
                    display: flex;
                    flex-direction: column;
                }

                .pass-header {
                    background: linear-gradient(135deg, var(--primary), var(--accent));
                    padding: 2rem;
                    color: white;
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                }

                .pass-body {
                    padding: 2rem;
                    display: grid;
                    grid-template-columns: repeat(2, 1fr);
                    gap: 2rem;
                }

                .pass-footer {
                    background: #f8fafc;
                    padding: 1.5rem 2rem;
                    border-top: 2px dashed #e2e8f0;
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                }

                .info-label {
                    font-size: 0.85rem;
                    color: var(--text-muted);
                    text-transform: uppercase;
                    letter-spacing: 0.05em;
                    margin-bottom: 0.25rem;
                }

                .info-value {
                    font-size: 1.25rem;
                    font-weight: 600;
                    color: var(--text-main);
                }

                @media print {

                    .navbar,
                    .actions {
                        display: none;
                    }

                    .boarding-pass {
                        box-shadow: none;
                        border: 1px solid #ddd;
                    }
                }
            </style>
        </head>

        <body class="body-blur-bg">
            <jsp:include page="/WEB-INF/views/common/navbar.jsp" />

            <div class="container dashboard-container"
                style="display: flex; align-items: center; justify-content: center;">
                <div class="animate-fade-in" style="width: 100%; max-width: 800px;">
                    <div class="boarding-pass">
                        <div class="pass-header">
                            <div>
                                <h2 style="color: white; margin: 0;">Boarding Pass</h2>
                                <p style="opacity: 0.8;">RailSky Premium Travel</p>
                            </div>
                            <div style="text-align: right;">
                                <div style="font-size: 0.9rem; opacity: 0.8;">PNR</div>
                                <div style="font-size: 1.5rem; font-weight: 700; letter-spacing: 1px;">${booking.pnr}
                                </div>
                            </div>
                        </div>

                        <div class="pass-body">
                            <div>
                                <div class="info-label">From</div>
                                <div class="info-value" style="font-size: 2rem; color: var(--primary);">
                                    ${booking.listing.routeSource}</div>
                                <div style="color: var(--text-muted);">${booking.listing.departureTime}</div>
                            </div>
                            <div style="text-align: right;">
                                <div class="info-label">To</div>
                                <div class="info-value" style="font-size: 2rem; color: var(--primary);">
                                    ${booking.listing.routeDestination}</div>
                                <div style="color: var(--text-muted);">${booking.listing.arrivalTime}</div>
                            </div>

                            <div>
                                <div class="info-label">Operator</div>
                                <div class="info-value">${booking.listing.operator}</div>
                            </div>
                            <div style="text-align: right;">
                                <div class="info-label">Date</div>
                                <div class="info-value">${booking.bookingDate}</div>
                            </div>
                        </div>

                        <div class="pass-footer">
                            <div>
                                <div class="info-label">Status</div>
                                <span class="badge badge-${booking.status.toLowerCase()}">${booking.status}</span>
                            </div>
                            <div style="text-align: right;">
                                <div class="info-label">Total Price</div>
                                <div class="info-value" style="color: var(--primary); font-size: 1.5rem;">
                                    $${booking.listing.price}</div>
                            </div>
                        </div>
                    </div>

                    <div class="actions" style="margin-top: 2rem; text-align: center;">
                        <button onclick="window.print()" class="btn btn-primary">Print Ticket</button>
                        <a href="<c:url value='/traveler/my-bookings'/>" class="btn btn-secondary"
                            style="margin-left: 1rem;">Back to Bookings</a>
                    </div>
                </div>
            </div>
        </body>

        </html>