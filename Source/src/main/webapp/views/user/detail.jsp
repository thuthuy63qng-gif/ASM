<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>

<div class="mb-3">
    <a href="${pageContext.request.contextPath}/home" class="btn btn-sm btn-outline-secondary rounded-pill px-3">
        <i class="bi bi-arrow-left me-1"></i>Quay lại danh sách tiểu phẩm
    </a>
</div>

<div class="row g-4">
    <div class="col-lg-8">
        <div class="oe-player-card">
            <div class="ratio ratio-16x9 oe-player-stage">
                <iframe class="oe-yt-iframe"
                        src="https://www.youtube.com/embed/${fn:escapeXml(video.id)}?rel=0"
                        title="${fn:escapeXml(video.title)}"
                        referrerpolicy="strict-origin-when-cross-origin"></iframe>
            </div>
            <div class="p-4">
                <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-start gap-3 pb-3 border-bottom">
                    <div>
                        <span class="badge bg-danger-subtle text-danger-emphasis rounded-pill mb-2">
                            <i class="bi bi-play-circle me-1"></i>Online Entertainment
                        </span>
                        <h4 class="fw-bold mb-1 text-dark"><c:out value="${video.title}"/></h4>
                        <div class="d-flex flex-wrap align-items-center gap-3 text-muted small tabular-nums">
                            <span><i class="bi bi-eye me-1"></i><fmt:formatNumber value="${video.views}" pattern="#,###"/> lượt xem</span>
                            <span><i class="bi bi-heart-fill text-danger me-1"></i><span id="detailFavoriteCount">${favoriteCount}</span> lượt thích</span>
                        </div>
                    </div>
                    <div class="d-flex flex-wrap gap-2 flex-shrink-0">
                        <button type="button"
                                data-video-id="${fn:escapeXml(video.id)}"
                                onclick="toggleLike(this.getAttribute('data-video-id'), this)"
                                class="btn ${isLiked ? 'btn-oe-liked' : 'btn-oe-like'} px-3 py-2">
                            <c:choose>
                                <c:when test="${isLiked}"><i class="bi bi-heart-fill me-1"></i>Unlike</c:when>
                                <c:otherwise><i class="bi bi-hand-thumbs-up me-1"></i>Like</c:otherwise>
                            </c:choose>
                        </button>
                        <a href="${pageContext.request.contextPath}/share?id=${fn:escapeXml(video.id)}" class="btn btn-oe-share px-3 py-2">
                            <i class="bi bi-share me-1"></i>Share
                        </a>
                        <button type="button" onclick="copyCurrentLink()" class="btn btn-outline-secondary rounded-3 px-3 py-2" title="Sao chép liên kết">
                            <i class="bi bi-link-45deg"></i>
                        </button>
                    </div>
                </div>

                <div class="mt-3 p-3 bg-light rounded-3 border">
                    <div class="fw-bold small text-uppercase text-secondary mb-1">
                        <i class="bi bi-card-text me-1"></i>Mô tả tiểu phẩm
                    </div>
                    <p class="mb-0 text-dark small lh-lg" style="white-space: pre-line;"><c:out value="${video.description}"/></p>
                </div>
            </div>
        </div>
    </div>

    <div class="col-lg-4">
        <div class="card border rounded-4 shadow-sm overflow-hidden">
            <div class="card-header bg-white border-bottom py-3 px-4 d-flex align-items-center justify-content-between">
                <h6 class="fw-bold mb-0">
                    <i class="bi bi-clock-history me-2 text-danger"></i>Đã xem gần đây
                </h6>
                <span class="badge bg-light text-dark border rounded-pill">${fn:length(watchedVideos)}</span>
            </div>
            <div class="card-body p-3 d-flex flex-column gap-2">
                <c:choose>
                    <c:when test="${empty watchedVideos}">
                        <div class="text-center py-4 text-muted small">
                            <i class="bi bi-collection-play fs-4 d-block mb-2 text-secondary"></i>
                            Chưa có tiểu phẩm nào khác trong lịch sử xem.
                        </div>
                    </c:when>
                    <c:otherwise>
                        <c:forEach var="wv" items="${watchedVideos}">
                            <a href="${pageContext.request.contextPath}/detail?id=${fn:escapeXml(wv.id)}"
                               class="watched-item d-flex align-items-center gap-3 text-decoration-none text-dark">
                                <img class="watched-thumb"
                                     src="${fn:escapeXml(wv.resolvedPoster)}"
                                     onerror="this.src='https://img.youtube.com/vi/${fn:escapeXml(wv.id)}/hqdefault.jpg'"
                                     alt="${fn:escapeXml(wv.title)}">
                                <span class="d-block min-w-0 flex-grow-1">
                                    <span class="d-block fw-semibold small text-truncate">
                                        <c:out value="${wv.title}"/>
                                    </span>
                                    <span class="d-block text-muted mt-1 tabular-nums" style="font-size: 0.75rem;">
                                        <i class="bi bi-eye me-1"></i><fmt:formatNumber value="${wv.views}" pattern="#,###"/> lượt xem
                                    </span>
                                </span>
                            </a>
                        </c:forEach>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
</div>
