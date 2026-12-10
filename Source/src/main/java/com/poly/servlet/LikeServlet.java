package com.poly.servlet;

import com.poly.dao.FavoriteDAO;
import com.poly.entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * Servlet xử lý Like / Unlike truyền thống (khi không dùng Ajax hoặc làm fallback).
 */
@WebServlet({"/like", "/unlike"})
public class LikeServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private final FavoriteDAO favoriteDAO = new FavoriteDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        User currentUser = (User) req.getSession().getAttribute("user");
        String videoId = req.getParameter("id");
        String path = req.getServletPath();

        if (videoId != null && !videoId.isBlank()) {
            if ("/unlike".equals(path)) {
                favoriteDAO.unlike(currentUser.getId(), videoId.trim());
            } else {
                favoriteDAO.like(currentUser.getId(), videoId.trim());
            }
        }

        String referer = req.getHeader("Referer");
        if ("/unlike".equals(path) && (referer == null || referer.contains("/favorites"))) {
            resp.sendRedirect(req.getContextPath() + "/favorites");
        } else if (referer != null && !referer.isBlank()) {
            resp.sendRedirect(referer);
        } else {
            resp.sendRedirect(req.getContextPath() + "/home");
        }
    }
}
