package com.poly.servlet;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.poly.dao.FavoriteDAO;
import com.poly.entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.LinkedHashMap;
import java.util.Map;

/**
 * API JSON + Ajax cho thao tác Like / Unlike (sử dụng thư viện Jackson).
 */
@WebServlet("/api/like")
public class LikeApiServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private final FavoriteDAO favoriteDAO = new FavoriteDAO();
    private final ObjectMapper mapper = new ObjectMapper();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        resp.setContentType("application/json; charset=UTF-8");
        User currentUser = (User) req.getSession().getAttribute("user");
        String videoId = req.getParameter("id");

        Map<String, Object> result = new LinkedHashMap<>();
        if (videoId == null || videoId.trim().isEmpty()) {
            resp.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            result.put("success", false);
            result.put("message", "Thiếu mã tiểu phẩm (videoId).");
            mapper.writeValue(resp.getWriter(), result);
            return;
        }

        try {
            String trimmedId = videoId.trim();
            boolean liked = favoriteDAO.toggleLike(currentUser.getId(), trimmedId);
            long favoriteCount = favoriteDAO.countByVideoId(trimmedId);
            result.put("success", true);
            result.put("liked", liked);
            result.put("videoId", trimmedId);
            result.put("favoriteCount", favoriteCount);
            result.put("message", liked ? "Đã thêm vào danh sách yêu thích!" : "Đã bỏ khỏi danh sách yêu thích!");
            mapper.writeValue(resp.getWriter(), result);
        } catch (Exception e) {
            resp.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            result.put("success", false);
            result.put("message", e.getMessage());
            mapper.writeValue(resp.getWriter(), result);
        }
    }
}
