package com.railsky.controller;

import com.railsky.dao.BookingDAO;
import com.railsky.dao.ListingDAO;
import com.railsky.model.Booking;
import com.railsky.model.Listing;
import com.railsky.model.User;
import java.io.IOException;
import java.util.List;
import java.util.stream.Collectors;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/traveler/*")
public class TravelerServlet extends HttpServlet {

    private ListingDAO listingDAO;
    private BookingDAO bookingDAO;

    @Override
    public void init() {
        listingDAO = new ListingDAO();
        bookingDAO = new BookingDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getPathInfo();
        if (path == null)
            path = "/";

        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null || !"TRAVELER".equals(user.getRole())) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        switch (path) {
            case "/search":
                String source = req.getParameter("source");
                String destination = req.getParameter("destination");
                String type = req.getParameter("type");

                List<Listing> allListings = listingDAO.getActiveListings();
                List<Listing> filteredListings = allListings.stream()
                        .filter(l -> (type == null || type.isEmpty() || l.getType().equalsIgnoreCase(type)) &&
                                (source == null || l.getRouteSource().toLowerCase().contains(source.toLowerCase())) &&
                                (destination == null
                                        || l.getRouteDestination().toLowerCase().contains(destination.toLowerCase())))
                        .collect(Collectors.toList());

                req.setAttribute("listings", filteredListings);
                req.getRequestDispatcher("/WEB-INF/views/traveler/search-results.jsp").forward(req, resp);
                break;
            case "/my-bookings":
                List<Booking> myBookings = bookingDAO.getBookingsByTraveler(user.getId());
                req.setAttribute("bookings", myBookings);
                req.getRequestDispatcher("/WEB-INF/views/traveler/my-bookings.jsp").forward(req, resp);
                break;
            case "/itinerary":
                // Simple view for now
                req.getRequestDispatcher("/WEB-INF/views/traveler/itinerary.jsp").forward(req, resp);
                break;
            case "/view-ticket":
                String pnr = req.getParameter("pnr");
                Booking booking = bookingDAO.getBookingByPnr(pnr);
                if (booking != null && booking.getTravelerId() == user.getId()) {
                    req.setAttribute("booking", booking);
                    req.getRequestDispatcher("/WEB-INF/views/traveler/view-ticket.jsp").forward(req, resp);
                } else {
                    resp.sendRedirect(req.getContextPath() + "/traveler/my-bookings?error=notfound");
                }
                break;
            case "/dashboard":
            default:
                req.getRequestDispatcher("/WEB-INF/views/traveler/dashboard.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getPathInfo();
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");

        if ("/book".equals(path)) {
            int listingId = Integer.parseInt(req.getParameter("listingId"));

            Booking booking = new Booking();
            booking.setTravelerId(user.getId());
            booking.setListingId(listingId);

            if (bookingDAO.createBooking(booking)) {
                // Fetch listing to get the price
                Listing listing = listingDAO.getListingById(listingId);
                if (listing != null) {
                    resp.sendRedirect(req.getContextPath() + "/payment.jsp?bookingId=" + booking.getId() + "&amount="
                            + listing.getPrice());
                } else {
                    // Fallback if listing not found (shouldn't happen)
                    resp.sendRedirect(req.getContextPath() + "/traveler/my-bookings?success=true&payment=pending");
                }
            } else {
                resp.sendRedirect(req.getContextPath() + "/traveler/search?error=true");
            }
        }
    }
}
