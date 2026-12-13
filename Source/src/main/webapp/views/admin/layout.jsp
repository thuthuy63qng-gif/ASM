<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><c:out value="${pageTitle != null ? pageTitle : 'Administration Studio'}"/></title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com">
    <link href="https://fonts.googleapis.com/css2?family=Be+Vietnam+Pro:wght@400;500;600;700;800&amp;display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/assets/css/style.css?v=5" rel="stylesheet">
</head>
<body class="oe-admin-body" data-context-path="${pageContext.request.contextPath}">

<div class="oe-admin-wrapper">
    <aside class="oe-admin-sidebar d-none d-lg-flex">
        <a href="${pageContext.request.contextPath}/admin/videos" class="oe-sidebar-brand d-flex align-items-center gap-2">
            <span class="oe-brand-mark"><i class="bi bi-sliders"></i></span>
            <span class="d-flex flex-column">
                <span class="fw-bold lh-1" style="font-size: 0.96rem;">OE STUDIO</span>
                <span class="text-white-50 mt-1" style="font-size: 0.7rem; letter-spacing: 0.06em;">ADMINISTRATION</span>
            </span>
        </a>

        <div class="py-3 flex-grow-1">
            <div class="px-4 pb-2 text-uppercase text-white-50 fw-bold" style="font-size: 0.68rem; letter-spacing: 0.08em;">
                Quản lý nội dung
            </div>
            <a class="oe-admin-nav-link ${activeMenu == 'videos' ? 'active' : ''}"
               href="${pageContext.request.contextPath}/admin/videos">
                <i class="bi bi-camera-video"></i><span>Quản lý Tiểu phẩm</span>
            </a>
            <a class="oe-admin-nav-link ${activeMenu == 'users' ? 'active' : ''}"
               href="${pageContext.request.contextPath}/admin/users">
                <i class="bi bi-people"></i><span>Quản lý Người dùng</span>
            </a>
            <a class="oe-admin-nav-link ${activeMenu == 'reports' ? 'active' : ''}"
               href="${pageContext.request.contextPath}/admin/reports">
                <i class="bi bi-bar-chart-line"></i><span>Báo cáo &amp; Thống kê</span>
            </a>

            <hr class="border-secondary mx-3 my-3 opacity-25">

            <div class="px-4 pb-2 text-uppercase text-white-50 fw-bold" style="font-size: 0.68rem; letter-spacing: 0.08em;">
                Điều hướng nhanh
            </div>
            <a class="oe-admin-nav-link" href="${pageContext.request.contextPath}/home">
                <i class="bi bi-house-door"></i><span>Xem trang người dùng</span>
            </a>
            <a class="oe-admin-nav-link text-danger" href="${pageContext.request.contextPath}/logoff">
                <i class="bi bi-box-arrow-right"></i><span>Đăng xuất</span>
            </a>
        </div>

        <div class="p-3 m-3 rounded-3" style="background: rgba(255,255,255,0.05); border: 1px solid rgba(255,255,255,0.08);">
            <div class="d-flex align-items-center gap-2">
                <span class="oe-avatar-badge text-uppercase">${fn:substring(sessionScope.user.id, 0, 1)}</span>
                <div class="min-w-0">
                    <div class="text-white fw-semibold small text-truncate"><c:out value="${sessionScope.user.fullname}"/></div>
                    <div class="text-white-50" style="font-size: 0.72rem;">@<c:out value="${sessionScope.user.id}"/> • Admin</div>
                </div>
            </div>
        </div>
    </aside>

    <div class="oe-admin-main">
        <header class="oe-admin-topbar sticky-top d-flex justify-content-between align-items-center gap-3">
            <div class="d-flex align-items-center gap-2">
                <button class="btn btn-sm btn-outline-dark d-lg-none" type="button"
                        data-bs-toggle="offcanvas" data-bs-target="#oeAdminMobileMenu">
                    <i class="bi bi-list fs-5"></i>
                </button>
                <span class="fw-bold text-dark">
                    <c:choose>
                        <c:when test="${activeMenu == 'users'}">Quản lý Người sử dụng</c:when>
                        <c:when test="${activeMenu == 'reports'}">Báo cáo &amp; Thống kê</c:when>
                        <c:otherwise>Quản lý Tiểu phẩm</c:otherwise>
                    </c:choose>
                </span>
            </div>

            <div class="d-flex align-items-center gap-2">
                <a href="${pageContext.request.contextPath}/home" class="btn btn-sm btn-outline-secondary rounded-pill px-3">
                    <i class="bi bi-box-arrow-up-right me-1"></i>Trang chủ
                </a>
                <a href="${pageContext.request.contextPath}/logoff" class="btn btn-sm btn-dark rounded-pill px-3">
                    <i class="bi bi-box-arrow-right me-1"></i><c:out value="${sessionScope.user.id}"/>
                </a>
            </div>
        </header>

        <main class="container-fluid px-3 px-lg-4 py-4">
            <c:import url="${pageView}"/>
        </main>

        <footer class="oe-footer py-3 px-4 mt-auto">
            <div class="d-flex flex-column flex-sm-row justify-content-between align-items-center gap-2 small">
                <span>&copy; 2026 <strong class="text-dark">Online Entertainment</strong> — Administration Studio</span>
                <span class="badge bg-dark text-white rounded-pill px-3">Administrator</span>
            </div>
        </footer>
    </div>
</div>

<div class="offcanvas offcanvas-start bg-dark text-white" tabindex="-1" id="oeAdminMobileMenu">
    <div class="offcanvas-header border-bottom border-secondary">
        <h6 class="offcanvas-title fw-bold">OE ADMINISTRATION</h6>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="offcanvas"></button>
    </div>
    <div class="offcanvas-body px-2">
        <a class="oe-admin-nav-link ${activeMenu == 'videos' ? 'active' : ''}" href="${pageContext.request.contextPath}/admin/videos">
            <i class="bi bi-camera-video"></i><span>Quản lý Tiểu phẩm</span>
        </a>
        <a class="oe-admin-nav-link ${activeMenu == 'users' ? 'active' : ''}" href="${pageContext.request.contextPath}/admin/users">
            <i class="bi bi-people"></i><span>Quản lý Người dùng</span>
        </a>
        <a class="oe-admin-nav-link ${activeMenu == 'reports' ? 'active' : ''}" href="${pageContext.request.contextPath}/admin/reports">
            <i class="bi bi-bar-chart-line"></i><span>Báo cáo &amp; Thống kê</span>
        </a>
        <hr class="border-secondary mx-3">
        <a class="oe-admin-nav-link" href="${pageContext.request.contextPath}/home">
            <i class="bi bi-house-door"></i><span>Xem trang người dùng</span>
        </a>
        <a class="oe-admin-nav-link text-danger" href="${pageContext.request.contextPath}/logoff">
            <i class="bi bi-box-arrow-right"></i><span>Đăng xuất</span>
        </a>
    </div>
</div>

<div id="oe-toast-container" class="toast-container position-fixed bottom-0 end-0 p-3"></div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="${pageContext.request.contextPath}/assets/js/app.js?v=5"></script>
</body>
</html>
