package com.poly.util;

import java.util.ArrayList;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Tiện ích kiểm tra dữ liệu đầu vào phía Server (đáp ứng Yêu cầu Y4 về Validation).
 */
public final class XValidate {

    private static final Pattern EMAIL_PATTERN =
            Pattern.compile("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$");

    private static final Pattern USERNAME_PATTERN =
            Pattern.compile("^[A-Za-z0-9_.-]{3,50}$");

    private static final Pattern YOUTUBE_URL_PATTERN =
            Pattern.compile("(?:youtube\\.com/watch\\?v=|youtu\\.be/|youtube\\.com/embed/|youtube\\.com/shorts/)([A-Za-z0-9_-]{6,20})");

    private static final Pattern YOUTUBE_ID_PATTERN =
            Pattern.compile("^[A-Za-z0-9_-]{3,50}$");

    private XValidate() {}

    public static boolean isBlank(String value) {
        return value == null || value.trim().isEmpty();
    }

    public static boolean isValidEmail(String email) {
        return !isBlank(email) && EMAIL_PATTERN.matcher(email.trim()).matches();
    }

    public static boolean isValidUsername(String username) {
        return !isBlank(username) && USERNAME_PATTERN.matcher(username.trim()).matches();
    }

    public static boolean isValidPassword(String password) {
        return !isBlank(password) && password.trim().length() >= 4;
    }

    /**
     * Tách chuỗi danh sách email cách nhau bởi dấu phẩy hoặc chấm phẩy và kiểm tra hợp lệ từng email.
     */
    public static List<String> parseAndValidateEmails(String rawEmails) {
        List<String> validEmails = new ArrayList<>();
        if (isBlank(rawEmails)) {
            return validEmails;
        }
        String[] parts = rawEmails.split("[,;]+");
        for (String part : parts) {
            String email = part.trim();
            if (email.isEmpty()) {
                continue;
            }
            if (!isValidEmail(email)) {
                return null; // Có ít nhất 1 email sai định dạng
            }
            validEmails.add(email);
        }
        return validEmails;
    }

    /**
     * Hỗ trợ người dùng nhập trực tiếp YouTube ID hoặc dán cả link YouTube để tự trích xuất ID.
     */
    public static String extractYoutubeId(String input) {
        if (isBlank(input)) {
            return null;
        }
        String trimmed = input.trim();
        Matcher urlMatcher = YOUTUBE_URL_PATTERN.matcher(trimmed);
        if (urlMatcher.find()) {
            return urlMatcher.group(1);
        }
        if (YOUTUBE_ID_PATTERN.matcher(trimmed).matches()) {
            return trimmed;
        }
        return null;
    }
}
