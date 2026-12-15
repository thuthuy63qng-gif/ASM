<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>

<c:if test="${not empty message}">
    <div class="alert alert-success alert-dismissible fade show rounded-3 shadow-sm" role="alert">
        <i class="bi bi-check-circle-fill me-2"></i><c:out value="${message}"/>
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
</c:if>
<c:if test="${not empty error}">
    <div class="alert alert-danger alert-dismissible fade show rounded-3 shadow-sm" role="alert">
        <i class="bi bi-exclamation-triangle-fill me-2"></i><c:out value="${error}"/>
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
</c:if>

<c:if test="${currentPage == 1 and empty keyword and not empty videos}">
    <c:set var="spotlight" value="${videos[0]}"/>
    <section class="oe-hero-banner p-4 p-lg-5 mb-4">
        <div class="oe-hero-backdrop" style="background-image: url('${fn:escapeXml(spotlight.resolvedPoster)}');"></div>
        <div class="row align-items-center g-4 oe-hero-content">
            <div class="col-lg-7">
                <span class="oe-hero-badge mb-3">
                    <i class="bi bi-fire text-warning"></i>#1 Thịnh hành tuần này
                </span>
                <h2 class="fw-bold text-white mb-2 lh-sm">
                    <c:out value="${spotlight.title}"/>
                </h2>
                <p class="text-white-50 mb-4" style="max-width: 560px;">
                    <c:out value="${spotlight.description}"/>
                </p>
                <div class="d-flex flex-wrap align-items-center gap-2">
                    <a href="${pageContext.request.contextPath}/detail?id=${fn:escapeXml(spotlight.id)}"
                       class="btn btn-oe-primary">
                        <i class="bi bi-play-fill me-1"></i>Xem ngay
                    </a>
                    <c:set var="spotlightLiked" value="${likedIds.contains(spotlight.id)}"/>
                    <button type="button"
                            data-video-id="${fn:escapeXml(spotlight.id)}"
                            onclick="toggleLike(this.getAttribute('data-video-id'), this)"
                            class="btn ${spotlightLiked ? 'btn-oe-liked' : 'btn-oe-like'} py-2 px-3">
                        <c:choose>
                            <c:when test="${spotlightLiked}"><i class="bi bi-heart-fill me-1"></i>Unlike</c:when>
                            <c:otherwise><i class="bi bi-hand-thumbs-up me-1"></i>Like</c:otherwise>
                        </c:choose>
                    </button>
                    <a href="${pageContext.request.contextPath}/share?id=${fn:escapeXml(spotlight.id)}"
                       class="btn btn-outline-light rounded-3 px-3 py-2">
                        <i class="bi bi-share me-1"></i>Share
                    </a>
                    <span class="ms-sm-2 text-white-50 small tabular-nums">
                        <i class="bi bi-eye me-1"></i><fmt:formatNumber value="${spotlight.views}" pattern="#,###"/> lượt xem
                    </span>
                </div>
            </div>
            <div class="col-lg-5">
                <a href="${pageContext.request.contextPath}/detail?id=${fn:escapeXml(spotlight.id)}"
                   class="oe-hero-thumb d-block text-decoration-none">
                    <img src="${fn:escapeXml(spotlight.resolvedPoster)}"
                         onerror="this.src='https://img.youtube.com/vi/${fn:escapeXml(spotlight.id)}/hqdefault.jpg'"
                         alt="${fn:escapeXml(spotlight.title)}">
                    <span class="oe-hero-play">
                        <span class="oe-hero-play-btn"><i class="bi bi-play-fill"></i></span>
                    </span>
                </a>
            </div>
        </div>
    </section>
</c:if>

<div class="oe-page-header d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-3 mb-4">
    <div>
        <h4 class="fw-bold mb-1 oe-text-ink">
            <i class="bi bi-stars text-danger me-2"></i>Tiểu phẩm nổi bật
            <c:if test="${not empty keyword}">
                <span class="fw-normal oe-text-muted fs-6">— "<c:out value="${keyword}"/>"</span>
            </c:if>
        </h4>
        <p class="oe-text-muted small mb-0">
            Tuyển tập tiểu phẩm hài đặc sắc, sắp xếp theo lượt xem cao nhất.
        </p>
    </div>
    <div class="d-flex align-items-center gap-2 flex-shrink-0">
        <c:if test="${not empty keyword}">
            <a href="${pageContext.request.contextPath}/home" class="btn btn-sm btn-oe-soft px-3">
                <i class="bi bi-x-lg me-1"></i>Xóa lọc
            </a>
        </c:if>
        <span class="oe-pill-stat tabular-nums">
            Trang ${currentPage} / ${totalPages} • ${totalVideos} video
        </span>
    </div>
</div>

