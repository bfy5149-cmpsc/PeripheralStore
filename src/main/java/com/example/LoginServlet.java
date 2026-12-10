package com.example;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String user = request.getParameter("username");
        String pass = request.getParameter("password");
        System.out.println("LoginServlet received request: " + user);
        System.out.println("Admin password configured: "
                + (System.getenv("SHOESTORE_PASSWORD") != null));
        System.out.println("Customer password configured: "
                + (System.getenv("CUSTOMER_PASSWORD") != null));

        String adminPassword = System.getenv("SHOESTORE_PASSWORD");
        String customerPassword = System.getenv("CUSTOMER_PASSWORD");
        String role;

        if ("admin".equals(user) && adminPassword != null && !adminPassword.isBlank() && adminPassword.equals(pass)){
            role = "ADMIN";
        }
        else if ("customer".equals(user) && customerPassword != null && !customerPassword.isBlank() && customerPassword.equals(pass)) {
            role = "CUSTOMER";
        }
        else {
            System.out.println("Login failed");
            response.sendRedirect("login.jsp?error=1");
            return;
        }

        HttpSession oldSession = request.getSession(false);

        if(oldSession != null){
            oldSession.invalidate();
        }

        HttpSession session = request.getSession();
        session.setAttribute("user", user);
        session.setAttribute("role", role);
        System.out.println("Login successful");
        System.out.println("Session user: " + session.getAttribute("user"));
        System.out.println("Session role: " + session.getAttribute("role"));

        response.sendRedirect("index.jsp");
    }
}
