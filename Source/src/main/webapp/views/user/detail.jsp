<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>

<div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-3">
    <a href="${pageContext.request.contextPath}/home" class="btn btn-sm btn-oe-soft rounded-pill px-3">
        <i class="bi bi-arrow-left me-1"></i>Quay lại danh sách tiểu phẩm
    </a>
    <button type="button" onclick="toggleTheaterMode(this)" class="btn btn-sm btn-oe-soft rounded-pill px-3 d-none d-lg-inline-flex align-items-center">
        <i class="bi bi-aspect-ratio me-1"></i>Chế độ rạp
    </button>
</div>

<div id="oeDetailTheaterRow" class="row g-4 oe-theater-row">
    <div class="col-lg-8 oe-detail-main-col">
        <div class="oe-player-card">
            <div class="ratio ratio-16x9 oe-player-stage">
                <iframe class="oe-yt-iframe"
                        src="https://www.youtube.com/embed/${fn:escapeXml(video.id)}?rel=0"
                        title="${fn:escapeXml(video.title)}"></iframe>
            </div>
            <div class="p-4">
                <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-start gap-3 pb-3 border-bottom">
                    <div>
                        <span class="badge bg-danger-subtle text-danger-emphasis rounded-pill mb-2 px-3 py-1">
                            <i class="bi bi-play-circle-fill me-1"></i>Online Entertainment
                        </span>
                        <h4 class="fw-bold mb-2 oe-text-ink"><c:out value="${video.title}"/></h4>
                        <div class="d-flex flex-wrap align-items-center gap-3 oe-text-muted small tabular-nums">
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
                        <button type="button" onclick="copyCurrentLink()" class="btn btn-oe-soft px-3 py-2" title="Sao chép liên kết">
                            <i class="bi bi-link-45deg me-1"></i>Copy
                        </button>
                    </div>
                </div>

                <div class="mt-3 p-3 oe-desc-box">
                    <div class="fw-bold small text-uppercase oe-text-secondary mb-1" style="letter-spacing: 0.04em;">
                        <i class="bi bi-card-text me-1 text-danger"></i>Mô tả tiểu phẩm
                    </div>
                    <p class="mb-0 oe-text-secondary small lh-lg" style="white-space: pre-line;"><c:out value="${video.description}"/></p>
                </div>
            </div>
        </div>
    </div>

    <div class="col-lg-4 oe-detail-side-col">
        <div class="oe-watched-card">
            <div class="border-bottom py-3 px-4 d-flex align-items-center justify-content-between">
                <h6 class="fw-bold mb-0 oe-text-ink">
                    <i class="bi bi-clock-history me-2 text-danger"></i>Đã xem gần đây
                </h6>
                <span class="oe-pill-stat py-1 px-2 tabular-nums">${fn:length(watchedVideos)}</span>
            </div>
            <div class="p-3 oe-watched-list d-flex flex-column gap-2">
                <c:choose>
                    <c:when test="${empty watchedVideos}">
                        <div class="text-center py-4 oe-text-muted small">
                            <i class="bi bi-collection-play fs-3 d-block mb-2 opacity-75"></i>
                            Chưa có tiểu phẩm nào khác trong lịch sử xem.
                        </div>
                    </c:when>
                    <c:otherwise>
                        <c:forEach var="wv" items="${watchedVideos}">
                            <a href="${pageContext.request.contextPath}/detail?id=${fn:escapeXml(wv.id)}"
                               class="watched-item d-flex align-items-center gap-3 text-decoration-none">
                                <span class="watched-thumb-wrap">
                                    <img class="watched-thumb"
                                         src="${fn:escapeXml(wv.resolvedPoster)}"
                                         onerror="this.src='https://img.youtube.com/vi/${fn:escapeXml(wv.id)}/hqdefault.jpg'"
                                         alt="${fn:escapeXml(wv.title)}">
                                </span>
                                <span class="d-block min-w-0 flex-grow-1">
                                    <span class="d-block fw-semibold small oe-text-ink text-truncate">
                                        <c:out value="${wv.title}"/>
                                    </span>
                                    <span class="d-block oe-text-muted mt-1 tabular-nums" style="font-size: 0.75rem;">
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
