package com.example.security;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.web.servlet.HandlerInterceptor;

public class SessionAuthInterceptor implements HandlerInterceptor {

    private static final Logger logger = LoggerFactory.getLogger(SessionAuthInterceptor.class);

    @Override
    public boolean preHandle(HttpServletRequest request,
                             HttpServletResponse response,
                             Object handler) throws Exception {

        HttpSession session = request.getSession(false); // don't create a new session
        String loggedInUser = (session != null)
                ? (String) session.getAttribute("loggedInUser")
                : null;

        if (loggedInUser != null) {
            logger.info("Access granted to {} for user: {}", request.getRequestURI(), loggedInUser);
            return true; // allow request to proceed
        }

        logger.warn("Unauthenticated access attempt to: {}", request.getRequestURI());
        response.sendRedirect(request.getContextPath() + "/login");
        return false; // block request
    }
}