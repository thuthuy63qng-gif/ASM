package com.poly.servlet.admin;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.poly.dao.FavoriteDAO;
import com.poly.entity.FavoriteReport;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

/**
 * API JSON trả về dữ liệu thống kê lượt yêu thích cho biểu đồ / Ajax Admin.
 */
@WebServlet("/admin/api/reports")
public class ReportApiServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private final FavoriteDAO favoriteDAO = new FavoriteDAO();
    private final ObjectMapper mapper = new ObjectMapper();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        resp.setContentType("application/json; charset=UTF-8");
        List<FavoriteReport> reports = favoriteDAO.getFavoriteReport();
        mapper.writeValue(resp.getWriter(), reports);
    }
}
