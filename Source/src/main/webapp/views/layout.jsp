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
    <link href="${pageContext.request.contextPath}/assets/css/style.css?v=3" rel="stylesheet">
</head>
<body data-context-path="${pageContext.request.contextPath}">

<nav class="navbar navbar-expand-lg oe-navbar sticky-top">
    <div class="container">
        <a class="navbar-brand d-flex align-items-center gap-2" href="${pageContext.request.contextPath}/home">
            <span class="oe-brand-mark"><i class="bi bi-play-fill"></i></span>
            <span>ONLINE ENTERTAINMENT</span>
        </a>
        <button class="navbar-toggler border-0" type="button" data-bs-toggle="collapse" data-bs-target="#oeCustomerNav">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="oeCustomerNav">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0 ms-lg-3 gap-1">
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/favorites">
                        <i class="bi bi-heart me-1 text-danger"></i>MY FAVORITES
                    </a>
                </li>
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown">
                        <i class="bi bi-person-circle me-1"></i>
                        <c:choose>
                            <c:when test="${not empty sessionScope.user}">
                                <c:out value="${sessionScope.user.fullname}"/>
                            </c:when>
                            <c:otherwise>MY ACCOUNT</c:otherwise>
                        </c:choose>
                    </a>
                    <ul class="dropdown-menu shadow-sm border rounded-3 mt-2">
                        <c:if test="${empty sessionScope.user}">
                            <li><a class="dropdown-item py-2" href="${pageContext.request.contextPath}/login"><i class="bi bi-box-arrow-in-right me-2 text-secondary"></i>Login</a></li>
                            <li><a class="dropdown-item py-2" href="${pageContext.request.contextPath}/forgot-password"><i class="bi bi-key me-2 text-secondary"></i>Forgot Password</a></li>
                            <li><a class="dropdown-item py-2" href="${pageContext.request.contextPath}/register"><i class="bi bi-person-plus me-2 text-secondary"></i>Registration</a></li>
                        </c:if>
                        <c:if test="${not empty sessionScope.user}">
                            <li><a class="dropdown-item py-2" href="${pageContext.request.contextPath}/change-password"><i class="bi bi-shield-lock me-2 text-secondary"></i>Change Password</a></li>
                            <li><a class="dropdown-item py-2" href="${pageContext.request.contextPath}/edit-profile"><i class="bi bi-pencil-square me-2 text-secondary"></i>Edit Profile</a></li>
                            <c:if test="${sessionScope.user.admin}">
                                <li><hr class="dropdown-divider"></li>
                                <li><a class="dropdown-item py-2 fw-semibold text-primary" href="${pageContext.request.contextPath}/admin/videos"><i class="bi bi-speedometer2 me-2"></i>Administration Tool</a></li>
                            </c:if>
                            <li><hr class="dropdown-divider"></li>
                            <li><a class="dropdown-item py-2 text-danger" href="${pageContext.request.contextPath}/logoff"><i class="bi bi-box-arrow-right me-2"></i>Logoff</a></li>
                        </c:if>
                    </ul>
                </li>
            </ul>

            <form class="d-flex oe-search-box" action="${pageContext.request.contextPath}/home" method="get">
                <div class="input-group input-group-sm">
                    <input class="form-control" type="search" name="keyword"
                           placeholder="Tìm kiếm tiểu phẩm..." value="${fn:escapeXml(keyword)}">
                    <button class="btn" type="submit" title="Tìm kiếm"><i class="bi bi-search"></i></button>
                </div>
            </form>
        </div>
    </div>
</nav>

<main class="container my-4">
    <c:import url="${pageView}"/>
</main>

<footer class="oe-footer py-4 mt-auto">
    <div class="container d-flex flex-column flex-md-row justify-content-between align-items-center gap-2 small">
        <span>&copy; 2026 <strong class="text-dark">Online Entertainment</strong> — Dịch vụ giải trí doanh nghiệp</span>
        <span>Java Web MVC • Jakarta Servlet 6.1 • Hibernate JPA • SQL Server</span>
    </div>
</footer>

<div id="oe-toast-container" class="toast-container position-fixed bottom-0 end-0 p-3"></div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="${pageContext.request.contextPath}/assets/js/app.js?v=3"></script>
</body>
</html>
