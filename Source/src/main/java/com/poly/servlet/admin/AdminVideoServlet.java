package com.poly.servlet.admin;

import com.poly.dao.FavoriteDAO;
import com.poly.dao.VideoDAO;
import com.poly.entity.Video;
import com.poly.util.XValidate;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import java.util.Map;

/**
 * Trang quản lý Video dành cho Admin (CRUD + tìm kiếm + phân trang 10 tiểu phẩm/trang).
 */
@WebServlet("/admin/videos")
public class AdminVideoServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private static final int PAGE_SIZE = 10;
    private final VideoDAO videoDAO = new VideoDAO();
    private final FavoriteDAO favoriteDAO = new FavoriteDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        String id = req.getParameter("id");

        Video formVideo = new Video();
        formVideo.setActive(true);
        boolean editMode = false;
        String activeTab = req.getParameter("tab");

        if ("edit".equals(action) && !XValidate.isBlank(id)) {
            Video found = videoDAO.findById(id.trim());
            if (found != null) {
                formVideo = found;
                editMode = true;
                activeTab = "edition";
            }
        } else if (req.getParameter("page") != null || req.getParameter("keyword") != null) {
            activeTab = "list";
        }

        if (XValidate.isBlank(activeTab)) {
            activeTab = "edition";
        }

        loadListAndForward(req, resp, formVideo, editMode, activeTab);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) {
            action = "reset";
        }

        Video formVideo = readForm(req);
        boolean editMode = "true".equals(req.getParameter("editMode"));
        String activeTab = "edition";

        switch (action) {
            case "create" -> {
                String extractedId = XValidate.extractYoutubeId(formVideo.getId());
                if (extractedId == null) {
                    req.setAttribute("error", "YouTube ID không hợp lệ (ví dụ: Ytet_bPiRCU hoặc link YouTube)!");
                } else {
                    formVideo.setId(extractedId);
                    if (XValidate.isBlank(formVideo.getTitle())) {
                        req.setAttribute("error", "Tiêu đề tiểu phẩm không được để trống!");
                    } else if (formVideo.getViews() < 0) {
                        req.setAttribute("error", "Số lượt xem không được âm!");
                    } else if (videoDAO.findById(extractedId) != null) {
                        req.setAttribute("error", "YouTube ID '" + extractedId + "' đã tồn tại!");
                    } else {
                        if (XValidate.isBlank(formVideo.getPoster())) {
                            formVideo.setPoster("https://img.youtube.com/vi/" + extractedId + "/hqdefault.jpg");
                        }
                        videoDAO.create(formVideo);
                        req.setAttribute("message", "Thêm mới tiểu phẩm thành công!");
                        formVideo = new Video();
                        formVideo.setActive(true);
                        editMode = false;
                    }
                }
            }
            case "update" -> {
                editMode = true;
                if (XValidate.isBlank(formVideo.getId())) {
                    req.setAttribute("error", "Không xác định được YouTube ID cần cập nhật!");
                } else if (XValidate.isBlank(formVideo.getTitle())) {
                    req.setAttribute("error", "Tiêu đề tiểu phẩm không được để trống!");
                } else if (formVideo.getViews() < 0) {
                    req.setAttribute("error", "Số lượt xem không được âm!");
                } else {
                    Video existing = videoDAO.findById(formVideo.getId());
                    if (existing == null) {
                        req.setAttribute("error", "Tiểu phẩm không tồn tại!");
                        editMode = false;
                    } else {
                        if (XValidate.isBlank(formVideo.getPoster())) {
                            formVideo.setPoster("https://img.youtube.com/vi/" + formVideo.getId() + "/hqdefault.jpg");
                        }
                        formVideo = videoDAO.update(formVideo);
                        req.setAttribute("message", "Cập nhật tiểu phẩm thành công!");
                    }
                }
            }
            case "delete" -> {
                if (XValidate.isBlank(formVideo.getId())) {
                    req.setAttribute("error", "Vui lòng chọn tiểu phẩm cần xóa!");
                } else {
                    videoDAO.deleteById(formVideo.getId());
                    req.setAttribute("message", "Đã xóa tiểu phẩm '" + formVideo.getId() + "'!");
                    formVideo = new Video();
                    formVideo.setActive(true);
                    editMode = false;
                }
            }
            default -> {
                formVideo = new Video();
                formVideo.setActive(true);
                editMode = false;
            }
        }

        loadListAndForward(req, resp, formVideo, editMode, activeTab);
    }

    private Video readForm(HttpServletRequest req) {
        Video v = new Video();
        String rawId = req.getParameter("id");
        v.setId(rawId != null ? rawId.trim() : "");
        v.setTitle(req.getParameter("title") != null ? req.getParameter("title").trim() : "");
        v.setPoster(req.getParameter("poster") != null ? req.getParameter("poster").trim() : "");
        v.setDescription(req.getParameter("description") != null ? req.getParameter("description").trim() : "");
        v.setActive("true".equals(req.getParameter("active")));
        try {
            v.setViews(Integer.parseInt(req.getParameter("views")));
        } catch (Exception e) {
            v.setViews(0);
        }
        return v;
    }

    private void loadListAndForward(HttpServletRequest req, HttpServletResponse resp,
                                    Video formVideo, boolean editMode, String activeTab)
            throws ServletException, IOException {
        String keyword = req.getParameter("keyword");
        long totalVideos = videoDAO.countAll(keyword);
        int totalPages = Math.max(1, (int) Math.ceil((double) totalVideos / PAGE_SIZE));

        int page = 1;
        try {
            page = Integer.parseInt(req.getParameter("page"));
        } catch (Exception ignored) {
            page = 1;
        }
        page = Math.max(1, Math.min(page, totalPages));

        List<Video> videos = videoDAO.findByPage(page, PAGE_SIZE, keyword);
        Map<String, Long> videoFavoriteCounts = favoriteDAO.countFavoritesByVideoMap();

        req.setAttribute("activeMenu", "videos");
        req.setAttribute("formVideo", formVideo);
        req.setAttribute("editMode", editMode);
        req.setAttribute("activeTab", activeTab);
        req.setAttribute("videos", videos);
        req.setAttribute("videoFavoriteCounts", videoFavoriteCounts);
        req.setAttribute("keyword", keyword != null ? keyword.trim() : "");
        req.setAttribute("currentPage", page);
        req.setAttribute("totalPages", totalPages);
        req.setAttribute("totalVideos", totalVideos);
        req.setAttribute("pageTitle", "Quản lý Video - Quản trị OE");
        req.setAttribute("pageView", "/views/admin/videos.jsp");
        req.getRequestDispatcher("/views/admin/layout.jsp").forward(req, resp);
    }
}
