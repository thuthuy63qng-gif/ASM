<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>

<div class="row justify-content-center py-4">
    <div class="col-md-10 col-lg-8">
        <div class="oe-auth-card">
            <div class="p-4 p-md-5">
                <div class="d-flex flex-wrap align-items-center justify-content-between gap-3 mb-4">
                    <div class="d-flex align-items-center gap-3">
                        <span class="oe-auth-icon"><i class="bi bi-shield-lock-fill"></i></span>
                        <div>
                            <h4 class="fw-bold mb-0 oe-text-ink">Đổi mật khẩu</h4>
                            <p class="oe-text-muted small mb-0">Thay đổi mật khẩu định kỳ để giữ an toàn cho tài khoản.</p>
                        </div>
                    </div>
                    <a href="${pageContext.request.contextPath}/edit-profile" class="btn btn-sm btn-oe-soft px-3">
                        <i class="bi bi-person-vcard me-1"></i>Hồ sơ cá nhân
                    </a>
                </div>

                <c:if test="${not empty message}">
                    <div class="alert alert-success small rounded-3"><i class="bi bi-check-circle-fill me-2"></i><c:out value="${message}"/></div>
                </c:if>
                <c:if test="${not empty error}">
                    <div class="alert alert-danger small rounded-3"><i class="bi bi-exclamation-triangle-fill me-2"></i><c:out value="${error}"/></div>
                </c:if>

                <form action="${pageContext.request.contextPath}/change-password" method="post">
                    <div class="row g-3">
                        <div class="col-md-6">
                            <label class="form-label fw-semibold small oe-text-secondary">Username</label>
                            <input type="text" class="form-control" readonly="readonly"
                                   value="${fn:escapeXml(sessionScope.user.id)}">
                        </div>
                        <div class="col-md-6">
                            <label class="form-label fw-semibold small oe-text-secondary">Current Password</label>
                            <div class="input-group">
                                <input type="password" name="currentPassword" class="form-control" required="required" placeholder="••••••••">
                                <button class="btn" type="button" onclick="togglePasswordInput(this)">
                                    <i class="bi bi-eye"></i>
                                </button>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label fw-semibold small oe-text-secondary">New Password</label>
                            <div class="input-group">
                                <input type="password" name="newPassword" class="form-control" required="required" placeholder="Tối thiểu 4 ký tự">
                                <button class="btn" type="button" onclick="togglePasswordInput(this)">
                                    <i class="bi bi-eye"></i>
                                </button>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label fw-semibold small oe-text-secondary">Confirm New Password</label>
                            <div class="input-group">
                                <input type="password" name="confirmPassword" class="form-control" required="required" placeholder="Nhập lại mật khẩu mới">
                                <button class="btn" type="button" onclick="togglePasswordInput(this)">
                                    <i class="bi bi-eye"></i>
                                </button>
                            </div>
                        </div>
                    </div>
                    <div class="d-flex justify-content-between align-items-center mt-4 pt-3 border-top">
                        <a href="${pageContext.request.contextPath}/home" class="small oe-text-muted text-decoration-none fw-semibold">
                            <i class="bi bi-arrow-left me-1"></i>Về trang chủ
                        </a>
                        <button type="submit" class="btn btn-oe-primary">
                            <i class="bi bi-shield-check me-1"></i>Change Password
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>
