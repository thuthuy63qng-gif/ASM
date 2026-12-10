<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>

<div class="mb-3">
    <a href="${pageContext.request.contextPath}/home" class="text-decoration-none text-secondary small fw-semibold">
        <i class="bi bi-arrow-left me-1"></i>Quay lại danh sách tiểu phẩm
    </a>
</div>

<div class="row g-4">
    <div class="col-lg-8">
        <div class="card border rounded-4 overflow-hidden shadow-sm">
            <div class="ratio ratio-16x9 bg-dark">
                <iframe class="oe-yt-iframe"
                        src="https://www.youtube.com/embed/${fn:escapeXml(video.id)}?rel=0"
                        title="${fn:escapeXml(video.title)}"></iframe>
            </div>
            <div class="card-body p-4">
                <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-start gap-3 pb-3 border-bottom">
                    <div>
                        <h4 class="fw-bold mb-1 text-dark"><c:out value="${video.title}"/></h4>
                        <div class="text-muted small">
                            <i class="bi bi-eye me-1"></i><fmt:formatNumber value="${video.views}" pattern="#,###"/> lượt xem
                        </div>
                    </div>
                    <div class="d-flex gap-2 flex-shrink-0">
                        <button type="button"
                                onclick="toggleLike('${fn:escapeXml(video.id)}', this)"
                                class="btn ${isLiked ? 'btn-oe-liked' : 'btn-oe-like'} px-3 py-2">
                            <c:choose>
                                <c:when test="${isLiked}"><i class="bi bi-heart-fill me-1"></i>Unlike</c:when>
                                <c:otherwise><i class="bi bi-hand-thumbs-up me-1"></i>Like</c:otherwise>
                            </c:choose>
                        </button>
                        <a href="${pageContext.request.contextPath}/share?id=${fn:escapeXml(video.id)}" class="btn btn-oe-share px-3 py-2">
                            <i class="bi bi-share me-1"></i>Share
                        </a>
                    </div>
                </div>

                <div class="mt-3 p-3 bg-light rounded-3">
                    <div class="fw-semibold small text-uppercase text-secondary mb-1">Mô tả tiểu phẩm</div>
                    <p class="mb-0 text-dark small lh-lg" style="white-space: pre-line;"><c:out value="${video.description}"/></p>
                </div>
            </div>
        </div>
    </div>

    <div class="col-lg-4">
        <div class="card border rounded-4 shadow-sm">
            <div class="card-header bg-white border-bottom py-3 px-4">
                <h6 class="fw-bold mb-0">
                    <i class="bi bi-clock-history me-2 text-secondary"></i>Đã xem gần đây
                </h6>
            </div>
            <div class="card-body p-3 d-flex flex-column gap-2">
                <c:choose>
                    <c:when test="${empty watchedVideos}">
                        <div class="text-center py-4 text-muted small">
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
                                <span class="d-block min-w-0">
                                    <span class="d-block fw-semibold small text-truncate" style="max-width: 195px;">
                                        <c:out value="${wv.title}"/>
                                    </span>
                                    <span class="d-block text-muted mt-1" style="font-size: 0.75rem;">
                                        <fmt:formatNumber value="${wv.views}" pattern="#,###"/> lượt xem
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
