<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>

<div class="oe-page-header d-flex flex-column flex-sm-row justify-content-between align-items-sm-center gap-3 mb-4">
    <div>
        <h4 class="fw-bold mb-1"><i class="bi bi-heart-fill text-danger me-2"></i>Tiểu phẩm yêu thích</h4>
        <p class="text-muted small mb-0">Các tiểu phẩm bạn đã đánh dấu yêu thích để xem lại nhanh.</p>
    </div>
    <div class="d-flex align-items-center gap-2">
        <span class="badge bg-light text-dark border px-3 py-2 fw-semibold tabular-nums">
            ${fn:length(favorites)} tiểu phẩm
        </span>
        <a href="${pageContext.request.contextPath}/home" class="btn btn-sm btn-outline-secondary rounded-3">
            <i class="bi bi-arrow-left me-1"></i>Về trang chủ
        </a>
    </div>
</div>

<c:choose>
    <c:when test="${empty favorites}">
        <div class="text-center py-5 bg-white rounded-4 border shadow-sm">
            <div class="oe-auth-icon mx-auto mb-3"><i class="bi bi-heart"></i></div>
            <h6 class="fw-bold">Danh sách yêu thích đang trống</h6>
            <p class="text-muted small mb-3">Hãy bấm Like ở tiểu phẩm bạn thích trên trang chủ để lưu tại đây.</p>
            <a href="${pageContext.request.contextPath}/home" class="btn btn-oe-primary btn-sm">Khám phá tiểu phẩm</a>
        </div>
    </c:when>
    <c:otherwise>
        <div id="favorites-grid" class="row row-cols-1 row-cols-md-2 row-cols-lg-3 g-4">
            <c:forEach var="fav" items="${favorites}">
                <div class="col favorite-card-col">
                    <div class="video-card h-100 d-flex flex-column">
                        <a href="${pageContext.request.contextPath}/detail?id=${fn:escapeXml(fav.video.id)}" class="video-poster-wrap d-block text-decoration-none">
                            <img src="${fn:escapeXml(fav.video.resolvedPoster)}"
                                 onerror="this.src='https://img.youtube.com/vi/${fn:escapeXml(fav.video.id)}/hqdefault.jpg'"
                                 alt="${fn:escapeXml(fav.video.title)}">
                            <span class="play-overlay">
                                <i class="bi bi-play-fill"></i>
                            </span>
                            <span class="views-badge tabular-nums">
                                <i class="bi bi-calendar-heart me-1"></i><fmt:formatDate value="${fav.likeDate}" pattern="dd/MM/yyyy"/>
                            </span>
                        </a>
                        <div class="p-3 flex-grow-1">
                            <a href="${pageContext.request.contextPath}/detail?id=${fn:escapeXml(fav.video.id)}" class="video-title-link mb-1">
                                <c:out value="${fav.video.title}"/>
                            </a>
                            <p class="video-desc-clamp mb-0">
                                <c:out value="${fav.video.description}"/>
                            </p>
                        </div>
                        <div class="video-card-footer px-3 py-2 d-flex justify-content-between align-items-center">
                            <span class="text-muted small tabular-nums">
                                <i class="bi bi-eye me-1"></i><fmt:formatNumber value="${fav.video.views}" pattern="#,###"/>
                            </span>
                            <div class="d-flex gap-2">
                                <button type="button"
                                        data-video-id="${fn:escapeXml(fav.video.id)}"
                                        onclick="toggleLike(this.getAttribute('data-video-id'), this, true)"
                                        class="btn btn-oe-liked">
                                    <i class="bi bi-heart-fill me-1"></i>Unlike
                                </button>
                                <a href="${pageContext.request.contextPath}/share?id=${fn:escapeXml(fav.video.id)}" class="btn btn-oe-share">
                                    <i class="bi bi-share me-1"></i>Share
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </c:otherwise>
</c:choose>
