<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><c:out value="${pageTitle != null ? pageTitle : 'Online Entertainment'}"/></title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com">
    <link href="https://fonts.googleapis.com/css2?family=Be+Vietnam+Pro:wght@400;500;600;700;800&amp;display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/assets/css/style.css?v=4" rel="stylesheet">
</head>
<body data-context-path="${pageContext.request.contextPath}">

<nav class="navbar navbar-expand-lg oe-navbar sticky-top">
    <div class="container">
        <a class="navbar-brand d-flex align-items-center gap-2" href="${pageContext.request.contextPath}/home">
            <span class="oe-brand-mark"><i class="bi bi-play-fill"></i></span>
            <span class="d-flex flex-column">
                <span class="lh-1">ONLINE ENTERTAINMENT</span>
                <span class="oe-brand-sub mt-1">Comedy Studio</span>
            </span>
        </a>
        <button class="navbar-toggler border-0 shadow-none" type="button" data-bs-toggle="collapse" data-bs-target="#oeCustomerNav">
            <span class="navbar-toggler-icon"></span>
        </button>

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
                        <a class="nav-link text-primary fw-bold" href="${pageContext.request.contextPath}/admin/videos">
                            <i class="bi bi-speedometer2 me-1"></i>Quản trị
                        </a>
                    </li>
                </c:if>
            </ul>

            <form class="d-flex oe-search-box me-lg-3" action="${pageContext.request.contextPath}/home" method="get">
                <div class="input-group input-group-sm">
                    <input class="form-control" type="search" name="keyword"
                           placeholder="Tìm kiếm tiểu phẩm hài..." value="${fn:escapeXml(keyword)}">
                    <button class="btn" type="submit" title="Tìm kiếm"><i class="bi bi-search"></i></button>
                </div>
            </form>

            <ul class="navbar-nav mb-2 mb-lg-0 mt-2 mt-lg-0">
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle oe-user-pill" href="#" role="button" data-bs-toggle="dropdown">
                        <c:choose>
                            <c:when test="${not empty sessionScope.user}">
                                <span class="oe-user-avatar">${fn:substring(sessionScope.user.id, 0, 1)}</span>
                                <span class="text-dark fw-semibold"><c:out value="${sessionScope.user.fullname}"/></span>
                            </c:when>
                            <c:otherwise>
                                <span class="oe-user-avatar"><i class="bi bi-person"></i></span>
                                <span class="text-dark fw-semibold">Tài khoản</span>
                            </c:otherwise>
                        </c:choose>
                    </a>
                    <ul class="dropdown-menu dropdown-menu-end shadow border rounded-3 mt-2 p-1" style="min-width: 220px;">
                        <c:if test="${empty sessionScope.user}">
                            <li><a class="dropdown-item rounded-2 py-2" href="${pageContext.request.contextPath}/login"><i class="bi bi-box-arrow-in-right me-2 text-primary"></i>Đăng nhập</a></li>
                            <li><a class="dropdown-item rounded-2 py-2" href="${pageContext.request.contextPath}/register"><i class="bi bi-person-plus me-2 text-success"></i>Đăng ký tài khoản</a></li>
                            <li><a class="dropdown-item rounded-2 py-2" href="${pageContext.request.contextPath}/forgot-password"><i class="bi bi-key me-2 text-secondary"></i>Quên mật khẩu</a></li>
                        </c:if>
                        <c:if test="${not empty sessionScope.user}">
                            <li class="px-3 py-2 border-bottom mb-1">
                                <div class="fw-bold small text-dark text-truncate"><c:out value="${sessionScope.user.fullname}"/></div>
                                <div class="text-muted" style="font-size: 0.75rem;">@<c:out value="${sessionScope.user.id}"/></div>
                            </li>
                            <li><a class="dropdown-item rounded-2 py-2" href="${pageContext.request.contextPath}/edit-profile"><i class="bi bi-pencil-square me-2 text-secondary"></i>Cập nhật hồ sơ</a></li>
                            <li><a class="dropdown-item rounded-2 py-2" href="${pageContext.request.contextPath}/change-password"><i class="bi bi-shield-lock me-2 text-secondary"></i>Đổi mật khẩu</a></li>
                            <c:if test="${sessionScope.user.admin}">
                                <li><hr class="dropdown-divider my-1"></li>
                                <li><a class="dropdown-item rounded-2 py-2 fw-semibold text-primary" href="${pageContext.request.contextPath}/admin/videos"><i class="bi bi-speedometer2 me-2"></i>Trang quản trị</a></li>
                            </c:if>
                            <li><hr class="dropdown-divider my-1"></li>
                            <li><a class="dropdown-item rounded-2 py-2 text-danger" href="${pageContext.request.contextPath}/logoff"><i class="bi bi-box-arrow-right me-2"></i>Đăng xuất</a></li>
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

<footer class="oe-footer py-4 mt-auto">
    <div class="container d-flex flex-column flex-md-row justify-content-between align-items-center gap-2 small">
        <div class="d-flex align-items-center gap-2">
            <span class="badge bg-dark text-white rounded-pill px-2 py-1">OE</span>
            <span>&copy; 2026 <strong class="text-dark">Online Entertainment</strong> — Nền tảng tiểu phẩm hài chọn lọc</span>
        </div>
        <span class="text-muted">Jakarta Servlet 6.1 • Hibernate JPA • SQL Server</span>
    </div>
</footer>

<div id="oe-toast-container" class="toast-container position-fixed bottom-0 end-0 p-3"></div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="${pageContext.request.contextPath}/assets/js/app.js?v=4"></script>
</body>
</html>
