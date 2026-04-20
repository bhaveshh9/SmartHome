package com.smarthome.util;

import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.*;
import java.io.IOException;

/**
 * AuthFilter - Servlet Filter that blocks unauthenticated access to all pages.
 * Redirects to /login if no valid session exists.
 * Demonstrates: Servlet Filter, Session check, Request interception.
 */
@WebFilter("/*")
public class AuthFilter implements Filter {

    // Pages that are accessible WITHOUT login
    private static final String[] PUBLIC_PATHS = {
        "/login", "/register", "/css/", "/js/", "/images/"
    };

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {}

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest  httpReq  = (HttpServletRequest)  request;
        HttpServletResponse httpResp = (HttpServletResponse) response;

        String path = httpReq.getServletPath();

        // Allow public paths through without authentication check
        for (String pub : PUBLIC_PATHS) {
            if (path.startsWith(pub)) {
                chain.doFilter(request, response);
                return;
            }
        }

        // Check session
        HttpSession session = httpReq.getSession(false);
        boolean loggedIn    = (session != null && session.getAttribute("loggedInUser") != null);

        if (loggedIn) {
            chain.doFilter(request, response); // Allow through
        } else {
            httpResp.sendRedirect(httpReq.getContextPath() + "/login");
        }
    }

    @Override
    public void destroy() {}
}
