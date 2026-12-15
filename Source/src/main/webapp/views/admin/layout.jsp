<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="vi" data-theme="dark" data-bs-theme="dark">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><c:out value="${pageTitle != null ? pageTitle : 'Administration Studio'}"/></title>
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
<body class="oe-admin-body" data-context-path="${pageContext.request.contextPath}">

<div class="oe-admin-wrapper">
    <aside class="oe-admin-sidebar d-none d-lg-flex">
        <a href="${pageContext.request.contextPath}/admin/videos" class="oe-sidebar-brand d-flex align-items-center gap-2">
            <span class="oe-brand-mark"><i class="bi bi-sliders"></i></span>
            <span class="d-flex flex-column">
                <span class="fw-bold lh-1" style="font-size: 0.96rem;">OE STUDIO</span>
                <span class="text-white-50 mt-1" style="font-size: 0.68rem; letter-spacing: 0.08em;">ADMINISTRATION</span>
            </span>
        </a>

        <div class="py-3 flex-grow-1">
            <div class="px-4 pb-2 text-uppercase text-white-50 fw-bold" style="font-size: 0.68rem; letter-spacing: 0.08em;">
                Quản lý nội dung
            </div>
            <a class="oe-admin-nav-link ${activeMenu == 'videos' ? 'active' : ''}"
               href="${pageContext.request.contextPath}/admin/videos">
                <i class="bi bi-camera-video"></i><span>Videos Management</span>
            </a>
            <a class="oe-admin-nav-link ${activeMenu == 'users' ? 'active' : ''}"
               href="${pageContext.request.contextPath}/admin/users">
                <i class="bi bi-people"></i><span>Users Management</span>
            </a>
            <a class="oe-admin-nav-link ${activeMenu == 'reports' ? 'active' : ''}"
               href="${pageContext.request.contextPath}/admin/reports">
                <i class="bi bi-bar-chart-line"></i><span>Reports &amp; Analytics</span>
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
                <button class="btn btn-sm btn-oe-soft d-lg-none" type="button"
                        data-bs-toggle="offcanvas" data-bs-target="#oeAdminMobileMenu">
                    <i class="bi bi-list fs-5"></i>
                </button>
                <div class="d-flex align-items-center gap-2">
                    <span class="oe-text-muted small d-none d-sm-inline">OE Studio /</span>
                    <span class="fw-bold oe-text-ink">
                        <c:choose>
                            <c:when test="${activeMenu == 'users'}">Users Management</c:when>
                            <c:when test="${activeMenu == 'reports'}">Reports &amp; Analytics</c:when>
                            <c:otherwise>Videos Management</c:otherwise>
                        </c:choose>
                    </span>
                </div>
            </div>

            <div class="d-flex align-items-center gap-2">
                <button type="button" class="oe-theme-btn" onclick="toggleTheme()" title="Chuyển giao diện Sáng / Tối">
                    <i class="bi bi-sun-fill oe-theme-icon"></i>
                </button>
                <a href="${pageContext.request.contextPath}/home" class="btn btn-sm btn-oe-soft rounded-pill px-3 d-none d-sm-inline-flex align-items-center">
                    <i class="bi bi-box-arrow-up-right me-1"></i>Trang chủ
                </a>
                <div class="dropdown">
                    <button class="btn btn-sm oe-user-pill dropdown-toggle" type="button" data-bs-toggle="dropdown">
                        <span class="oe-user-avatar">${fn:substring(sessionScope.user.id, 0, 1)}</span>
                        <span class="fw-semibold oe-text-ink d-none d-md-inline"><c:out value="${sessionScope.user.fullname}"/></span>
                    </button>
                    <ul class="dropdown-menu dropdown-menu-end oe-dropdown-menu mt-2">
                        <li class="px-3 py-2 border-bottom mb-1">
                            <div class="fw-bold small oe-text-ink text-truncate"><c:out value="${sessionScope.user.fullname}"/></div>
                            <div class="oe-text-muted" style="font-size: 0.75rem;">@<c:out value="${sessionScope.user.id}"/> • Administrator</div>
                        </li>
                        <li>
                            <a class="dropdown-item" href="${pageContext.request.contextPath}/home">
                                <i class="bi bi-house-door me-2"></i>Trang người dùng
                            </a>
                        </li>
                        <li>
                            <a class="dropdown-item" href="${pageContext.request.contextPath}/edit-profile">
                                <i class="bi bi-person-vcard me-2"></i>Hồ sơ cá nhân
                            </a>
                        </li>
                        <li><hr class="dropdown-divider my-1"></li>
                        <li>
                            <a class="dropdown-item text-danger" href="${pageContext.request.contextPath}/logoff">
                                <i class="bi bi-box-arrow-right me-2"></i>Đăng xuất
                            </a>
                        </li>
                    </ul>
                </div>
            </div>
        </header>

        <main class="container-fluid px-3 px-lg-4 py-4">
            <c:import url="${pageView}"/>
        </main>

        <footer class="oe-footer py-3 px-4 mt-auto">
            <div class="d-flex flex-column flex-sm-row justify-content-between align-items-center gap-2 small">
                <span>&copy; 2026 <strong class="oe-text-ink">Online Entertainment</strong> — Administration Studio</span>
                <span class="oe-pill-stat py-1 px-3">Administrator Mode</span>
            </div>
        </footer>
    </div>
</div>

<!-- Mobile Drawer -->
<div class="offcanvas offcanvas-start bg-dark text-white" tabindex="-1" id="oeAdminMobileMenu">
    <div class="offcanvas-header border-bottom border-secondary">
        <h6 class="offcanvas-title fw-bold">OE STUDIO ADMIN</h6>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="offcanvas"></button>
    </div>
    <div class="offcanvas-body px-2">
        <a class="oe-admin-nav-link ${activeMenu == 'videos' ? 'active' : ''}" href="${pageContext.request.contextPath}/admin/videos">
            <i class="bi bi-camera-video"></i><span>Videos Management</span>
        </a>
        <a class="oe-admin-nav-link ${activeMenu == 'users' ? 'active' : ''}" href="${pageContext.request.contextPath}/admin/users">
            <i class="bi bi-people"></i><span>Users Management</span>
        </a>
        <a class="oe-admin-nav-link ${activeMenu == 'reports' ? 'active' : ''}" href="${pageContext.request.contextPath}/admin/reports">
            <i class="bi bi-bar-chart-line"></i><span>Reports &amp; Analytics</span>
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

<!-- Shared Delete Confirmation Modal -->
<div class="modal fade oe-modal" id="oeConfirmDeleteModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h6 class="modal-title fw-bold d-flex align-items-center gap-2">
                    <span class="badge bg-danger-subtle text-danger-emphasis rounded-circle p-2">
                        <i class="bi bi-trash3-fill"></i>
                    </span>
                    Xác nhận xóa dữ liệu
                </h6>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body small oe-text-secondary">
                Bạn có chắc chắn muốn xóa <strong id="oeConfirmDeleteTarget" class="oe-text-ink">mục đã chọn</strong>? Thao tác này không thể hoàn tác.
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-sm btn-oe-soft px-3" data-bs-dismiss="modal">Hủy</button>
                <button type="button" class="btn btn-sm btn-danger px-4 fw-semibold" onclick="confirmPendingDelete()">
                    <i class="bi bi-trash3 me-1"></i>Delete
                </button>
            </div>
        </div>
    </div>
</div>

<div id="oe-toast-container" class="toast-container position-fixed bottom-0 end-0 p-3"></div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="${pageContext.request.contextPath}/assets/js/app.js?v=6"></script>
</body>
</html>
