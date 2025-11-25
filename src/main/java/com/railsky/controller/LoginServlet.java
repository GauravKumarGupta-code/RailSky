package com.railsky.controller;

import com.railsky.dao.UserDAO;
import com.railsky.model.User;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private UserDAO userDAO;

    @Override
    public void init() {
        userDAO = new UserDAO();
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        User user = userDAO.login(email, password);

        if (user != null) {
            HttpSession session = req.getSession();
            session.setAttribute("user", user);

            switch (user.getRole()) {
                case "ADMIN":
                    resp.sendRedirect("admin/dashboard.jsp");
                    break;
                case "AGENT":
                    resp.sendRedirect("agent/dashboard.jsp");
                    break;
                case "TRAVELER":
                    resp.sendRedirect("traveler/dashboard.jsp");
                    break;
                default:
                    resp.sendRedirect("index.jsp");
            }
        } else {
            req.setAttribute("error", "Invalid email or password");
            req.getRequestDispatcher("login.jsp").forward(req, resp);
        }
    }
}
