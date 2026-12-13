package com.poly.servlet;

import com.poly.dao.ShareDAO;
import com.poly.dao.VideoDAO;
import com.poly.entity.Share;
import com.poly.entity.User;
import com.poly.entity.Video;
import com.poly.util.XMail;
import com.poly.util.XValidate;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Date;
import java.util.List;

/**
 * Trang chia sẻ tiểu phẩm qua Email đến một hoặc nhiều người bạn.
 */
@WebServlet("/share")
public class ShareServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private final VideoDAO videoDAO = new VideoDAO();
    private final ShareDAO shareDAO = new ShareDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String id = req.getParameter("id");
        if (XValidate.isBlank(id)) {
            resp.sendRedirect(req.getContextPath() + "/home");
            return;
        }
        Video video = videoDAO.findById(id.trim());
        if (video == null || !video.isActive()) {
            resp.sendRedirect(req.getContextPath() + "/home");
            return;
        }
        req.setAttribute("video", video);
        req.setAttribute("pageTitle", "Chia sẻ tiểu phẩm - Online Entertainment");
        req.setAttribute("pageView", "/views/user/share.jsp");
        req.getRequestDispatcher("/views/layout.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String videoId = req.getParameter("videoId");
        String rawEmails = req.getParameter("emails");

        Video video = XValidate.isBlank(videoId) ? null : videoDAO.findById(videoId.trim());
        if (video == null || !video.isActive()) {
            resp.sendRedirect(req.getContextPath() + "/home");
            return;
        }

        List<String> validEmails = XValidate.parseAndValidateEmails(rawEmails);
        if (validEmails == null || validEmails.isEmpty()) {
            req.setAttribute("video", video);
            req.setAttribute("emails", rawEmails);
            req.setAttribute("error", "Vui lòng nhập ít nhất 1 địa chỉ email hợp lệ (cách nhau bởi dấu phẩy hoặc chấm phẩy).");
            req.setAttribute("pageTitle", "Chia sẻ tiểu phẩm - Online Entertainment");
            req.setAttribute("pageView", "/views/user/share.jsp");
            req.getRequestDispatcher("/views/layout.jsp").forward(req, resp);
            return;
        }

        User sender = (User) req.getSession().getAttribute("user");
        String baseUrl = req.getScheme() + "://" + req.getServerName()
                + ((req.getServerPort() == 80 || req.getServerPort() == 443) ? "" : ":" + req.getServerPort())
                + req.getContextPath();
        String watchLink = baseUrl + "/detail?id=" + video.getId();

        String subject = sender.getFullname() + " đã chia sẻ tiểu phẩm \"" + video.getTitle() + "\" với bạn!";
        String htmlBody = "<div style='font-family:Arial,sans-serif;line-height:1.6'>"
                + "<h3>Xin chào!</h3>"
                + "<p><strong>" + sender.getFullname() + "</strong> muốn chia sẻ tiểu phẩm hài đặc sắc từ <b>Online Entertainment (OE)</b>:</p>"
                + "<p><b>Tiểu phẩm:</b> " + video.getTitle() + "</p>"
                + "<p><a href='" + watchLink + "' style='display:inline-block;padding:10px 18px;background:#f97316;color:#fff;text-decoration:none;border-radius:6px;'>Xem ngay tiểu phẩm</a></p>"
                + "<p>Hoặc truy cập trực tiếp liên kết: <a href='" + watchLink + "'>" + watchLink + "</a></p>"
                + "</div>";

        String joinedComma = String.join(", ", validEmails);
        boolean sent = XMail.send(joinedComma, subject, htmlBody);

        if (sent) {
            Share share = new Share(sender, video, String.join("; ", validEmails), new Date());
            shareDAO.create(share);
            String note = XMail.isSmtpConfigured()
                    ? "Đã gửi liên kết tiểu phẩm đến: " + joinedComma
                    : "Đã lưu lịch sử chia sẻ & ghi log email ra Console (Demo Mode vì chưa cấu hình mail.password): " + joinedComma;
            req.setAttribute("message", note);
        } else {
            req.setAttribute("error", "Không thể gửi email lúc này. Vui lòng kiểm tra cấu hình SMTP trong mail.properties!");
        }

        req.setAttribute("video", video);
        req.setAttribute("emails", "");
        req.setAttribute("pageTitle", "Chia sẻ tiểu phẩm - Online Entertainment");
        req.setAttribute("pageView", "/views/user/share.jsp");
        req.getRequestDispatcher("/views/layout.jsp").forward(req, resp);
    }
}
