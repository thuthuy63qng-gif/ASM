package com.poly.servlet;

import com.poly.dao.FavoriteDAO;
import com.poly.entity.Favorite;
import com.poly.entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

/**
 * Trang yêu thích của khách hàng: Hiển thị tất cả tiểu phẩm đã Like.
 */
@WebServlet("/favorites")
public class FavoritesServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private final FavoriteDAO favoriteDAO = new FavoriteDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        User currentUser = (User) req.getSession().getAttribute("user");
        List<Favorite> favorites = favoriteDAO.findByUserId(currentUser.getId());

        req.setAttribute("activeNav", "favorites");
        req.setAttribute("favorites", favorites);
        req.setAttribute("pageTitle", "Video yêu thích - Online Entertainment");
        req.setAttribute("pageView", "/views/user/favorites.jsp");
        req.getRequestDispatcher("/views/layout.jsp").forward(req, resp);
    }
}
