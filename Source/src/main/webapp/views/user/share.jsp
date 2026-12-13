<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>

<div class="row justify-content-center py-3">
    <div class="col-md-8 col-lg-6">
        <div class="oe-auth-card">
            <div class="p-4 p-md-5">
                <div class="d-flex align-items-center gap-3 mb-4">
                    <span class="oe-auth-icon"><i class="bi bi-send"></i></span>
                    <div>
                        <h4 class="fw-bold mb-0">Chia sẻ tiểu phẩm</h4>
                        <p class="text-muted small mb-0">Gửi liên kết xem video đến đồng nghiệp hoặc bạn bè qua email.</p>
                    </div>
                </div>

                <div class="d-flex align-items-center gap-3 p-3 mb-4 bg-light rounded-3 border">
                    <img src="${fn:escapeXml(video.resolvedPoster)}"
                         onerror="this.src='https://img.youtube.com/vi/${fn:escapeXml(video.id)}/hqdefault.jpg'"
                         style="width: 112px; height: 64px; object-fit: cover; border-radius: 8px;" alt="Poster">
                    <div class="min-w-0">
                        <div class="fw-bold text-dark small text-truncate"><c:out value="${video.title}"/></div>
                        <div class="text-muted tabular-nums mt-1" style="font-size: 0.78rem;">
                            <i class="bi bi-eye me-1"></i><fmt:formatNumber value="${video.views}" pattern="#,###"/> lượt xem
                        </div>
                    </div>
                </div>

                <c:if test="${not empty message}">
                    <div class="alert alert-success small rounded-3"><i class="bi bi-check-circle-fill me-2"></i><c:out value="${message}"/></div>
                </c:if>
                <c:if test="${not empty error}">
                    <div class="alert alert-danger small rounded-3"><i class="bi bi-exclamation-triangle-fill me-2"></i><c:out value="${error}"/></div>
                </c:if>

                <form action="${pageContext.request.contextPath}/share" method="post">
                    <input type="hidden" name="videoId" value="${fn:escapeXml(video.id)}">
                    <div class="mb-4">
                        <label class="form-label fw-semibold small text-secondary">Email người nhận</label>
                        <input type="text" name="emails" class="form-control" required="required"
                               value="${fn:escapeXml(emails)}"
                               placeholder="friend1@gmail.com; friend2@gmail.com">
                        <div class="form-text">Nhập một hoặc nhiều email, cách nhau bởi dấu phẩy (,) hoặc chấm phẩy (;).</div>
                    </div>
                    <div class="d-flex justify-content-between align-items-center pt-3 border-top">
                        <a href="${pageContext.request.contextPath}/detail?id=${fn:escapeXml(video.id)}"
                           class="text-decoration-none text-secondary small fw-semibold">
                            <i class="bi bi-arrow-left me-1"></i>Quay lại video
                        </a>
                        <button type="submit" class="btn btn-oe-primary">
                            <i class="bi bi-send me-1"></i>Gửi liên kết
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>
