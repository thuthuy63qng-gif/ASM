package com.poly.servlet;

import com.poly.dao.FavoriteDAO;
import com.poly.dao.VideoDAO;
import com.poly.entity.User;
import com.poly.entity.Video;
import com.poly.util.XCookie;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/**
 * Trang chi tiết tiểu phẩm: Nhúng video YouTube, tăng lượt xem,
 * ghi nhận tiểu phẩm đã xem vào Cookie và hiển thị danh sách đã xem.
 */
@WebServlet("/detail")
public class DetailServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private static final String WATCHED_COOKIE = "watchedVideos";
    private static final int MAX_WATCHED_ITEMS = 8;

    private final VideoDAO videoDAO = new VideoDAO();
    private final FavoriteDAO favoriteDAO = new FavoriteDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String id = req.getParameter("id");
        if (id == null || id.trim().isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/home");
            return;
        }
        id = id.trim();

        Video video = videoDAO.findById(id);
        if (video == null || !video.isActive()) {
            resp.sendRedirect(req.getContextPath() + "/home");
            return;
        }

        // Tăng số lượt xem và tải lại thông tin mới nhất
        videoDAO.incrementViews(id);
        video = videoDAO.findById(id);

        // Cập nhật Cookie lưu các tiểu phẩm đã xem
        List<String> watchedIds = updateWatchedCookie(req, resp, id);
        List<String> sidebarIds = new ArrayList<>(watchedIds);
        sidebarIds.remove(id); // Hiển thị các tiểu phẩm đã xem khác ở cột bên phải
        List<Video> watchedVideos = videoDAO.findByIdsPreserveOrder(sidebarIds);

        User currentUser = (User) req.getSession().getAttribute("user");
        boolean isLiked = currentUser != null && favoriteDAO.findByUserAndVideo(currentUser.getId(), id) != null;
        long favoriteCount = favoriteDAO.countByVideoId(id);

        req.setAttribute("video", video);
        req.setAttribute("watchedVideos", watchedVideos);
        req.setAttribute("isLiked", isLiked);
        req.setAttribute("favoriteCount", favoriteCount);
        req.setAttribute("pageTitle", video.getTitle() + " - Online Entertainment");
        req.setAttribute("pageView", "/views/user/detail.jsp");
        req.getRequestDispatcher("/views/layout.jsp").forward(req, resp);
    }

    private List<String> updateWatchedCookie(HttpServletRequest req, HttpServletResponse resp, String currentId) {
        String raw = XCookie.get(req, WATCHED_COOKIE);
        List<String> ids = new ArrayList<>();
        if (raw != null && !raw.isBlank()) {
            Arrays.stream(raw.split("\\|"))
                    .map(String::trim)
                    .filter(s -> !s.isEmpty() && !s.equals(currentId))
                    .forEach(ids::add);
        }
        ids.add(0, currentId);
        if (ids.size() > MAX_WATCHED_ITEMS) {
            ids = new ArrayList<>(ids.subList(0, MAX_WATCHED_ITEMS));
        }
        XCookie.add(resp, WATCHED_COOKIE, String.join("|", ids), 24 * 30);
        return ids;
    }
}
