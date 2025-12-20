package com.railsky.servlet;

import com.railsky.dao.BookingDAO;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;
import java.io.BufferedReader;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/api/payment/webhook")
public class PaymentWebhookServlet extends HttpServlet {

    private BookingDAO bookingDAO;

    @Override
    public void init() throws ServletException {
        bookingDAO = new BookingDAO();
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        StringBuilder buffer = new StringBuilder();
        BufferedReader reader = req.getReader();
        String line;
        while ((line = reader.readLine()) != null) {
            buffer.append(line);
        }
        String payload = buffer.toString();

        System.out.println("Received Webhook Payload: " + payload); // Log for debugging

        try {
            JsonObject json = JsonParser.parseString(payload).getAsJsonObject();

            // Assuming the payload structure based on common patterns (to be verified)
            // Look for booking ID (customOrderId) and status
            if (json.has("customOrderId") && json.has("status")) {
                String bookingIdStr = json.get("customOrderId").getAsString();
                String status = json.get("status").getAsString();
                String transactionId = json.has("transactionId") ? json.get("transactionId").getAsString() : "N/A";

                int bookingId = Integer.parseInt(bookingIdStr);

                String newStatus = "PENDING";
                if ("COMPLETED".equalsIgnoreCase(status) || "SUCCESS".equalsIgnoreCase(status)) {
                    newStatus = "CONFIRMED";
                } else if ("FAILED".equalsIgnoreCase(status)) {
                    newStatus = "CANCELLED";
                }

                boolean updated = bookingDAO.updatePaymentStatus(bookingId, newStatus, transactionId);

                if (updated) {
                    resp.setStatus(HttpServletResponse.SC_OK);
                    resp.getWriter().write("Webhook processed successfully");
                } else {
                    resp.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                    resp.getWriter().write("Failed to update booking");
                }
            } else {
                resp.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                resp.getWriter().write("Invalid payload structure");
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            resp.getWriter().write("Error processing webhook: " + e.getMessage());
        }
    }
}
