<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>

<div class="row justify-content-center py-4">
    <div class="col-md-8 col-lg-5">
        <div class="oe-auth-card">
            <div class="p-4 p-md-5">
                <div class="d-flex align-items-center gap-3 mb-4">
                    <span class="oe-auth-icon"><i class="bi bi-key-fill"></i></span>
                    <div>
                        <h4 class="fw-bold mb-0 oe-text-ink">Quên mật khẩu</h4>
                        <p class="oe-text-muted small mb-0">Nhập Username và Email đã đăng ký để nhận lại mật khẩu.</p>
                    </div>
                </div>

                <c:if test="${not empty message}">
                    <div class="alert alert-success small rounded-3"><i class="bi bi-check-circle-fill me-2"></i><c:out value="${message}"/></div>
                </c:if>
                <c:if test="${not empty error}">
                    <div class="alert alert-danger small rounded-3"><i class="bi bi-exclamation-triangle-fill me-2"></i><c:out value="${error}"/></div>
                </c:if>

                <form action="${pageContext.request.contextPath}/forgot-password" method="post">
                    <div class="mb-3">
                        <label class="form-label fw-semibold small oe-text-secondary">Username</label>
                        <input type="text" name="id" class="form-control" required="required" value="${fn:escapeXml(id)}" placeholder="Nhập tên đăng nhập">
                    </div>
                    <div class="mb-4">
                        <label class="form-label fw-semibold small oe-text-secondary">Email đã đăng ký</label>
                        <input type="email" name="email" class="form-control" required="required" value="${fn:escapeXml(email)}" placeholder="example@gmail.com">
                    </div>
                    <div class="d-flex justify-content-between align-items-center pt-3 border-top">
                        <a href="${pageContext.request.contextPath}/login" class="small oe-text-muted text-decoration-none fw-semibold">
                            <i class="bi bi-arrow-left me-1"></i>Quay lại đăng nhập
                        </a>
                        <button type="submit" class="btn btn-oe-primary">
                            <i class="bi bi-envelope-check me-1"></i>Khôi phục
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>
