<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Secure Payment - RailSky</title>
            <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
            <style>
                .payment-page {
                    min-height: 100vh;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    background: url('${pageContext.request.contextPath}/assets/images/hero-bg.png') no-repeat center center/cover;
                    position: relative;
                    padding: 2rem;
                    padding-top: 100px;
                    /* Account for fixed navbar */
                }

                .payment-page::before {
                    content: '';
                    position: absolute;
                    inset: 0;
                    background: rgba(15, 23, 42, 0.6);
                    backdrop-filter: blur(8px);
                }

                .payment-card {
                    position: relative;
                    z-index: 10;
                    width: 100%;
                    max-width: 500px;
                    padding: 3rem;
                    border-radius: 24px;
                    text-align: center;
                    color: var(--primary);
                }

                .payment-header {
                    margin-bottom: 2rem;
                }

                .payment-header h2 {
                    font-size: 2rem;
                    margin-bottom: 0.5rem;
                    color: var(--primary);
                }

                .payment-header p {
                    color: var(--text-muted);
                }

                .amount-display {
                    background: linear-gradient(135deg, #f8fafc 0%, #e2e8f0 100%);
                    padding: 2rem;
                    border-radius: 20px;
                    margin: 2rem 0;
                    border: 1px solid white;
                    box-shadow: inset 0 2px 4px rgba(0, 0, 0, 0.05);
                }

                .amount-label {
                    font-size: 0.9rem;
                    text-transform: uppercase;
                    letter-spacing: 0.1em;
                    color: var(--text-muted);
                    margin-bottom: 0.5rem;
                    font-weight: 600;
                }

                .amount-value {
                    font-family: 'Outfit', sans-serif;
                    font-size: 3.5rem;
                    font-weight: 800;
                    color: var(--primary);
                    line-height: 1;
                }

                .booking-ref {
                    display: inline-block;
                    padding: 0.5rem 1rem;
                    background: rgba(56, 189, 248, 0.1);
                    color: var(--accent);
                    border-radius: 50px;
                    font-size: 0.9rem;
                    font-weight: 600;
                    margin-bottom: 2rem;
                }

                #kirapay-container {
                    margin-top: 2rem;
                    min-height: 60px;
                    display: flex;
                    justify-content: center;
                }

                /* Customizing the SDK button container if needed */
                .kirapay-button {
                    width: 100% !important;
                    padding: 1rem !important;
                    font-family: 'Outfit', sans-serif !important;
                    font-weight: 600 !important;
                    letter-spacing: 0.05em !important;
                    text-transform: uppercase !important;
                    box-shadow: 0 10px 20px rgba(56, 189, 248, 0.3) !important;
                }

                .secure-badge {
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    gap: 0.5rem;
                    margin-top: 2rem;
                    color: var(--text-muted);
                    font-size: 0.85rem;
                }
            </style>
        </head>

        <body>
            <jsp:include page="/WEB-INF/views/common/navbar.jsp" />

            <div class="payment-page">
                <div class="payment-card glass animate-fade-in">
                    <div class="payment-header">
                        <h2>Complete Payment</h2>
                        <p>Secure your journey with RailSky</p>
                    </div>

                    <div class="booking-ref">
                        Booking ID #${param.bookingId}
                    </div>

                    <div class="amount-display">
                        <div class="amount-label">Total Amount</div>
                        <div class="amount-value">$${param.amount}</div>
                    </div>

                    <div id="kirapay-container">
                        <!-- Payment button rendered here -->
                    </div>

                    <div class="secure-badge">
                        <span>🔒</span> Encrypted & Secure Transaction
                    </div>
                </div>
            </div>

            <script src="${pageContext.request.contextPath}/js/kirapay-sdk.js"></script>
            <script>
                document.addEventListener('DOMContentLoaded', function () {
                    const amount = parseFloat('${param.amount}');
                    const bookingId = '${param.bookingId}';

                    const config = {
                        price: amount,
                        apiKey: 'kp_84a4919fa58ab4413a6c3f7ee7049832bf6be022cf6ec556d637946a5c22e901',
                        title: 'Pay Now',
                        customOrderId: bookingId,
                        style: {
                            backgroundColor: '#0f172a', // Matches --primary
                            color: 'white',
                            borderRadius: '50px',
                            fontSize: '1rem',
                            padding: '1rem 2rem',
                            width: '100%',
                            border: 'none'
                        }
                    };

                    try {
                        const button = new kirapay.ButtonDynamicPrice(config);
                        const container = document.getElementById('kirapay-container');
                        container.appendChild(button.render());
                    } catch (error) {
                        console.error('Error initializing Kira Pay:', error);
                        document.getElementById('kirapay-container').innerHTML =
                            '<div class="alert alert-danger">Payment service unavailable</div>';
                    }
                });
            </script>
        </body>

        </html>