<c:choose>
    <c:when test="${empty videos}">
        <div class="oe-empty-card text-center py-5 px-3">
            <div class="oe-auth-icon mx-auto mb-3"><i class="bi bi-film"></i></div>
            <h6 class="fw-bold oe-text-ink">Không tìm thấy tiểu phẩm phù hợp</h6>
            <p class="oe-text-muted small mb-3">Hãy thử tìm với từ khóa khác hoặc quay lại danh sách đầy đủ.</p>
            <a href="${pageContext.request.contextPath}/home" class="btn btn-oe-primary btn-sm">Xem tất cả tiểu phẩm</a>
        </div>
    </c:when>
    <c:otherwise>
        <div class="row row-cols-1 row-cols-md-2 row-cols-lg-3 g-4">
            <c:forEach var="v" items="${videos}" varStatus="st">
                <c:set var="isLiked" value="${likedIds.contains(v.id)}"/>
                <div class="col">
                    <div class="video-card h-100 d-flex flex-column">
                        <a href="${pageContext.request.contextPath}/detail?id=${fn:escapeXml(v.id)}" class="video-poster-wrap d-block text-decoration-none">
                            <img src="${fn:escapeXml(v.resolvedPoster)}"
                                 onerror="this.src='https://img.youtube.com/vi/${fn:escapeXml(v.id)}/hqdefault.jpg'"
                                 alt="${fn:escapeXml(v.title)}">
                            <c:if test="${currentPage == 1 and empty keyword and st.first}">
                                <span class="oe-poster-badge"><i class="bi bi-fire me-1"></i>TOP #1</span>
                            </c:if>
                            <span class="play-overlay">
                                <i class="bi bi-play-fill"></i>
                            </span>
                        </a>
                        <div class="p-3 flex-grow-1">
                            <a href="${pageContext.request.contextPath}/detail?id=${fn:escapeXml(v.id)}" class="video-title-link mb-1">
                                <c:out value="${v.title}"/>
                            </a>
                            <p class="video-desc-clamp mb-0">
                                <c:out value="${v.description}"/>
                            </p>
                        </div>
                        <div class="video-card-footer px-3 py-2 d-flex justify-content-between align-items-center">
                            <span class="oe-text-muted small tabular-nums">
                                <i class="bi bi-eye me-1"></i><fmt:formatNumber value="${v.views}" pattern="#,###"/>
                            </span>
                            <div class="d-flex gap-2">
                                <button type="button"
                                        data-video-id="${fn:escapeXml(v.id)}"
                                        onclick="toggleLike(this.getAttribute('data-video-id'), this)"
                                        class="btn ${isLiked ? 'btn-oe-liked' : 'btn-oe-like'}">
                                    <c:choose>
                                        <c:when test="${isLiked}"><i class="bi bi-heart-fill me-1"></i>Unlike</c:when>
                                        <c:otherwise><i class="bi bi-hand-thumbs-up me-1"></i>Like</c:otherwise>
                                    </c:choose>
                                </button>
                                <a href="${pageContext.request.contextPath}/share?id=${fn:escapeXml(v.id)}" class="btn btn-oe-share">
                                    <i class="bi bi-share me-1"></i>Share
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>

        <c:url var="firstUrl" value="/home">
            <c:if test="${not empty keyword}"><c:param name="keyword" value="${keyword}"/></c:if>
            <c:param name="page" value="1"/>
        </c:url>
        <c:url var="prevUrl" value="/home">
            <c:if test="${not empty keyword}"><c:param name="keyword" value="${keyword}"/></c:if>
            <c:param name="page" value="${currentPage - 1}"/>
        </c:url>
        <c:url var="nextUrl" value="/home">
            <c:if test="${not empty keyword}"><c:param name="keyword" value="${keyword}"/></c:if>
            <c:param name="page" value="${currentPage + 1}"/>
        </c:url>
        <c:url var="lastUrl" value="/home">
            <c:if test="${not empty keyword}"><c:param name="keyword" value="${keyword}"/></c:if>
            <c:param name="page" value="${totalPages}"/>
        </c:url>

        <div class="oe-pager d-flex flex-wrap justify-content-center align-items-center gap-2 mt-4 pt-3">
            <a class="btn btn-sm ${currentPage <= 1 ? 'disabled' : ''}" href="${firstUrl}" title="Trang đầu">
                <i class="bi bi-chevron-double-left"></i>
            </a>
            <a class="btn btn-sm ${currentPage <= 1 ? 'disabled' : ''}" href="${prevUrl}" title="Trang trước">
                <i class="bi bi-chevron-left"></i>
            </a>
            <c:forEach begin="1" end="${totalPages}" var="p">
                <c:url var="pageUrl" value="/home">
                    <c:if test="${not empty keyword}"><c:param name="keyword" value="${keyword}"/></c:if>
                    <c:param name="page" value="${p}"/>
                </c:url>
                <a class="btn btn-sm tabular-nums ${p == currentPage ? 'active-page' : ''}" href="${pageUrl}">${p}</a>
            </c:forEach>
            <a class="btn btn-sm ${currentPage >= totalPages ? 'disabled' : ''}" href="${nextUrl}" title="Trang sau">
                <i class="bi bi-chevron-right"></i>
            </a>
            <a class="btn btn-sm ${currentPage >= totalPages ? 'disabled' : ''}" href="${lastUrl}" title="Trang cuối">
                <i class="bi bi-chevron-double-right"></i>
            </a>
        </div>
    </c:otherwise>
</c:choose>
