<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>

<div class="oe-page-header d-flex flex-column flex-sm-row justify-content-between align-items-sm-center gap-2 mb-4">
    <div>
        <h4 class="fw-bold mb-1">Tiểu phẩm yêu thích</h4>
        <p class="text-muted small mb-0">Các tiểu phẩm bạn đã đánh dấu yêu thích để xem lại nhanh.</p>
    </div>
    <a href="${pageContext.request.contextPath}/home" class="btn btn-sm btn-outline-secondary rounded-3">
        <i class="bi bi-arrow-left me-1"></i>Về trang chủ
    </a>
</div>

<c:choose>
    <c:when test="${empty favorites}">
        <div class="text-center py-5 bg-white rounded-4 border">
            <i class="bi bi-heart fs-1 text-secondary"></i>
            <h6 class="fw-bold mt-3">Danh sách yêu thích đang trống</h6>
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
                            <span class="views-badge">
                                <fmt:formatDate value="${fav.likeDate}" pattern="dd/MM/yyyy"/>
                            </span>
                        </a>
                        <div class="p-3 flex-grow-1">
                            <a href="${pageContext.request.contextPath}/detail?id=${fn:escapeXml(fav.video.id)}" class="video-title-link">
                                <c:out value="${fav.video.title}"/>
                            </a>
                        </div>
                        <div class="px-3 pb-3 pt-1 d-flex justify-content-end gap-2">
                            <button type="button"
                                    onclick="toggleLike('${fn:escapeXml(fav.video.id)}', this, true)"
                                    class="btn btn-oe-liked">
                                <i class="bi bi-heart-fill me-1"></i>Unlike
                            </button>
                            <a href="${pageContext.request.contextPath}/share?id=${fn:escapeXml(fav.video.id)}" class="btn btn-oe-share">
                                <i class="bi bi-share me-1"></i>Share
                            </a>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </c:otherwise>
</c:choose>
