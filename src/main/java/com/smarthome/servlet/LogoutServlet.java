package com.smarthome.servlet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

/**
 * LogoutServlet - Invalidates the user session and redirects to login page.
 * Demonstrates: HttpSession invalidation.
 */
@WebServlet("/logout")
public class LogoutServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate(); // Clear all session attributes
        }

        // Redirect to login page with logout flag
        response.sendRedirect(request.getContextPath() + "/login?logout=true");
    }
}
