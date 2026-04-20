package com.smarthome.servlet;

import com.smarthome.dao.UserDAO;
import com.smarthome.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

/**
 * RegisterServlet - Handles new user registration.
 * Demonstrates: Server-side validation, DAO insert, POST redirect pattern.
 */
@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private UserDAO userDAO;

    @Override
    public void init() throws ServletException {
        userDAO = new UserDAO();
    }

    // GET: Show registration form
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // If already logged in, redirect to dashboard
        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute("loggedInUser") != null) {
            response.sendRedirect(request.getContextPath() + "/dashboard");
            return;
        }

        request.getRequestDispatcher("/WEB-INF/jsp/register.jsp").forward(request, response);
    }

    // POST: Process registration form
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String fullName        = request.getParameter("fullName");
        String username        = request.getParameter("username");
        String email           = request.getParameter("email");
        String password        = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");

        // ── Server-side Validation ────────────────────────────────────────────

        // 1. Required fields
        if (isBlank(fullName) || isBlank(username) || isBlank(email) ||
            isBlank(password) || isBlank(confirmPassword)) {
            request.setAttribute("error", "All fields are required.");
            repopulate(request, fullName, username, email);
            request.getRequestDispatcher("/WEB-INF/jsp/register.jsp").forward(request, response);
            return;
        }

        // 2. Password match
        if (!password.equals(confirmPassword)) {
            request.setAttribute("error", "Passwords do not match.");
            repopulate(request, fullName, username, email);
            request.getRequestDispatcher("/WEB-INF/jsp/register.jsp").forward(request, response);
            return;
        }

        // 3. Minimum password length
        if (password.length() < 6) {
            request.setAttribute("error", "Password must be at least 6 characters.");
            repopulate(request, fullName, username, email);
            request.getRequestDispatcher("/WEB-INF/jsp/register.jsp").forward(request, response);
            return;
        }

        // 4. Username already taken
        if (userDAO.usernameExists(username.trim())) {
            request.setAttribute("error", "Username '" + username + "' is already taken. Choose another.");
            repopulate(request, fullName, "", email);
            request.getRequestDispatcher("/WEB-INF/jsp/register.jsp").forward(request, response);
            return;
        }

        // 5. Email already registered
        if (userDAO.emailExists(email.trim())) {
            request.setAttribute("error", "This email is already registered. Try logging in.");
            repopulate(request, fullName, username, "");
            request.getRequestDispatcher("/WEB-INF/jsp/register.jsp").forward(request, response);
            return;
        }

        // ── All checks passed — create user ──────────────────────────────────
        User newUser = new User();
        newUser.setFullName(fullName.trim());
        newUser.setUsername(username.trim());
        newUser.setEmail(email.trim());
        newUser.setPassword(password); // Plain-text for college project

        boolean success = userDAO.registerUser(newUser);

        if (success) {
            // Redirect to login with success message
            response.sendRedirect(request.getContextPath() + "/login?registered=true");
        } else {
            request.setAttribute("error", "Registration failed. Please try again.");
            repopulate(request, fullName, username, email);
            request.getRequestDispatcher("/WEB-INF/jsp/register.jsp").forward(request, response);
        }
    }

    // Helper: check if a string is null or blank
    private boolean isBlank(String s) {
        return s == null || s.trim().isEmpty();
    }

    // Helper: re-populate form fields on error so user doesn't retype everything
    private void repopulate(HttpServletRequest req, String fullName, String username, String email) {
        req.setAttribute("fullName", fullName);
        req.setAttribute("username", username);
        req.setAttribute("email",    email);
    }
}
