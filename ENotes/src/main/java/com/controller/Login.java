package com.controller;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.DAO.UserDAO;

@WebServlet("/login")
public class Login extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("uemail");
        String password = request.getParameter("upassword");

        HttpSession session = request.getSession(true);
        UserDAO dao = new UserDAO();

 
        if (email.equalsIgnoreCase("admin@cg.com") && password.equals("admin@123")) {
            session.setAttribute("email", email);
            response.sendRedirect("admin.jsp");
            return;
        }

        try {
            boolean status = dao.checkLogin(email, password);

            if (status) {
                session.setAttribute("email", email);
                response.sendRedirect("user.jsp");
            } else {
                request.setAttribute("status", "Invalid Credentials");
                RequestDispatcher dispatcher = request.getRequestDispatcher("login.jsp");
                dispatcher.forward(request, response);
            }

        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
            request.setAttribute("status", "Something went wrong. Please try again.");
            RequestDispatcher dispatcher = request.getRequestDispatcher("login.jsp");
            dispatcher.forward(request, response);
        }
    }
}
