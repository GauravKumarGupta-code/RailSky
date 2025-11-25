package com.railsky.controller;

import com.railsky.dao.ListingDAO;
import com.railsky.dao.SettingDAO;
import com.railsky.dao.UserDAO;
import com.railsky.model.Listing;
import com.railsky.model.Setting;
import com.railsky.model.User;
import com.google.gson.Gson;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/admin/*")
public class AdminServlet extends HttpServlet {

    private UserDAO userDAO;
    private ListingDAO listingDAO;
    private SettingDAO settingDAO;
    private Gson gson;

    @Override
    public void init() {
        userDAO = new UserDAO();
        listingDAO = new ListingDAO();
        settingDAO = new SettingDAO();
        gson = new Gson();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getPathInfo();
        if (path == null)
            path = "/";

        switch (path) {
            case "/users":
                List<User> users = userDAO.getAllUsers();
                req.setAttribute("users", users);
                req.getRequestDispatcher("/WEB-INF/views/admin/users.jsp").forward(req, resp);
                break;
            case "/listings":
                List<Listing> listings = listingDAO.getAllListings();
                req.setAttribute("listings", listings);
                req.getRequestDispatcher("/WEB-INF/views/admin/listings.jsp").forward(req, resp);
                break;
            case "/settings":
                List<Setting> settings = settingDAO.getAllSettings();
                req.setAttribute("settings", settings);
                req.getRequestDispatcher("/WEB-INF/views/admin/settings.jsp").forward(req, resp);
                break;
            case "/dashboard":
            default:
                // Analytics Data
                int totalUsers = userDAO.getAllUsers().size();
                int totalListings = listingDAO.getAllListings().size();
                int pendingListings = (int) listingDAO.getAllListings().stream()
                        .filter(l -> "PENDING".equals(l.getStatus())).count();
                // Mocking booking stats for now as BookingDAO doesn't have getAllBookings yet
                // or we can add it
                int totalBookings = 0;

                req.setAttribute("totalUsers", totalUsers);
                req.setAttribute("totalListings", totalListings);
                req.setAttribute("pendingListings", pendingListings);
                req.setAttribute("totalBookings", totalBookings);

                req.getRequestDispatcher("/WEB-INF/views/admin/dashboard.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getPathInfo();

        if ("/approve-listing".equals(path)) {
            int listingId = Integer.parseInt(req.getParameter("id"));
            String action = req.getParameter("action"); // APPROVE or REJECT
            String status = "APPROVE".equalsIgnoreCase(action) ? "ACTIVE" : "REJECTED";

            boolean success = listingDAO.updateStatus(listingId, status);
            resp.setContentType("application/json");
            resp.getWriter().write("{\"success\": " + success + "}");
        } else if ("/update-setting".equals(path)) {
            String key = req.getParameter("key");
            String value = req.getParameter("value");

            boolean success = settingDAO.updateSetting(key, value);
            resp.setContentType("application/json");
            resp.getWriter().write("{\"success\": " + success + "}");
        } else if ("/delete-user".equals(path)) {
            int userId = Integer.parseInt(req.getParameter("id"));
            boolean success = userDAO.deleteUser(userId);
            if (success) {
                resp.sendRedirect(req.getContextPath() + "/admin/users?success=deleted");
            } else {
                resp.sendRedirect(req.getContextPath() + "/admin/users?error=failed");
            }
        }
    }
}
