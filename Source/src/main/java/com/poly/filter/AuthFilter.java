package com.poly.filter;

import com.poly.entity.User;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

/**
 * Filter bảo mật: kiểm tra đăng nhập (Session) và phân quyền Admin cho các route được bảo vệ.
 */
@WebFilter(urlPatterns = {
    "/favorites",
    "/like",
    "/unlike",
    "/share",
    "/change-password",
    "/edit-profile",
    "/logoff",
    "/api/like",
    "/admin/*"
})
public class AuthFilter implements Filter {

    public static final String SECURITY_URI = "securityUri";

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;
        HttpSession session = req.getSession();

        User user = (User) session.getAttribute("user");
        String uri = req.getRequestURI();
        String contextPath = req.getContextPath();
        String relativePath = uri.substring(contextPath.length());

        if (user == null) {
            if (isAjaxRequest(req)) {
                resp.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
                resp.setContentType("application/json; charset=UTF-8");
                resp.getWriter().write("{\"success\":false,\"authenticated\":false,\"message\":\"Vui lòng đăng nhập để thực hiện thao tác này!\",\"loginUrl\":\"" + contextPath + "/login\"}");
                return;
            }

            String query = req.getQueryString();
            String fullTarget = uri + (query != null ? "?" + query : "");
            session.setAttribute(SECURITY_URI, fullTarget);
            resp.sendRedirect(contextPath + "/login?message=required");
            return;
        }

        if (relativePath.startsWith("/admin") && !user.isAdmin()) {
            if (isAjaxRequest(req)) {
                resp.setStatus(HttpServletResponse.SC_FORBIDDEN);
                resp.setContentType("application/json; charset=UTF-8");
                resp.getWriter().write("{\"success\":false,\"message\":\"Bạn không có quyền quản trị!\"}");
                return;
            }
            resp.sendRedirect(contextPath + "/home?error=forbidden");
            return;
        }

        chain.doFilter(request, response);
    }

    private boolean isAjaxRequest(HttpServletRequest req) {
        String requestedWith = req.getHeader("X-Requested-With");
        String uri = req.getRequestURI();
        return "XMLHttpRequest".equalsIgnoreCase(requestedWith) || uri.contains("/api/");
    }
}
