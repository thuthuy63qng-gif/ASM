<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>

<div class="row justify-content-center py-4">
    <div class="col-lg-11 col-xl-10">
        <div class="oe-auth-card">
            <div class="row g-0">
                <div class="col-lg-4 oe-split-aside d-none d-lg-flex flex-column justify-content-between p-4 p-xl-5">
                    <div class="position-relative">
                        <div class="d-flex align-items-center gap-2 mb-4">
                            <span class="oe-brand-mark"><i class="bi bi-play-fill"></i></span>
                            <span class="fw-bold text-white">OE CINEMA</span>
                        </div>
                        <h4 class="fw-bold text-white lh-base mb-2">Tham gia cộng đồng khán giả OE</h4>
                        <p class="text-white-50 small mb-4">
                            Chỉ mất 30 giây để tạo tài khoản miễn phí và cá nhân hóa trải nghiệm giải trí của bạn.
                        </p>
                        <div class="d-flex flex-column gap-2">
                            <div class="oe-split-feature">
                                <i class="bi bi-collection-play-fill text-danger fs-5"></i>
                                <span>Xem video chuẩn HD mượt mà</span>
                            </div>
                            <div class="oe-split-feature">
                                <i class="bi bi-envelope-heart text-warning fs-5"></i>
                                <span>Nhận email chào mừng tự động</span>
                            </div>
                        </div>
                    </div>
                    <div class="position-relative small text-white-50 pt-4">
                        Đã có tài khoản? <a href="${pageContext.request.contextPath}/login" class="text-white fw-semibold">Đăng nhập</a>
                    </div>
                </div>

                <div class="col-lg-8">
                    <div class="p-4 p-md-5">
                        <div class="d-flex align-items-center gap-3 mb-4">
                            <span class="oe-auth-icon"><i class="bi bi-person-plus"></i></span>
                            <div>
                                <h4 class="fw-bold mb-0 oe-text-ink">Đăng ký tài khoản</h4>
                                <p class="oe-text-muted small mb-0">Tạo tài khoản mới để lưu và chia sẻ các tiểu phẩm yêu thích.</p>
                            </div>
                        </div>

                        <c:if test="${not empty message}">
                            <div class="alert alert-success small rounded-3 d-flex flex-column flex-sm-row align-items-sm-center justify-content-between gap-2">
                                <div><i class="bi bi-check-circle-fill me-2"></i><c:out value="${message}"/></div>
                                <a href="${pageContext.request.contextPath}/login?username=${fn:escapeXml(registeredUsername)}"
                                   class="btn btn-sm btn-success rounded-pill px-3 flex-shrink-0">
                                    Đăng nhập ngay <i class="bi bi-arrow-right ms-1"></i>
                                </a>
                            </div>
                        </c:if>
                        <c:if test="${not empty error}">
                            <div class="alert alert-danger small rounded-3"><i class="bi bi-exclamation-triangle-fill me-2"></i><c:out value="${error}"/></div>
                        </c:if>

                        <form action="${pageContext.request.contextPath}/register" method="post">
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <label class="form-label fw-semibold small oe-text-secondary">Username</label>
                                    <input type="text" name="id" class="form-control" required="required"
                                           value="${fn:escapeXml(id)}" placeholder="Ví dụ: minhquan99">
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label fw-semibold small oe-text-secondary">Password</label>
                                    <div class="input-group">
                                        <input type="password" name="password" class="form-control" required="required"
                                               placeholder="Tối thiểu 4 ký tự">
                                        <button class="btn" type="button" onclick="togglePasswordInput(this)" title="Hiện/Ẩn mật khẩu">
                                            <i class="bi bi-eye"></i>
                                        </button>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label fw-semibold small oe-text-secondary">Fullname</label>
                                    <input type="text" name="fullname" class="form-control" required="required"
                                           value="${fn:escapeXml(fullname)}" placeholder="Nguyễn Văn A">
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label fw-semibold small oe-text-secondary">Email Address</label>
                                    <input type="email" name="email" class="form-control" required="required"
                                           value="${fn:escapeXml(email)}" placeholder="example@gmail.com">
                                </div>
                            </div>
                            <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mt-4 pt-3 border-top">
                                <a href="${pageContext.request.contextPath}/login" class="small oe-text-muted text-decoration-none fw-semibold">
                                    <i class="bi bi-arrow-left me-1"></i>Đã có tài khoản? Đăng nhập
                                </a>
                                <button type="submit" class="btn btn-oe-primary">
                                    <i class="bi bi-person-check me-1"></i>Tạo tài khoản
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
