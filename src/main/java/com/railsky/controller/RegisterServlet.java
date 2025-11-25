package com.railsky.controller;

import com.railsky.dao.UserDAO;
import com.railsky.model.User;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private UserDAO userDAO;

    @Override
    public void init() {
        userDAO = new UserDAO();
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        String role = req.getParameter("role"); // In a real app, role selection might be restricted

        User user = new User();
        user.setName(name);
        user.setEmail(email);
        user.setPasswordHash(password); // In production, hash this!
        user.setRole(role != null ? role : "TRAVELER");

        if (userDAO.register(user)) {
            resp.sendRedirect("login.jsp?registered=true");
        } else {
            req.setAttribute("error", "Registration failed. Email might be taken.");
            req.getRequestDispatcher("register.jsp").forward(req, resp);
        }
    }
}
