package com.poly.servlet;

import com.poly.dao.UserDAO;
import com.poly.entity.User;
import com.poly.filter.AuthFilter;
import com.poly.util.XCookie;
import com.poly.util.XMail;
import com.poly.util.XValidate;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

/**
 * Servlet quản lý toàn bộ luồng tài khoản khách hàng:
 * Đăng nhập, Đăng ký, Quên mật khẩu, Đổi mật khẩu, Cập nhật hồ sơ, Đăng xuất.
 */
@WebServlet({"/login", "/register", "/forgot-password", "/change-password", "/edit-profile", "/logoff"})
public class AccountServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private static final String COOKIE_USER = "oeRememberUser";
    private static final String COOKIE_PASS = "oeRememberPass";

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String path = req.getServletPath();
        switch (path) {
            case "/login" -> {
                String paramUser = req.getParameter("username");
                if (!XValidate.isBlank(paramUser)) {
                    req.setAttribute("username", paramUser.trim());
                    req.setAttribute("password", "");
                    req.setAttribute("remember", false);
                } else {
                    String savedUser = XCookie.get(req, COOKIE_USER);
                    String savedPass = XCookie.get(req, COOKIE_PASS);
                    req.setAttribute("username", savedUser != null ? savedUser : "");
                    req.setAttribute("password", savedPass != null ? savedPass : "");
                    req.setAttribute("remember", savedUser != null);
                }
                if ("required".equals(req.getParameter("message"))) {
                    req.setAttribute("warning", "Vui lòng đăng nhập để sử dụng chức năng này!");
                }
                forward(req, resp, "Đăng nhập", "/views/user/login.jsp");
            }
            case "/register" -> forward(req, resp, "Đăng ký tài khoản", "/views/user/register.jsp");
            case "/forgot-password" -> forward(req, resp, "Quên mật khẩu", "/views/user/forgot-password.jsp");
            case "/change-password" -> forward(req, resp, "Đổi mật khẩu", "/views/user/change-password.jsp");
            case "/edit-profile" -> {
                User currentUser = (User) req.getSession().getAttribute("user");
                req.setAttribute("formUser", currentUser);
                forward(req, resp, "Cập nhật tài khoản", "/views/user/edit-profile.jsp");
            }
            case "/logoff" -> {
                req.getSession().invalidate();
                resp.sendRedirect(req.getContextPath() + "/home");
            }
            default -> resp.sendRedirect(req.getContextPath() + "/home");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String path = req.getServletPath();
        switch (path) {
            case "/login" -> handleLogin(req, resp);
            case "/register" -> handleRegister(req, resp);
            case "/forgot-password" -> handleForgotPassword(req, resp);
            case "/change-password" -> handleChangePassword(req, resp);
            case "/edit-profile" -> handleEditProfile(req, resp);
            default -> resp.sendRedirect(req.getContextPath() + "/home");
        }
    }

    private void handleLogin(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        boolean remember = req.getParameter("remember") != null;

        req.setAttribute("username", username);
        req.setAttribute("remember", remember);

        if (XValidate.isBlank(username) || XValidate.isBlank(password)) {
            req.setAttribute("error", "Vui lòng nhập đầy đủ Tên đăng nhập và Mật khẩu!");
            forward(req, resp, "Đăng nhập", "/views/user/login.jsp");
            return;
        }

        User user = userDAO.findById(username.trim());
        if (user == null || !user.getPassword().equals(password)) {
            req.setAttribute("error", "Tên đăng nhập hoặc mật khẩu không chính xác!");
            forward(req, resp, "Đăng nhập", "/views/user/login.jsp");
            return;
        }

        HttpSession session = req.getSession();
        session.setAttribute("user", user);

        if (remember) {
            XCookie.add(resp, COOKIE_USER, user.getId(), 24 * 7);
            XCookie.add(resp, COOKIE_PASS, user.getPassword(), 24 * 7);
        } else {
            XCookie.remove(resp, COOKIE_USER);
            XCookie.remove(resp, COOKIE_PASS);
        }

        String securityUri = (String) session.getAttribute(AuthFilter.SECURITY_URI);
        if (securityUri != null) {
            session.removeAttribute(AuthFilter.SECURITY_URI);
            resp.sendRedirect(securityUri);
            return;
        }

        resp.sendRedirect(req.getContextPath() + "/home");
    }

    private void handleRegister(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String id = req.getParameter("id");
        String password = req.getParameter("password");
        String fullname = req.getParameter("fullname");
        String email = req.getParameter("email");

        req.setAttribute("id", id);
        req.setAttribute("fullname", fullname);
        req.setAttribute("email", email);

        if (!XValidate.isValidUsername(id)) {
            req.setAttribute("error", "Username từ 3-50 ký tự, chỉ gồm chữ, số và . _ -");
            forward(req, resp, "Đăng ký tài khoản", "/views/user/register.jsp");
            return;
        }
        if (!XValidate.isValidPassword(password)) {
            req.setAttribute("error", "Mật khẩu phải có ít nhất 4 ký tự!");
            forward(req, resp, "Đăng ký tài khoản", "/views/user/register.jsp");
            return;
        }
        if (XValidate.isBlank(fullname)) {
            req.setAttribute("error", "Họ và tên không được để trống!");
            forward(req, resp, "Đăng ký tài khoản", "/views/user/register.jsp");
            return;
        }
        if (!XValidate.isValidEmail(email)) {
            req.setAttribute("error", "Email không đúng định dạng!");
            forward(req, resp, "Đăng ký tài khoản", "/views/user/register.jsp");
            return;
        }

        if (userDAO.findById(id.trim()) != null) {
            req.setAttribute("error", "Tên đăng nhập đã tồn tại, vui lòng chọn tên khác!");
            forward(req, resp, "Đăng ký tài khoản", "/views/user/register.jsp");
            return;
        }
        if (userDAO.findByEmail(email.trim()) != null) {
            req.setAttribute("error", "Email này đã được sử dụng cho tài khoản khác!");
            forward(req, resp, "Đăng ký tài khoản", "/views/user/register.jsp");
            return;
        }

        User newUser = new User(id.trim(), password, email.trim(), fullname.trim(), false);
        userDAO.create(newUser);

        String subject = "Chào mừng " + newUser.getFullname() + " đến với Online Entertainment!";
        String body = "<div style='font-family:Arial,sans-serif'>"
                + "<h2>Đăng ký tài khoản thành công!</h2>"
                + "<p>Xin chào <b>" + newUser.getFullname() + "</b>,</p>"
                + "<p>Tài khoản của bạn (<b>" + newUser.getId() + "</b>) đã được tạo thành công trên hệ thống Online Entertainment.</p>"
                + "<p>Chúc bạn có những phút giây giải trí vui vẻ!</p>"
                + "</div>";
        XMail.send(newUser.getEmail(), subject, body);

        req.setAttribute("message", "Đăng ký thành công! Email chào mừng đã được gửi tới " + newUser.getEmail() + ".");
        req.setAttribute("registeredUsername", newUser.getId());
        req.setAttribute("id", "");
        req.setAttribute("fullname", "");
        req.setAttribute("email", "");
        forward(req, resp, "Đăng ký tài khoản", "/views/user/register.jsp");
    }

    private void handleForgotPassword(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String id = req.getParameter("id");
        String email = req.getParameter("email");

        req.setAttribute("id", id);
        req.setAttribute("email", email);

        if (XValidate.isBlank(id) || !XValidate.isValidEmail(email)) {
            req.setAttribute("error", "Vui lòng nhập Username và Email hợp lệ!");
            forward(req, resp, "Quên mật khẩu", "/views/user/forgot-password.jsp");
            return;
        }

        User user = userDAO.findById(id.trim());
        if (user == null || !user.getEmail().equalsIgnoreCase(email.trim())) {
            req.setAttribute("error", "Username hoặc Email không khớp với thông tin đã đăng ký!");
            forward(req, resp, "Quên mật khẩu", "/views/user/forgot-password.jsp");
            return;
        }

        String subject = "Khôi phục mật khẩu - Online Entertainment";
        String body = "<div style='font-family:Arial,sans-serif'>"
                + "<h3>Yêu cầu lấy lại mật khẩu</h3>"
                + "<p>Xin chào <b>" + user.getFullname() + "</b>,</p>"
                + "<p>Mật khẩu hiện tại của tài khoản <b>" + user.getId() + "</b> là: "
                + "<span style='font-size:18px;color:#ea580c;font-weight:bold'>" + user.getPassword() + "</span></p>"
                + "<p>Vui lòng đăng nhập và đổi mật khẩu để đảm bảo an toàn.</p>"
                + "</div>";

        boolean sent = XMail.send(user.getEmail(), subject, body);
        if (sent) {
            req.setAttribute("message", "Mật khẩu đã được gửi qua email " + user.getEmail()
                    + (XMail.isSmtpConfigured() ? "!" : " (Demo Mode: xem mật khẩu trong Console Tomcat)."));
        } else {
            req.setAttribute("error", "Không thể gửi email khôi phục mật khẩu!");
        }
        forward(req, resp, "Quên mật khẩu", "/views/user/forgot-password.jsp");
    }

    private void handleChangePassword(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        User sessionUser = (User) req.getSession().getAttribute("user");
        String currentPassword = req.getParameter("currentPassword");
        String newPassword = req.getParameter("newPassword");
        String confirmPassword = req.getParameter("confirmPassword");

        if (XValidate.isBlank(currentPassword) || XValidate.isBlank(newPassword) || XValidate.isBlank(confirmPassword)) {
            req.setAttribute("error", "Vui lòng nhập đầy đủ các trường mật khẩu!");
            forward(req, resp, "Đổi mật khẩu", "/views/user/change-password.jsp");
            return;
        }
        if (!sessionUser.getPassword().equals(currentPassword)) {
            req.setAttribute("error", "Mật khẩu hiện tại không chính xác!");
            forward(req, resp, "Đổi mật khẩu", "/views/user/change-password.jsp");
            return;
        }
        if (!XValidate.isValidPassword(newPassword)) {
            req.setAttribute("error", "Mật khẩu mới phải có ít nhất 4 ký tự!");
            forward(req, resp, "Đổi mật khẩu", "/views/user/change-password.jsp");
            return;
        }
        if (!newPassword.equals(confirmPassword)) {
            req.setAttribute("error", "Xác nhận mật khẩu mới không trùng khớp!");
            forward(req, resp, "Đổi mật khẩu", "/views/user/change-password.jsp");
            return;
        }

        sessionUser.setPassword(newPassword);
        User updated = userDAO.update(sessionUser);
        req.getSession().setAttribute("user", updated);

        req.setAttribute("message", "Đổi mật khẩu thành công!");
        forward(req, resp, "Đổi mật khẩu", "/views/user/change-password.jsp");
    }

    private void handleEditProfile(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        User sessionUser = (User) req.getSession().getAttribute("user");
        String password = req.getParameter("password");
        String fullname = req.getParameter("fullname");
        String email = req.getParameter("email");

        User preview = new User(sessionUser.getId(), password, email, fullname, sessionUser.isAdmin());
        req.setAttribute("formUser", preview);

        if (!XValidate.isValidPassword(password)) {
            req.setAttribute("error", "Mật khẩu phải có ít nhất 4 ký tự!");
            forward(req, resp, "Cập nhật tài khoản", "/views/user/edit-profile.jsp");
            return;
        }
        if (XValidate.isBlank(fullname)) {
            req.setAttribute("error", "Họ và tên không được để trống!");
            forward(req, resp, "Cập nhật tài khoản", "/views/user/edit-profile.jsp");
            return;
        }
        if (!XValidate.isValidEmail(email)) {
            req.setAttribute("error", "Email không hợp lệ!");
            forward(req, resp, "Cập nhật tài khoản", "/views/user/edit-profile.jsp");
            return;
        }

        User existingEmail = userDAO.findByEmail(email.trim());
        if (existingEmail != null && !existingEmail.getId().equals(sessionUser.getId())) {
            req.setAttribute("error", "Email này đã thuộc về tài khoản khác!");
            forward(req, resp, "Cập nhật tài khoản", "/views/user/edit-profile.jsp");
            return;
        }

        sessionUser.setPassword(password);
        sessionUser.setFullname(fullname.trim());
        sessionUser.setEmail(email.trim());
        User updated = userDAO.update(sessionUser);
        req.getSession().setAttribute("user", updated);
        req.setAttribute("formUser", updated);
        req.setAttribute("message", "Cập nhật thông tin tài khoản thành công!");
        forward(req, resp, "Cập nhật tài khoản", "/views/user/edit-profile.jsp");
    }

    private void forward(HttpServletRequest req, HttpServletResponse resp, String title, String view)
            throws ServletException, IOException {
        req.setAttribute("pageTitle", title + " - Online Entertainment");
        req.setAttribute("pageView", view);
        req.getRequestDispatcher("/views/layout.jsp").forward(req, resp);
    }
}
