package com.cvbuilder.controller;

import com.cvbuilder.dao.UserDAO;
import com.cvbuilder.model.User;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String usernameOrEmail = request.getParameter("usernameOrEmail");
        String password = request.getParameter("password");
        
        UserDAO userDAO = new UserDAO();
        
        if (userDAO.loginUser(usernameOrEmail, password)) {
            // Successful login
            HttpSession session = request.getSession();
            session.setAttribute("user", usernameOrEmail);
            response.sendRedirect("dashboard.jsp");
        } else {
            // Failed login
            request.setAttribute("error", "Invalid username/email or password");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }


    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Check if user is already logged in
        HttpSession session = request.getSession(false);
        
        if (session != null && session.getAttribute("user") != null) {
            // User is already logged in, redirect to dashboard
            response.sendRedirect("dashboard.jsp");
        } else {
            // Forward to login page
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}