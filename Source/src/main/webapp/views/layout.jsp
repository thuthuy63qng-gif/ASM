<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="vi" data-theme="dark" data-bs-theme="dark">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><c:out value="${pageTitle != null ? pageTitle : 'Online Entertainment'}"/></title>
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
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com">
    <link href="https://fonts.googleapis.com/css2?family=Be+Vietnam+Pro:wght@400;500;600;700;800&amp;display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/assets/css/style.css?v=6" rel="stylesheet">
</head>
<body data-context-path="${pageContext.request.contextPath}">

<nav class="navbar navbar-expand-lg oe-navbar sticky-top">
    <div class="container">
        <a class="navbar-brand d-flex align-items-center gap-2" href="${pageContext.request.contextPath}/home">
            <span class="oe-brand-mark"><i class="bi bi-play-fill"></i></span>
            <span class="d-flex flex-column">
                <span class="lh-1">ONLINE ENTERTAINMENT</span>
                <span class="oe-brand-sub mt-1">Cinema Studio</span>
            </span>
        </a>

        <div class="d-flex align-items-center gap-2 d-lg-none">
            <button type="button" class="oe-theme-btn" onclick="toggleTheme()" title="Chuyển giao diện Sáng / Tối">
                <i class="bi bi-sun-fill oe-theme-icon"></i>
            </button>
            <button class="navbar-toggler border-0 shadow-none" type="button" data-bs-toggle="collapse" data-bs-target="#oeCustomerNav">
                <span class="navbar-toggler-icon"></span>
            </button>
        </div>

        <div class="collapse navbar-collapse" id="oeCustomerNav">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0 ms-lg-4 gap-1">
                <li class="nav-item">
                    <a class="nav-link ${activeNav == 'home' ? 'active' : ''}" href="${pageContext.request.contextPath}/home">
                        <i class="bi bi-collection-play me-1"></i>Trang chủ
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link ${activeNav == 'favorites' ? 'active' : ''}" href="${pageContext.request.contextPath}/favorites">
                        <i class="bi bi-heart-fill me-1 text-danger"></i>Yêu thích
                    </a>
                </li>
                <c:if test="${not empty sessionScope.user and sessionScope.user.admin}">
                    <li class="nav-item">
                        <a class="nav-link fw-semibold text-warning" href="${pageContext.request.contextPath}/admin/videos">
                            <i class="bi bi-speedometer2 me-1"></i>Quản trị
                        </a>
                    </li>
                </c:if>
            </ul>

            <form class="d-flex oe-search-box me-lg-2" action="${pageContext.request.contextPath}/home" method="get">
                <div class="oe-search-wrap">
                    <i class="bi bi-search oe-search-icon"></i>
                    <input class="form-control" type="search" name="keyword"
                           placeholder="Tìm kiếm tiểu phẩm hài..." value="${fn:escapeXml(keyword)}">
                    <c:if test="${not empty keyword}">
                        <a href="${pageContext.request.contextPath}/home" class="oe-search-clear" title="Xóa tìm kiếm">
                            <i class="bi bi-x-circle-fill"></i>
                        </a>
                    </c:if>
                    <button class="oe-search-submit" type="submit" title="Tìm kiếm">
                        <i class="bi bi-arrow-right-short fs-5"></i>
                    </button>
                </div>
            </form>

            <div class="d-none d-lg-inline-flex me-lg-2">
                <button type="button" class="oe-theme-btn" onclick="toggleTheme()" title="Chuyển giao diện Sáng / Tối">
                    <i class="bi bi-sun-fill oe-theme-icon"></i>
                </button>
            </div>

            <ul class="navbar-nav mb-2 mb-lg-0 mt-2 mt-lg-0">
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle oe-user-pill" href="#" role="button" data-bs-toggle="dropdown">
                        <c:choose>
                            <c:when test="${not empty sessionScope.user}">
                                <span class="oe-user-avatar">${fn:substring(sessionScope.user.id, 0, 1)}</span>
                                <span class="fw-semibold oe-text-ink"><c:out value="${sessionScope.user.fullname}"/></span>
                            </c:when>
                            <c:otherwise>
                                <span class="oe-user-avatar"><i class="bi bi-person"></i></span>
                                <span class="fw-semibold oe-text-ink">Tài khoản</span>
                            </c:otherwise>
                        </c:choose>
                    </a>
                    <ul class="dropdown-menu dropdown-menu-end oe-dropdown-menu mt-2">
                        <c:if test="${empty sessionScope.user}">
                            <li>
                                <a class="dropdown-item" href="${pageContext.request.contextPath}/login">
                                    <i class="bi bi-box-arrow-in-right me-2 text-primary"></i>Đăng nhập
                                </a>
                            </li>
                            <li>
                                <a class="dropdown-item" href="${pageContext.request.contextPath}/register">
                                    <i class="bi bi-person-plus me-2 text-success"></i>Đăng ký tài khoản
                                </a>
                            </li>
                            <li>
                                <a class="dropdown-item" href="${pageContext.request.contextPath}/forgot-password">
                                    <i class="bi bi-key me-2 text-warning"></i>Quên mật khẩu
                                </a>
                            </li>
                        </c:if>
                        <c:if test="${not empty sessionScope.user}">
                            <li class="px-3 py-2 border-bottom mb-1">
                                <div class="fw-bold small oe-text-ink text-truncate"><c:out value="${sessionScope.user.fullname}"/></div>
                                <div class="oe-text-muted" style="font-size: 0.75rem;">
                                    @<c:out value="${sessionScope.user.id}"/>
                                    <c:if test="${sessionScope.user.admin}">
                                        <span class="badge bg-danger-subtle text-danger-emphasis ms-1">Admin</span>
                                    </c:if>
                                </div>
                            </li>
                            <li>
                                <a class="dropdown-item" href="${pageContext.request.contextPath}/favorites">
                                    <i class="bi bi-heart me-2 text-danger"></i>Tiểu phẩm yêu thích
                                </a>
                            </li>
                            <li>
                                <a class="dropdown-item" href="${pageContext.request.contextPath}/edit-profile">
                                    <i class="bi bi-pencil-square me-2"></i>Cập nhật hồ sơ
                                </a>
                            </li>
                            <li>
                                <a class="dropdown-item" href="${pageContext.request.contextPath}/change-password">
                                    <i class="bi bi-shield-lock me-2"></i>Đổi mật khẩu
                                </a>
                            </li>
                            <c:if test="${sessionScope.user.admin}">
                                <li><hr class="dropdown-divider my-1"></li>
                                <li>
                                    <a class="dropdown-item fw-semibold text-warning" href="${pageContext.request.contextPath}/admin/videos">
                                        <i class="bi bi-speedometer2 me-2"></i>Trang quản trị
                                    </a>
                                </li>
                            </c:if>
                            <li><hr class="dropdown-divider my-1"></li>
                            <li>
                                <a class="dropdown-item text-danger" href="${pageContext.request.contextPath}/logoff">
                                    <i class="bi bi-box-arrow-right me-2"></i>Đăng xuất
                                </a>
                            </li>
                        </c:if>
                    </ul>
                </li>
            </ul>
        </div>
    </div>
