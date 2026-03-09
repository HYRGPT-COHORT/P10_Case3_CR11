package com.deloitte.flightreservation.config;

import com.deloitte.flightreservation.model.User;
import org.springframework.web.servlet.HandlerInterceptor;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class AuthInterceptor implements HandlerInterceptor {

    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler)
            throws Exception {

        String ctx = request.getContextPath();
        String uri = request.getRequestURI();

        boolean userArea = uri.startsWith(ctx + "/user/");
        boolean adminArea = uri.startsWith(ctx + "/admin/");

        if (!userArea && !adminArea) return true;

        HttpSession session = request.getSession(false);
        if (session == null) {
            response.sendRedirect(ctx + "/auth/login");
            return false;
        }

        Object obj = session.getAttribute("loggedInUser");
        if (!(obj instanceof User)) {
            response.sendRedirect(ctx + "/auth/login");
            return false;
        }

        if (adminArea) {
            User u = (User) obj;
            if (u.getRole() == null || !"ADMIN".equalsIgnoreCase(u.getRole())) {
                response.sendRedirect(ctx + "/auth/login");
                return false;
            }
        }

        return true;
    }
}