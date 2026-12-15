<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>

<div class="row justify-content-center py-4">
    <div class="col-lg-10 col-xl-9">
        <div class="oe-auth-card">
            <div class="row g-0">
                <div class="col-lg-5 oe-split-aside d-none d-lg-flex flex-column justify-content-between p-4 p-xl-5">
                    <div class="position-relative">
                        <div class="d-flex align-items-center gap-2 mb-4">
                            <span class="oe-brand-mark"><i class="bi bi-play-fill"></i></span>
                            <span class="fw-bold text-white">OE CINEMA</span>
                        </div>
                        <h4 class="fw-bold text-white lh-base mb-2">
                            Thưởng thức tiểu phẩm hài không giới hạn
                        </h4>
                        <p class="text-white-50 small mb-4">
                            Đăng nhập để lưu danh sách yêu thích, đồng bộ lịch sử xem và chia sẻ niềm vui cùng bạn bè.
                        </p>
                        <div class="d-flex flex-column gap-2">
                            <div class="oe-split-feature">
                                <i class="bi bi-heart-fill text-danger fs-5"></i>
                                <span>Lưu &amp; quản lý kho tiểu phẩm yêu thích</span>
                            </div>
                            <div class="oe-split-feature">
                                <i class="bi bi-clock-history text-warning fs-5"></i>
                                <span>Theo dõi lịch sử tiểu phẩm đã xem</span>
                            </div>
                            <div class="oe-split-feature">
                                <i class="bi bi-send-check text-info fs-5"></i>
                                <span>Chia sẻ nhanh qua email chỉ với 1 chạm</span>
                            </div>
                        </div>
                    </div>
                    <div class="position-relative small text-white-50 pt-4">
                        &copy; 2026 Online Entertainment Studio
                    </div>
                </div>

                <div class="col-lg-7">
                    <div class="p-4 p-md-5">
                        <div class="d-flex align-items-center gap-3 mb-4">
                            <span class="oe-auth-icon"><i class="bi bi-person-lock"></i></span>
                            <div>
                                <h4 class="fw-bold mb-0 oe-text-ink">Đăng nhập</h4>
                                <p class="oe-text-muted small mb-0">Chào mừng bạn quay lại Online Entertainment.</p>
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
                                <label class="form-label fw-semibold small oe-text-secondary">Username</label>
                                <input type="text" id="loginUsername" name="username" class="form-control" required="required"
                                       value="${fn:escapeXml(username)}" placeholder="Nhập tên đăng nhập">
                            </div>
                            <div class="mb-3">
                                <div class="d-flex justify-content-between align-items-center mb-1">
                                    <label class="form-label fw-semibold small oe-text-secondary mb-0">Password</label>
                                    <a href="${pageContext.request.contextPath}/forgot-password" class="small text-decoration-none oe-text-muted">Quên mật khẩu?</a>
                                </div>
                                <div class="input-group">
                                    <input type="password" id="loginPassword" name="password" class="form-control" required="required"
                                           value="${fn:escapeXml(password)}" placeholder="••••••••">
                                    <button class="btn" type="button" onclick="togglePasswordInput(this)" title="Hiện/Ẩn mật khẩu">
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
                                <label class="form-check-label small oe-text-secondary" for="rememberCheck">
                                    Ghi nhớ đăng nhập (Remember me)
                                </label>
                            </div>
                            <div class="d-grid mb-3">
                                <button type="submit" class="btn btn-oe-primary py-2">
                                    <i class="bi bi-box-arrow-in-right me-1"></i>Đăng nhập
                                </button>
                            </div>
                        </form>

                        <div class="small oe-text-muted mb-3">
                            Chưa có tài khoản?
                            <a href="${pageContext.request.contextPath}/register" class="fw-bold text-danger text-decoration-none">Đăng ký ngay</a>
                        </div>

                        <div class="oe-demo-box">
                            <div class="small fw-semibold oe-text-secondary mb-2">
                                <i class="bi bi-lightning-charge-fill text-warning me-1"></i>Tài khoản dùng thử nhanh (Demo)
                            </div>
                            <div class="d-flex flex-wrap gap-2">
                                <button type="button" class="oe-sample-chip" onclick="fillSampleAccount('quantri', '123456')">
                                    <i class="bi bi-shield-check me-1 text-danger"></i>Admin: quantri
                                </button>
                                <button type="button" class="oe-sample-chip" onclick="fillSampleAccount('khoapn', '123456')">
                                    <i class="bi bi-person me-1 text-info"></i>User: khoapn
                                </button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