</nav>

<main class="container my-4">
    <c:import url="${pageView}"/>
</main>

<footer class="oe-footer py-4 mt-5">
    <div class="container">
        <div class="row g-4 align-items-center justify-content-between">
            <div class="col-lg-5">
                <div class="d-flex align-items-center gap-2 mb-2">
                    <span class="oe-brand-mark" style="width: 30px; height: 30px; font-size: 0.9rem;">
                        <i class="bi bi-play-fill"></i>
                    </span>
                    <span class="fw-bold oe-text-ink">ONLINE ENTERTAINMENT</span>
                </div>
                <p class="small oe-text-muted mb-0">
                    Nền tảng thưởng thức tiểu phẩm hài chọn lọc chất lượng cao. Lưu danh sách yêu thích và chia sẻ niềm vui cùng bạn bè mọi lúc.
                </p>
            </div>
            <div class="col-6 col-lg-3">
                <div class="fw-bold small oe-text-ink text-uppercase mb-2" style="letter-spacing: 0.05em;">Khám phá</div>
                <div class="d-flex flex-column gap-1">
                    <a class="oe-footer-link" href="${pageContext.request.contextPath}/home">Tiểu phẩm nổi bật</a>
                    <a class="oe-footer-link" href="${pageContext.request.contextPath}/favorites">Danh sách yêu thích</a>
                </div>
            </div>
            <div class="col-6 col-lg-3">
                <div class="fw-bold small oe-text-ink text-uppercase mb-2" style="letter-spacing: 0.05em;">Tài khoản</div>
                <div class="d-flex flex-column gap-1">
                    <c:choose>
                        <c:when test="${empty sessionScope.user}">
                            <a class="oe-footer-link" href="${pageContext.request.contextPath}/login">Đăng nhập</a>
                            <a class="oe-footer-link" href="${pageContext.request.contextPath}/register">Đăng ký thành viên</a>
                        </c:when>
                        <c:otherwise>
                            <a class="oe-footer-link" href="${pageContext.request.contextPath}/edit-profile">Hồ sơ cá nhân</a>
                            <a class="oe-footer-link" href="${pageContext.request.contextPath}/change-password">Đổi mật khẩu</a>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
        <div class="border-top mt-4 pt-3 d-flex flex-column flex-sm-row justify-content-between align-items-center gap-2 small oe-text-muted">
            <span>&copy; 2026 <strong class="oe-text-ink">Online Entertainment</strong>. All rights reserved.</span>
            <span>Cinema Stream Experience • Dark &amp; Light Ready</span>
        </div>
    </div>
</footer>

<div id="oe-toast-container" class="toast-container position-fixed bottom-0 end-0 p-3"></div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="${pageContext.request.contextPath}/assets/js/app.js?v=6"></script>
</body>
</html>
