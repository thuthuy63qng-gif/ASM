<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>

<div class="row justify-content-center py-4">
    <div class="col-md-7 col-lg-5">
        <div class="oe-auth-card">
            <div class="p-4 p-md-5">
                <div class="d-flex align-items-center gap-3 mb-4">
                    <span class="oe-auth-icon"><i class="bi bi-person-lock"></i></span>
                    <div>
                        <h4 class="fw-bold mb-0">Đăng nhập</h4>
                        <p class="text-muted small mb-0">Chào mừng bạn quay lại Online Entertainment.</p>
                    </div>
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
                        <input type="text" id="loginUsername" name="username" class="form-control" required="required"
                               value="${fn:escapeXml(username)}" placeholder="Nhập username">
                    </div>
                    <div class="mb-3">
                        <div class="d-flex justify-content-between align-items-center mb-1">
                            <label class="form-label fw-semibold small text-secondary mb-0">Mật khẩu</label>
                            <a href="${pageContext.request.contextPath}/forgot-password" class="small text-decoration-none text-secondary">Quên mật khẩu?</a>
                        </div>
                        <div class="input-group">
                            <input type="password" id="loginPassword" name="password" class="form-control" required="required"
                                   value="${fn:escapeXml(password)}" placeholder="••••••••">
                            <button class="btn btn-outline-secondary" type="button" onclick="togglePasswordInput(this)" title="Hiện/Ẩn mật khẩu">
                                <i class="bi bi-eye"></i>
                            </button>
                        </div>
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
                        <button type="submit" class="btn btn-oe-primary py-2">
                            <i class="bi bi-box-arrow-in-right me-1"></i>Đăng nhập
                        </button>
                    </div>
                </form>

                <div class="border-top pt-3 mt-3 small text-muted">
                    <div class="mb-2">
                        Chưa có tài khoản?
                        <a href="${pageContext.request.contextPath}/register" class="fw-bold text-danger text-decoration-none">Đăng ký ngay</a>
                    </div>
                    <div class="d-flex flex-wrap align-items-center gap-2">
                        <span>Dùng thử nhanh:</span>
                        <button type="button" class="oe-sample-chip" onclick="fillSampleAccount('quantri', '123456')">
                            <i class="bi bi-shield-check me-1"></i>Admin: quantri
                        </button>
                        <button type="button" class="oe-sample-chip" onclick="fillSampleAccount('khoapn', '123456')">
                            <i class="bi bi-person me-1"></i>User: khoapn
                        </button>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
