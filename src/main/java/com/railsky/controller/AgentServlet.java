package com.railsky.controller;

import com.railsky.dao.ListingDAO;
import com.railsky.dao.UserDAO;
import com.railsky.model.Listing;
import com.railsky.model.User;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/agent/*")
public class AgentServlet extends HttpServlet {

    private ListingDAO listingDAO;

    @Override
    public void init() {
        listingDAO = new ListingDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getPathInfo();
        if (path == null)
            path = "/";

        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null || !"AGENT".equals(user.getRole())) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        switch (path) {
            case "/my-listings":
                List<Listing> myListings = listingDAO.getListingsByAgent(user.getId());
                req.setAttribute("listings", myListings);
                req.getRequestDispatcher("/WEB-INF/views/agent/my-listings.jsp").forward(req, resp);
                break;
            case "/add-listing":
                req.getRequestDispatcher("/WEB-INF/views/agent/add-listing.jsp").forward(req, resp);
                break;
            case "/dashboard":
            default:
                // Dashboard logic
                List<Listing> dashboardListings = listingDAO.getListingsByAgent(user.getId());
                req.setAttribute("listings", dashboardListings);
                req.getRequestDispatcher("/WEB-INF/views/agent/dashboard.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getPathInfo();
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");

        if ("/create-listing".equals(path)) {
            Listing listing = new Listing();
            listing.setAgentId(user.getId());
            listing.setType(req.getParameter("type"));
            listing.setRouteSource(req.getParameter("source"));
            listing.setRouteDestination(req.getParameter("destination"));

            // Parse timestamps (simplified for demo)
            String depTimeStr = req.getParameter("departureTime"); // Expecting yyyy-MM-ddTHH:mm
            String arrTimeStr = req.getParameter("arrivalTime");

            listing.setDepartureTime(Timestamp.valueOf(LocalDateTime.parse(depTimeStr)));
            listing.setArrivalTime(Timestamp.valueOf(LocalDateTime.parse(arrTimeStr)));

            listing.setOperator(req.getParameter("operator"));
            listing.setPrice(new BigDecimal(req.getParameter("price")));
            listing.setStatus("PENDING");

            if (listingDAO.addListing(listing)) {
                resp.sendRedirect(req.getContextPath() + "/agent/my-listings?success=true");
            } else {
                req.setAttribute("error", "Failed to create listing");
                req.getRequestDispatcher("/WEB-INF/views/agent/add-listing.jsp").forward(req, resp);
            }
        }
    }
}
