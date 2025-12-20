package com.railsky.dao;

import com.railsky.config.DBConnection;
import com.railsky.model.Listing;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ListingDAO {

    public boolean addListing(Listing listing) {
        String sql = "INSERT INTO listings (agent_id, type, route_source, route_destination, departure_time, arrival_time, operator, price, status) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, listing.getAgentId());
            stmt.setString(2, listing.getType());
            stmt.setString(3, listing.getRouteSource());
            stmt.setString(4, listing.getRouteDestination());
            stmt.setTimestamp(5, listing.getDepartureTime());
            stmt.setTimestamp(6, listing.getArrivalTime());
            stmt.setString(7, listing.getOperator());
            stmt.setBigDecimal(8, listing.getPrice());
            stmt.setString(9, listing.getStatus());
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public List<Listing> getAllListings() {
        List<Listing> listings = new ArrayList<>();
        String sql = "SELECT * FROM listings";
        try (Connection conn = DBConnection.getConnection();
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                listings.add(mapResultSetToListing(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return listings;
    }

    public List<Listing> getActiveListings() {
        List<Listing> listings = new ArrayList<>();
        String sql = "SELECT * FROM listings WHERE status = 'ACTIVE'";
        try (Connection conn = DBConnection.getConnection();
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                listings.add(mapResultSetToListing(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return listings;
    }

    public List<Listing> getListingsByAgent(int agentId) {
        List<Listing> listings = new ArrayList<>();
        String sql = "SELECT * FROM listings WHERE agent_id = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, agentId);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                listings.add(mapResultSetToListing(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return listings;
    }

    public boolean updateStatus(int listingId, String status) {
        String sql = "UPDATE listings SET status = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, status);
            stmt.setInt(2, listingId);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public Listing getListingById(int id) {
        String sql = "SELECT * FROM listings WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return mapResultSetToListing(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    private Listing mapResultSetToListing(ResultSet rs) throws SQLException {
        Listing listing = new Listing();
        listing.setId(rs.getInt("id"));
        listing.setAgentId(rs.getInt("agent_id"));
        listing.setType(rs.getString("type"));
        listing.setRouteSource(rs.getString("route_source"));
        listing.setRouteDestination(rs.getString("route_destination"));
        listing.setDepartureTime(rs.getTimestamp("departure_time"));
        listing.setArrivalTime(rs.getTimestamp("arrival_time"));
        listing.setOperator(rs.getString("operator"));
        listing.setPrice(rs.getBigDecimal("price"));
        listing.setStatus(rs.getString("status"));
        listing.setCreatedAt(rs.getTimestamp("created_at"));
        return listing;
    }
}
