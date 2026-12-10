<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><c:out value="${pageTitle != null ? pageTitle : 'Administration Tool'}"/></title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com">
    <link href="https://fonts.googleapis.com/css2?family=Be+Vietnam+Pro:wght@400;500;600;700;800&amp;display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/assets/css/style.css?v=3" rel="stylesheet">
</head>
<body data-context-path="${pageContext.request.contextPath}">

<nav class="navbar navbar-expand-lg oe-admin-navbar sticky-top">
    <div class="container">
        <a class="navbar-brand d-flex align-items-center gap-2" href="${pageContext.request.contextPath}/admin/videos">
            <span class="oe-brand-mark"><i class="bi bi-sliders"></i></span>
            <span>ADMINISTRATION TOOL</span>
        </a>
        <button class="navbar-toggler bg-light" type="button" data-bs-toggle="collapse" data-bs-target="#oeAdminNav">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="oeAdminNav">
            <ul class="navbar-nav ms-auto mb-2 mb-lg-0 align-items-lg-center gap-1">
                <li class="nav-item">
                    <a class="nav-link text-uppercase" href="${pageContext.request.contextPath}/home">
                        <i class="bi bi-house-door me-1"></i>HOME
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link text-uppercase" href="${pageContext.request.contextPath}/admin/videos">
                        <i class="bi bi-camera-video me-1"></i>VIDEOS
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link text-uppercase" href="${pageContext.request.contextPath}/admin/users">
                        <i class="bi bi-people me-1"></i>USERS
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link text-uppercase" href="${pageContext.request.contextPath}/admin/reports">
                        <i class="bi bi-bar-chart-line me-1"></i>REPORTS
                    </a>
                </li>
                <li class="nav-item ms-lg-3">
                    <a class="btn btn-sm btn-outline-light rounded-pill px-3" href="${pageContext.request.contextPath}/logoff">
                        <i class="bi bi-box-arrow-right me-1"></i><c:out value="${sessionScope.user.id}"/>
                    </a>
                </li>
            </ul>
        </div>
    </div>
</nav>

<main class="container my-4">
    <c:import url="${pageView}"/>
</main>

<footer class="oe-footer py-3 mt-auto">
    <div class="container d-flex justify-content-between align-items-center small">
        <span>&copy; 2026 <strong class="text-dark">Online Entertainment</strong> — Administration Studio</span>
        <span class="badge bg-dark text-white">Administrator</span>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="${pageContext.request.contextPath}/assets/js/app.js?v=3"></script>
</body>
</html>
