package com.poly.servlet.admin;

import com.poly.dao.FavoriteDAO;
import com.poly.dao.ShareDAO;
import com.poly.dao.UserDAO;
import com.poly.dao.VideoDAO;
import com.poly.entity.Favorite;
import com.poly.entity.FavoriteReport;
import com.poly.entity.Share;
import com.poly.entity.Video;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

/**
 * Trang Báo cáo - Thống kê dành cho Admin:
 * 1. Thống kê số người yêu thích của từng tiểu phẩm (Favorites)
 * 2. Lọc người yêu thích theo tiểu phẩm hoặc xem tất cả (Favorite Users)
 * 3. Lọc người gửi & người nhận theo tiểu phẩm đã chia sẻ hoặc xem tất cả (Shared Friends)
 */
@WebServlet("/admin/reports")
public class AdminReportServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private final FavoriteDAO favoriteDAO = new FavoriteDAO();
    private final ShareDAO shareDAO = new ShareDAO();
    private final VideoDAO videoDAO = new VideoDAO();
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String tab = req.getParameter("tab");
        if (tab == null || tab.isBlank()) {
            tab = "favorites";
        }

        // Tab 1: Thống kê tổng hợp Favorites
        List<FavoriteReport> favoriteReports = favoriteDAO.getFavoriteReport();

        // Tab 2: Lọc người yêu thích theo tiểu phẩm (mặc định hiển thị tất cả lượt thích mới nhất)
        List<Video> favoriteVideos = favoriteDAO.findVideosWithFavorites();
        String favVideoId = req.getParameter("favVideoId");
        if (favVideoId == null || favVideoId.isBlank()) {
            favVideoId = "ALL";
        }
        List<Favorite> favoriteUsers = "ALL".equals(favVideoId)
                ? favoriteDAO.findAllFavorites()
                : favoriteDAO.findFavoritesByVideoId(favVideoId);

        // Tab 3: Lọc người gửi & người nhận theo tiểu phẩm chia sẻ (mặc định hiển thị tất cả)
        List<Video> sharedVideos = shareDAO.findVideosWithShares();
        String shareVideoId = req.getParameter("shareVideoId");
        if (shareVideoId == null || shareVideoId.isBlank()) {
            shareVideoId = "ALL";
        }
        List<Share> sharedFriends = "ALL".equals(shareVideoId)
                ? shareDAO.findAllShares()
                : shareDAO.findSharesByVideoId(shareVideoId);

        req.setAttribute("activeMenu", "reports");
        req.setAttribute("activeTab", tab);
        req.setAttribute("totalVideos", videoDAO.countAll());
        req.setAttribute("totalUsers", userDAO.countAll());
        req.setAttribute("totalFavorites", favoriteDAO.countAll());
        req.setAttribute("totalShares", shareDAO.countAll());
        req.setAttribute("favoriteReports", favoriteReports);
        req.setAttribute("favoriteVideos", favoriteVideos);
        req.setAttribute("favVideoId", favVideoId);
        req.setAttribute("favoriteUsers", favoriteUsers);
        req.setAttribute("sharedVideos", sharedVideos);
        req.setAttribute("shareVideoId", shareVideoId);
        req.setAttribute("sharedFriends", sharedFriends);
        req.setAttribute("pageTitle", "Báo cáo & Thống kê - Quản trị OE");
        req.setAttribute("pageView", "/views/admin/reports.jsp");
        req.getRequestDispatcher("/views/admin/layout.jsp").forward(req, resp);
    }
}
