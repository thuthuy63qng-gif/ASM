package com.poly.servlet.admin;

import com.poly.dao.FavoriteDAO;
import com.poly.dao.UserDAO;
import com.poly.entity.User;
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
 * Trang quản lý Người sử dụng dành cho Admin (Xem, Tìm kiếm, Cập nhật, Xóa + phân trang 10 user/trang).
 */
@WebServlet("/admin/users")
public class AdminUserServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private static final int PAGE_SIZE = 10;
    private final UserDAO userDAO = new UserDAO();
    private final FavoriteDAO favoriteDAO = new FavoriteDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        String id = req.getParameter("id");

        User formUser = new User();
        boolean editMode = false;
        String activeTab = req.getParameter("tab");

        if ("edit".equals(action) && !XValidate.isBlank(id)) {
            User found = userDAO.findById(id.trim());
            if (found != null) {
                formUser = found;
                editMode = true;
                activeTab = "edition";
            }
        } else if (req.getParameter("page") != null || req.getParameter("keyword") != null) {
            activeTab = "list";
        }

        if (XValidate.isBlank(activeTab)) {
            activeTab = "list";
        }

        loadListAndForward(req, resp, formUser, editMode, activeTab);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        User formUser = readForm(req);
        boolean editMode = "true".equals(req.getParameter("editMode"));
        String activeTab = "edition";

        if ("update".equals(action)) {
            editMode = true;
            User currentAdmin = (User) req.getSession().getAttribute("user");
            if (XValidate.isBlank(formUser.getId())) {
                req.setAttribute("error", "Vui lòng chọn người dùng từ danh sách trước khi cập nhật!");
                editMode = false;
            } else if (!XValidate.isValidPassword(formUser.getPassword())) {
                req.setAttribute("error", "Mật khẩu phải có ít nhất 4 ký tự!");
            } else if (XValidate.isBlank(formUser.getFullname())) {
                req.setAttribute("error", "Họ và tên không được để trống!");
            } else if (!XValidate.isValidEmail(formUser.getEmail())) {
                req.setAttribute("error", "Email không đúng định dạng!");
            } else if (currentAdmin != null && currentAdmin.getId().equals(formUser.getId()) && !formUser.isAdmin()) {
                formUser.setAdmin(true);
                req.setAttribute("error", "Không thể tự hạ quyền quản trị của tài khoản đang đăng nhập!");
            } else {
                User existingUser = userDAO.findById(formUser.getId());
                User existingByEmail = userDAO.findByEmail(formUser.getEmail());
                if (existingUser == null) {
                    req.setAttribute("error", "Tài khoản không tồn tại hoặc đã bị xóa!");
                    editMode = false;
                } else if (existingByEmail != null && !existingByEmail.getId().equals(formUser.getId())) {
                    req.setAttribute("error", "Email này đã thuộc về tài khoản khác!");
                } else {
                    formUser = userDAO.update(formUser);
                    if (currentAdmin != null && currentAdmin.getId().equals(formUser.getId())) {
                        req.getSession().setAttribute("user", formUser);
                    }
                    req.setAttribute("message", "Cập nhật người dùng '" + formUser.getId() + "' thành công!");
                }
            }
        } else if ("delete".equals(action)) {
            User currentAdmin = (User) req.getSession().getAttribute("user");
            if (XValidate.isBlank(formUser.getId())) {
                req.setAttribute("error", "Vui lòng chọn người dùng cần xóa!");
            } else if (currentAdmin.getId().equals(formUser.getId())) {
                req.setAttribute("error", "Không thể tự xóa tài khoản quản trị đang đăng nhập!");
                editMode = true;
            } else {
                userDAO.deleteById(formUser.getId());
                req.setAttribute("message", "Đã xóa người dùng '" + formUser.getId() + "'!");
                formUser = new User();
                editMode = false;
            }
        } else {
            formUser = new User();
            editMode = false;
        }

        loadListAndForward(req, resp, formUser, editMode, activeTab);
    }

    private User readForm(HttpServletRequest req) {
        User u = new User();
        u.setId(req.getParameter("id") != null ? req.getParameter("id").trim() : "");
        u.setPassword(req.getParameter("password") != null ? req.getParameter("password") : "");
        u.setFullname(req.getParameter("fullname") != null ? req.getParameter("fullname").trim() : "");
        u.setEmail(req.getParameter("email") != null ? req.getParameter("email").trim() : "");
        u.setAdmin("true".equals(req.getParameter("admin")));
        return u;
    }

    private void loadListAndForward(HttpServletRequest req, HttpServletResponse resp,
                                    User formUser, boolean editMode, String activeTab)
            throws ServletException, IOException {
        String keyword = req.getParameter("keyword");
        long totalUsers = userDAO.countAll(keyword);
        int totalPages = Math.max(1, (int) Math.ceil((double) totalUsers / PAGE_SIZE));

        int page = 1;
        try {
            page = Integer.parseInt(req.getParameter("page"));
        } catch (Exception ignored) {
            page = 1;
        }
        page = Math.max(1, Math.min(page, totalPages));

        List<User> users = userDAO.findByPage(page, PAGE_SIZE, keyword);
        Map<String, Long> userFavoriteCounts = favoriteDAO.countFavoritesByUserMap();

        req.setAttribute("activeMenu", "users");
        req.setAttribute("formUser", formUser);
        req.setAttribute("editMode", editMode);
        req.setAttribute("activeTab", activeTab);
        req.setAttribute("users", users);
        req.setAttribute("userFavoriteCounts", userFavoriteCounts);
        req.setAttribute("keyword", keyword != null ? keyword.trim() : "");
        req.setAttribute("currentPage", page);
        req.setAttribute("totalPages", totalPages);
        req.setAttribute("totalUsers", totalUsers);
        req.setAttribute("pageTitle", "Quản lý Người sử dụng - Quản trị OE");
        req.setAttribute("pageView", "/views/admin/users.jsp");
        req.getRequestDispatcher("/views/admin/layout.jsp").forward(req, resp);
    }
}
