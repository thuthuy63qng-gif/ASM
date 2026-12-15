package com.poly.servlet;

import com.poly.dao.FavoriteDAO;
import com.poly.dao.VideoDAO;
import com.poly.entity.User;
import com.poly.entity.Video;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.Collections;
import java.util.List;
import java.util.Set;

/**
 * Trang chủ: Hiển thị 6 tiểu phẩm sắp xếp giảm dần theo số lượt xem + phân trang.
 */
@WebServlet({"/home", "/index"})
public class HomeServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private static final int PAGE_SIZE = 6;
    private final VideoDAO videoDAO = new VideoDAO();
    private final FavoriteDAO favoriteDAO = new FavoriteDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String keyword = req.getParameter("keyword");
        long totalVideos = videoDAO.countActive(keyword);
        int totalPages = Math.max(1, (int) Math.ceil((double) totalVideos / PAGE_SIZE));

        int page = 1;
        String pageParam = req.getParameter("page");
        if (pageParam != null) {
            try {
                page = Integer.parseInt(pageParam);
            } catch (NumberFormatException ignored) {
                page = 1;
            }
        }
        page = Math.max(1, Math.min(page, totalPages));

        List<Video> videos = videoDAO.findActiveByViewsDesc(page, PAGE_SIZE, keyword);

        HttpSession session = req.getSession();
        User currentUser = (User) session.getAttribute("user");
        Object flashMessage = session.getAttribute("flashMessage");
        if (flashMessage != null) {
            req.setAttribute("message", flashMessage);
            session.removeAttribute("flashMessage");
        }
        Set<String> likedIds = currentUser != null
                ? favoriteDAO.findFavoriteVideoIdsByUser(currentUser.getId())
                : Collections.emptySet();

        if ("forbidden".equals(req.getParameter("error"))) {
            req.setAttribute("error", "Bạn không có quyền truy cập khu vực quản trị!");
        }

        req.setAttribute("activeNav", "home");
        req.setAttribute("videos", videos);
        req.setAttribute("likedIds", likedIds);
        req.setAttribute("currentPage", page);
        req.setAttribute("totalPages", totalPages);
        req.setAttribute("totalVideos", totalVideos);
        req.setAttribute("keyword", keyword != null ? keyword : "");
        req.setAttribute("pageTitle", "Trang chủ - Online Entertainment");
        req.setAttribute("pageView", "/views/user/home.jsp");
        req.getRequestDispatcher("/views/layout.jsp").forward(req, resp);
    }
}
