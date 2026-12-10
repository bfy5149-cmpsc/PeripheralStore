
package com.example;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebFilter("/*")
public class AuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request,
                         ServletResponse response,
                         FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;

        String path = req.getServletPath();

        HttpSession session = req.getSession(false);

        // Public resources
        if (path.equals("/login")
                || path.equals("/login.jsp")
                || path.equals("/sneaker_image.jpg")) {

            chain.doFilter(request, response);
            return;
        }

        // Check login status
        if (session == null
                || session.getAttribute("user") == null) {

            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        // Get user role
        String role = (String) session.getAttribute("role");

        // Check whether the role is valid
        if (!"ADMIN".equals(role)
                && !"CUSTOMER".equals(role)) {

            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        // Disable legacy shopping features
        if (path.equals("/sneaker.jsp")
                || path.equals("/order.jsp")
                || path.equals("/discount")) {

            resp.sendRedirect(req.getContextPath() + "/shop");
            return;
        }

        // Admin-only pages and servlets
        boolean adminOnly =
                path.equals("/products")
                        || path.equals("/product.jsp")
                        || path.equals("/product_create.jsp")
                        || path.equals("/product_read.jsp")
                        || path.equals("/product_update.jsp")
                        || path.equals("/product_delete.jsp")
                        || path.equals("/customers")
                        || path.equals("/customer.jsp");

        // Deny access to customers
        if (adminOnly && !"ADMIN".equals(role)) {

            resp.sendError(403, "Access denied: Admin only");
            return;
        }

        // Allow the request
        chain.doFilter(request, response);
    }
}
