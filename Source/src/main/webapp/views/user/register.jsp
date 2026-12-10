<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>

<div class="row justify-content-center py-4">
    <div class="col-md-9 col-lg-7">
        <div class="oe-auth-card p-4 p-md-5">
            <div class="mb-4">
                <h4 class="fw-bold mb-1">Đăng ký tài khoản</h4>
                <p class="text-muted small mb-0">Tạo tài khoản mới để lưu và chia sẻ các tiểu phẩm yêu thích.</p>
            </div>

            <c:if test="${not empty message}">
                <div class="alert alert-success small rounded-3"><i class="bi bi-check-circle-fill me-2"></i><c:out value="${message}"/></div>
            </c:if>
            <c:if test="${not empty error}">
                <div class="alert alert-danger small rounded-3"><i class="bi bi-exclamation-triangle-fill me-2"></i><c:out value="${error}"/></div>
            </c:if>

            <form action="${pageContext.request.contextPath}/register" method="post">
                <div class="row g-3">
                    <div class="col-md-6">
                        <label class="form-label fw-semibold small text-secondary">Tên đăng nhập</label>
                        <input type="text" name="id" class="form-control" required="required"
                               value="${fn:escapeXml(id)}" placeholder="Ví dụ: khoapn">
                    </div>
                    <div class="col-md-6">
                        <label class="form-label fw-semibold small text-secondary">Mật khẩu</label>
                        <input type="password" name="password" class="form-control" required="required"
                               placeholder="Tối thiểu 4 ký tự">
                    </div>
                    <div class="col-md-6">
                        <label class="form-label fw-semibold small text-secondary">Họ và tên</label>
                        <input type="text" name="fullname" class="form-control" required="required"
                               value="${fn:escapeXml(fullname)}" placeholder="Nguyễn Văn A">
                    </div>
                    <div class="col-md-6">
                        <label class="form-label fw-semibold small text-secondary">Email</label>
                        <input type="email" name="email" class="form-control" required="required"
                               value="${fn:escapeXml(email)}" placeholder="example@gmail.com">
                    </div>
                </div>
                <div class="d-flex justify-content-between align-items-center mt-4 pt-3 border-top">
                    <a href="${pageContext.request.contextPath}/login" class="small text-secondary text-decoration-none">Đã có tài khoản? Đăng nhập</a>
                    <button type="submit" class="btn btn-oe-primary">Tạo tài khoản</button>
                </div>
            </form>
        </div>
    </div>
</div>
