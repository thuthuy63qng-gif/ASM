package com.poly.util;

import jakarta.mail.*;
import jakarta.mail.internet.InternetAddress;
import jakarta.mail.internet.MimeMessage;
import java.io.InputStream;
import java.io.UnsupportedEncodingException;
import java.util.Properties;

/**
 * Tiện ích gửi Email HTML qua Jakarta Mail (đọc cấu hình từ mail.properties).
 * Nếu chưa cấu hình mật khẩu ứng dụng SMTP, tự động chuyển sang chế độ giả lập (ghi log console)
 * để sinh viên vẫn test được luồng đăng ký, quên mật khẩu và chia sẻ video.
 */
public final class XMail {

    private static final Properties MAIL_CONFIG = new Properties();

    static {
        try (InputStream is = XMail.class.getClassLoader().getResourceAsStream("mail.properties")) {
            if (is != null) {
                MAIL_CONFIG.load(is);
            }
        } catch (Exception e) {
            System.err.println("[XMail] Không thể đọc mail.properties: " + e.getMessage());
        }
    }

    private XMail() {}

    public static boolean isSmtpConfigured() {
        String user = MAIL_CONFIG.getProperty("mail.username", "").trim();
        String pass = MAIL_CONFIG.getProperty("mail.password", "").trim();
        return !user.isEmpty() && !user.equals("your-email@gmail.com") && !pass.isEmpty();
    }

    /**
     * Gửi email đến một hoặc nhiều người nhận (phân cách bằng dấu phẩy).
     * @return true nếu gửi thật hoặc chạy giả lập thành công; false nếu gửi SMTP gặp lỗi.
     */
    public static boolean send(String toEmails, String subject, String htmlBody) {
        if (!isSmtpConfigured()) {
            System.out.println("========== [XMail - DEMO MODE (Chưa cấu hình mail.password)] ==========");
            System.out.println("To     : " + toEmails);
            System.out.println("Subject: " + subject);
            System.out.println("Body   : " + htmlBody);
            System.out.println("=========================================================================");
            return true;
        }

        String username = MAIL_CONFIG.getProperty("mail.username").trim();
        String password = MAIL_CONFIG.getProperty("mail.password").trim();
        String fromName = MAIL_CONFIG.getProperty("mail.from.name", "Online Entertainment");

        Properties props = new Properties();
        props.put("mail.smtp.host", MAIL_CONFIG.getProperty("mail.smtp.host", "smtp.gmail.com"));
        props.put("mail.smtp.port", MAIL_CONFIG.getProperty("mail.smtp.port", "587"));
        props.put("mail.smtp.auth", MAIL_CONFIG.getProperty("mail.smtp.auth", "true"));
        props.put("mail.smtp.starttls.enable", MAIL_CONFIG.getProperty("mail.smtp.starttls.enable", "true"));

        Session session = Session.getInstance(props, new Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(username, password);
            }
        });

        try {
            Message message = new MimeMessage(session);
            try {
                message.setFrom(new InternetAddress(username, fromName, "UTF-8"));
            } catch (UnsupportedEncodingException e) {
                message.setFrom(new InternetAddress(username));
            }
            message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(toEmails));
            message.setSubject(subject);
            message.setContent(htmlBody, "text/html; charset=UTF-8");
            Transport.send(message);
            return true;
        } catch (MessagingException e) {
            System.err.println("[XMail] Gửi email thất bại: " + e.getMessage());
            return false;
        }
    }
}
