<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>

<div class="row justify-content-center py-4">
    <div class="col-md-9 col-lg-7">
        <div class="oe-auth-card">
            <div class="p-4 p-md-5">
                <div class="d-flex align-items-center gap-3 mb-4">
                    <span class="oe-auth-icon"><i class="bi bi-person-vcard"></i></span>
                    <div>
                        <h4 class="fw-bold mb-0">Thông tin tài khoản</h4>
                        <p class="text-muted small mb-0">Cập nhật họ tên, mật khẩu và địa chỉ email liên hệ.</p>
                    </div>
                </div>

                <c:if test="${not empty message}">
                    <div class="alert alert-success small rounded-3"><i class="bi bi-check-circle-fill me-2"></i><c:out value="${message}"/></div>
                </c:if>
                <c:if test="${not empty error}">
                    <div class="alert alert-danger small rounded-3"><i class="bi bi-exclamation-triangle-fill me-2"></i><c:out value="${error}"/></div>
                </c:if>

                <form action="${pageContext.request.contextPath}/edit-profile" method="post">
                    <div class="row g-3">
                        <div class="col-md-6">
                            <label class="form-label fw-semibold small text-secondary">Tên đăng nhập</label>
                            <input type="text" name="id" class="form-control bg-light" readonly="readonly"
                                   value="${fn:escapeXml(formUser.id)}">
                        </div>
                        <div class="col-md-6">
                            <label class="form-label fw-semibold small text-secondary">Mật khẩu</label>
                            <div class="input-group">
                                <input type="password" name="password" class="form-control" required="required"
                                       value="${fn:escapeXml(formUser.password)}">
                                <button class="btn btn-outline-secondary" type="button" onclick="togglePasswordInput(this)">
                                    <i class="bi bi-eye"></i>
                                </button>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label fw-semibold small text-secondary">Họ và tên</label>
                            <input type="text" name="fullname" class="form-control" required="required"
                                   value="${fn:escapeXml(formUser.fullname)}">
                        </div>
                        <div class="col-md-6">
                            <label class="form-label fw-semibold small text-secondary">Email</label>
                            <input type="email" name="email" class="form-control" required="required"
                                   value="${fn:escapeXml(formUser.email)}">
                        </div>
                    </div>
                    <div class="d-flex justify-content-between align-items-center mt-4 pt-3 border-top">
                        <a href="${pageContext.request.contextPath}/home" class="small text-secondary text-decoration-none fw-semibold">
                            <i class="bi bi-arrow-left me-1"></i>Về trang chủ
                        </a>
                        <button type="submit" class="btn btn-oe-primary">Lưu thay đổi</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>
