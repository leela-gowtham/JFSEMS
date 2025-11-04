package com.controller;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.DAO.UserDAO;
import com.model.UserDetails;

@WebServlet("/save")
public class Register extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Retrieve form parameters
        String name = request.getParameter("fname");
        String number = request.getParameter("unumber");
        String email = request.getParameter("uemail");
        String password = request.getParameter("upassword");

        // Create UserDetails object and populate it
        UserDetails user = new UserDetails();
        user.setName(name);
        user.setM_number(number);
        user.setEmail(email);
        user.setPassword(password);

        // Create DAO instance
        UserDAO dao = new UserDAO();

        // Default target page
        RequestDispatcher dispatcher = request.getRequestDispatcher("register.jsp");

        try {
            boolean status = dao.addUser(user);

            if (status) {
                dao.commit();
                request.setAttribute("status", "Registered successfully!");
            } else {
                dao.rollback();
                request.setAttribute("status", "Registration failed! Try again.");
            }

            dispatcher.forward(request, response);

        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
            request.setAttribute("status", "An error occurred: " + e.getMessage());
            dispatcher.forward(request, response);
        }
    }
}
