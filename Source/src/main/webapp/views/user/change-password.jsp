<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>

<div class="row justify-content-center py-4">
    <div class="col-md-9 col-lg-7">
        <div class="oe-auth-card p-4 p-md-5">
            <div class="mb-4">
                <h4 class="fw-bold mb-1">Đổi mật khẩu</h4>
                <p class="text-muted small mb-0">Thay đổi mật khẩu định kỳ để giữ an toàn cho tài khoản.</p>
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
                        <label class="form-label fw-semibold small text-secondary">Tên đăng nhập</label>
                        <input type="text" class="form-control bg-light" readonly="readonly"
                               value="${fn:escapeXml(sessionScope.user.id)}">
                    </div>
                    <div class="col-md-6">
                        <label class="form-label fw-semibold small text-secondary">Mật khẩu hiện tại</label>
                        <input type="password" name="currentPassword" class="form-control" required="required">
                    </div>
                    <div class="col-md-6">
                        <label class="form-label fw-semibold small text-secondary">Mật khẩu mới</label>
                        <input type="password" name="newPassword" class="form-control" required="required" placeholder="Tối thiểu 4 ký tự">
                    </div>
                    <div class="col-md-6">
                        <label class="form-label fw-semibold small text-secondary">Xác nhận mật khẩu mới</label>
                        <input type="password" name="confirmPassword" class="form-control" required="required" placeholder="Nhập lại mật khẩu mới">
                    </div>
                </div>
                <div class="text-end mt-4 pt-3 border-top">
                    <button type="submit" class="btn btn-oe-primary">Cập nhật mật khẩu</button>
                </div>
            </form>
        </div>
    </div>
</div>
