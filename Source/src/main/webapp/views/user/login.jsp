<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>

<div class="row justify-content-center py-4">
    <div class="col-md-7 col-lg-5">
        <div class="oe-auth-card p-4 p-md-5">
            <div class="mb-4">
                <h4 class="fw-bold mb-1">Đăng nhập</h4>
                <p class="text-muted small mb-0">Chào mừng bạn quay lại Online Entertainment.</p>
            </div>

            <c:if test="${not empty warning}">
                <div class="alert alert-warning small rounded-3"><i class="bi bi-info-circle-fill me-2"></i><c:out value="${warning}"/></div>
            </c:if>
            <c:if test="${not empty error}">
                <div class="alert alert-danger small rounded-3"><i class="bi bi-exclamation-triangle-fill me-2"></i><c:out value="${error}"/></div>
            </c:if>

            <form action="${pageContext.request.contextPath}/login" method="post">
                <div class="mb-3">
                    <label class="form-label fw-semibold small text-secondary">Tên đăng nhập</label>
                    <input type="text" name="username" class="form-control" required="required"
                           value="${fn:escapeXml(username)}" placeholder="Nhập username">
                </div>
                <div class="mb-3">
                    <div class="d-flex justify-content-between">
                        <label class="form-label fw-semibold small text-secondary">Mật khẩu</label>
                        <a href="${pageContext.request.contextPath}/forgot-password" class="small text-decoration-none text-secondary">Quên mật khẩu?</a>
                    </div>
                    <input type="password" name="password" class="form-control" required="required"
                           value="${fn:escapeXml(password)}" placeholder="••••••••">
                </div>
                <div class="form-check mb-4">
                    <c:choose>
                        <c:when test="${remember}">
                            <input class="form-check-input" type="checkbox" name="remember" id="rememberCheck" checked="checked">
                        </c:when>
                        <c:otherwise>
                            <input class="form-check-input" type="checkbox" name="remember" id="rememberCheck">
                        </c:otherwise>
                    </c:choose>
                    <label class="form-check-label small text-secondary" for="rememberCheck">
                        Ghi nhớ đăng nhập
                    </label>
                </div>
                <div class="d-grid mb-3">
                    <button type="submit" class="btn btn-oe-primary py-2">Đăng nhập</button>
                </div>
            </form>

            <div class="border-top pt-3 mt-3 small text-muted d-flex flex-column gap-1">
                <div>Chưa có tài khoản? <a href="${pageContext.request.contextPath}/register" class="fw-semibold text-dark text-decoration-none">Đăng ký ngay</a></div>
                <div>Tài khoản mẫu: <code>quantri / 123456</code> • <code>khoapn / 123456</code></div>
            </div>
        </div>
    </div>
</div>
