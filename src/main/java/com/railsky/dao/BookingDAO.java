package com.railsky.dao;

import com.railsky.config.DBConnection;
import com.railsky.model.Booking;
import com.railsky.model.Listing;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

public class BookingDAO {

    public boolean createBooking(Booking booking) {
        String sql = "INSERT INTO bookings (traveler_id, listing_id, pnr, status) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            stmt.setInt(1, booking.getTravelerId());
            stmt.setInt(2, booking.getListingId());
            stmt.setString(3, UUID.randomUUID().toString().substring(0, 8).toUpperCase()); // Generate PNR
            stmt.setString(4, "PENDING"); // Default to PENDING for payment
            int affectedRows = stmt.executeUpdate();
            if (affectedRows > 0) {
                try (ResultSet generatedKeys = stmt.getGeneratedKeys()) {
                    if (generatedKeys.next()) {
                        booking.setId(generatedKeys.getInt(1));
                        return true;
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean updatePaymentStatus(int bookingId, String status, String transactionId) {
        String sql = "UPDATE bookings SET status = ? WHERE id = ?";
        // Note: We might want to store transactionId in a separate column or table in
        // the future
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, status);
            stmt.setInt(2, bookingId);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public List<Booking> getBookingsByTraveler(int travelerId) {
        List<Booking> bookings = new ArrayList<>();
        String sql = "SELECT b.*, l.type, l.route_source, l.route_destination, l.departure_time, l.arrival_time, l.operator, l.price "
                +
                "FROM bookings b " +
                "JOIN listings l ON b.listing_id = l.id " +
                "WHERE b.traveler_id = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, travelerId);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                Booking booking = mapResultSetToBooking(rs);
                // Map joined listing data
                Listing listing = new Listing();
                listing.setType(rs.getString("type"));
                listing.setRouteSource(rs.getString("route_source"));
                listing.setRouteDestination(rs.getString("route_destination"));
                listing.setDepartureTime(rs.getTimestamp("departure_time"));
                listing.setArrivalTime(rs.getTimestamp("arrival_time"));
                listing.setOperator(rs.getString("operator"));
                listing.setPrice(rs.getBigDecimal("price"));
                booking.setListing(listing);

                bookings.add(booking);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return bookings;
    }

    public Booking getBookingByPnr(String pnr) {
        String sql = "SELECT b.*, l.type, l.route_source, l.route_destination, l.departure_time, l.arrival_time, l.operator, l.price "
                +
                "FROM bookings b " +
                "JOIN listings l ON b.listing_id = l.id " +
                "WHERE b.pnr = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, pnr);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                Booking booking = mapResultSetToBooking(rs);
                // Map joined listing data
                Listing listing = new Listing();
                listing.setType(rs.getString("type"));
                listing.setRouteSource(rs.getString("route_source"));
                listing.setRouteDestination(rs.getString("route_destination"));
                listing.setDepartureTime(rs.getTimestamp("departure_time"));
                listing.setArrivalTime(rs.getTimestamp("arrival_time"));
                listing.setOperator(rs.getString("operator"));
                listing.setPrice(rs.getBigDecimal("price"));
                booking.setListing(listing);
                return booking;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    private Booking mapResultSetToBooking(ResultSet rs) throws SQLException {
        Booking booking = new Booking();
        booking.setId(rs.getInt("id"));
        booking.setTravelerId(rs.getInt("traveler_id"));
        booking.setListingId(rs.getInt("listing_id"));
        booking.setBookingDate(rs.getTimestamp("booking_date"));
        booking.setStatus(rs.getString("status"));
        booking.setPnr(rs.getString("pnr"));
        return booking;
    }
}
