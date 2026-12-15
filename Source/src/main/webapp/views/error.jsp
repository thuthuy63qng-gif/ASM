<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi" data-theme="dark" data-bs-theme="dark">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thông báo hệ thống - Online Entertainment</title>
    <script>
        (function () {
            try {
                var saved = localStorage.getItem('oe-theme') || 'dark';
                var theme = saved === 'light' ? 'light' : 'dark';
                document.documentElement.setAttribute('data-theme', theme);
                document.documentElement.setAttribute('data-bs-theme', theme);
            } catch (e) {}
        })();
    </script>
    <link href="https://fonts.googleapis.com/css2?family=Be+Vietnam+Pro:wght@400;600;700;800&amp;display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/assets/css/style.css?v=6" rel="stylesheet">
</head>
<body class="d-flex align-items-center justify-content-center p-3">
    <div class="oe-auth-card text-center" style="max-width: 500px; width: 100%;">
        <div class="p-4 p-md-5">
            <div class="oe-auth-icon mx-auto mb-3">
                <i class="bi bi-exclamation-diamond-fill"></i>
            </div>
            <c:set var="statusCode" value="${requestScope['jakarta.servlet.error.status_code']}"/>
            <h3 class="fw-bold mb-2 oe-text-ink">
                <c:choose>
                    <c:when test="${statusCode == 404}">404 — Không tìm thấy trang</c:when>
                    <c:otherwise>Đã xảy ra sự cố (${statusCode != null ? statusCode : '500'})</c:otherwise>
                </c:choose>
            </h3>
            <p class="oe-text-muted small mb-4">
                Đường dẫn bạn truy cập không tồn tại hoặc hệ thống đang bận. Vui lòng quay lại trang chủ để tiếp tục trải nghiệm.
            </p>
            <a href="${pageContext.request.contextPath}/home" class="btn btn-oe-primary">
                <i class="bi bi-house-door me-1"></i>Về trang chủ
            </a>
        </div>
    </div>
</body>
</html>
