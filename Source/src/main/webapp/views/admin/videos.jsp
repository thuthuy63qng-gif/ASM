<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>

<div class="d-flex flex-column flex-sm-row justify-content-between align-items-sm-center gap-2 mb-3">
    <div>
        <h4 class="fw-bold mb-1">Quản lý Tiểu phẩm</h4>
        <p class="text-muted small mb-0">Thêm mới, chỉnh sửa thông tin và quản lý trạng thái hiển thị video.</p>
    </div>
    <span class="badge bg-white text-dark border px-3 py-2 fw-semibold tabular-nums">
        Tổng: ${totalVideos} videos
    </span>
</div>

<c:if test="${not empty message}">
    <div class="alert alert-success alert-dismissible fade show small rounded-3">
        <i class="bi bi-check-circle-fill me-2"></i><c:out value="${message}"/>
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
</c:if>
<c:if test="${not empty error}">
    <div class="alert alert-danger alert-dismissible fade show small rounded-3">
        <i class="bi bi-exclamation-triangle-fill me-2"></i><c:out value="${error}"/>
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
</c:if>

<ul class="nav nav-tabs oe-admin-tabs" role="tablist">
    <li class="nav-item">
        <button class="nav-link text-uppercase ${activeTab == 'edition' ? 'active' : ''}"
                data-bs-toggle="tab" data-bs-target="#videoEditionTab" type="button">
            <i class="bi bi-pencil-square me-1"></i>VIDEO EDITION
        </button>
    </li>
    <li class="nav-item">
        <button class="nav-link text-uppercase ${activeTab == 'list' ? 'active' : ''}"
                data-bs-toggle="tab" data-bs-target="#videoListTab" type="button">
            <i class="bi bi-collection-play me-1"></i>VIDEO LIST
        </button>
    </li>
</ul>

<div class="tab-content oe-admin-panel p-4">
    <div class="tab-pane fade ${activeTab == 'edition' ? 'show active' : ''}" id="videoEditionTab">
        <form action="${pageContext.request.contextPath}/admin/videos" method="post">
            <input type="hidden" name="editMode" value="${editMode}">
            <input type="hidden" name="page" value="${currentPage}">
            <input type="hidden" name="keyword" value="${fn:escapeXml(keyword)}">
            <div class="row g-4">
                <div class="col-md-5">
                    <div class="border rounded-3 p-2 bg-light text-center">
                        <img id="posterPreviewImg"
                             src="${not empty formVideo.id ? fn:escapeXml(formVideo.resolvedPoster) : 'https://placehold.co/640x360/f3f4f6/6b7280?text=POSTER+PREVIEW'}"
                             class="img-fluid rounded" style="max-height: 230px; width: 100%; object-fit: cover;" alt="Poster">
                    </div>
                    <div class="mt-3">
                        <label class="form-label fw-semibold small text-secondary">Poster URL (tùy chọn)</label>
                        <input type="text" id="videoPosterInput" name="poster" class="form-control"
                               value="${fn:escapeXml(formVideo.poster)}"
                               oninput="updatePosterPreview()"
                               placeholder="Để trống sẽ tự lấy thumbnail YouTube">
                    </div>
                </div>

                <div class="col-md-7">
                    <div class="mb-3">
                        <label class="form-label fw-semibold small text-secondary">YouTube ID</label>
                        <c:choose>
                            <c:when test="${editMode}">
                                <input type="text" id="videoIdInput" name="id" class="form-control bg-light"
                                       readonly="readonly" required="required"
                                       value="${fn:escapeXml(formVideo.id)}"
                                       oninput="updatePosterPreview()"
                                       placeholder="Ví dụ: M7lc1UVf-VE hoặc dán link YouTube">
                            </c:when>
                            <c:otherwise>
                                <input type="text" id="videoIdInput" name="id" class="form-control"
                                       required="required"
                                       value="${fn:escapeXml(formVideo.id)}"
                                       oninput="updatePosterPreview()"
                                       placeholder="Ví dụ: M7lc1UVf-VE hoặc dán link YouTube">
                            </c:otherwise>
                        </c:choose>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-semibold small text-secondary">Tiêu đề tiểu phẩm</label>
                        <input type="text" name="title" class="form-control" required="required"
                               value="${fn:escapeXml(formVideo.title)}" placeholder="Nhập tiêu đề">
                    </div>
                    <div class="row g-3">
                        <div class="col-sm-6">
                            <label class="form-label fw-semibold small text-secondary">Lượt xem</label>
                            <input type="number" name="views" min="0" class="form-control" required="required"
                                   value="${formVideo.views}">
                        </div>
                        <div class="col-sm-6">
                            <label class="form-label fw-semibold small text-secondary d-block">Trạng thái</label>
                            <div class="pt-2">
                                <div class="form-check form-check-inline">
                                    <c:choose>
                                        <c:when test="${formVideo.active}">
                                            <input class="form-check-input" type="radio" name="active" id="activeTrue" value="true" checked="checked">
                                        </c:when>
                                        <c:otherwise>
                                            <input class="form-check-input" type="radio" name="active" id="activeTrue" value="true">
                                        </c:otherwise>
                                    </c:choose>
                                    <label class="form-check-label small fw-semibold" for="activeTrue">Active</label>
                                </div>
                                <div class="form-check form-check-inline">
                                    <c:choose>
                                        <c:when test="${!formVideo.active}">
                                            <input class="form-check-input" type="radio" name="active" id="activeFalse" value="false" checked="checked">
                                        </c:when>
                                        <c:otherwise>
                                            <input class="form-check-input" type="radio" name="active" id="activeFalse" value="false">
                                        </c:otherwise>
                                    </c:choose>
                                    <label class="form-check-label small fw-semibold text-muted" for="activeFalse">Inactive</label>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-12">
                    <label class="form-label fw-semibold small text-secondary">Mô tả</label>
                    <textarea name="description" rows="3" class="form-control"
                              placeholder="Mô tả nội dung tiểu phẩm..."><c:out value="${formVideo.description}"/></textarea>
                </div>
            </div>

            <div class="border-top pt-3 mt-4 d-flex flex-wrap justify-content-end gap-2">
                <c:choose>
                    <c:when test="${editMode}">
                        <button type="submit" name="action" value="create" class="btn btn-outline-success btn-sm px-3 py-2" disabled="disabled">Create</button>
                        <button type="submit" name="action" value="update" class="btn btn-dark btn-sm px-4 py-2">Update</button>
                        <button type="submit" name="action" value="delete" class="btn btn-outline-danger btn-sm px-3 py-2"
                                onclick="return confirm('Bạn chắc chắn muốn xóa tiểu phẩm này?');">Delete</button>
                    </c:when>
                    <c:otherwise>
                        <button type="submit" name="action" value="create" class="btn btn-dark btn-sm px-4 py-2">Create</button>
                        <button type="submit" name="action" value="update" class="btn btn-outline-secondary btn-sm px-3 py-2" disabled="disabled">Update</button>
                        <button type="submit" name="action" value="delete" class="btn btn-outline-danger btn-sm px-3 py-2" disabled="disabled">Delete</button>
                    </c:otherwise>
                </c:choose>
                <button type="submit" name="action" value="reset" formnovalidate="formnovalidate" class="btn btn-outline-secondary btn-sm px-3 py-2">Reset</button>
            </div>
        </form>
    </div>

    <div class="tab-pane fade ${activeTab == 'list' ? 'show active' : ''}" id="videoListTab">
        <form action="${pageContext.request.contextPath}/admin/videos" method="get" class="row g-2 align-items-center mb-3">
            <input type="hidden" name="tab" value="list">
            <div class="col-sm-7 col-md-5">
                <div class="input-group input-group-sm">
                    <input type="text" name="keyword" class="form-control" value="${fn:escapeXml(keyword)}"
                           placeholder="Tìm theo YouTube ID hoặc tiêu đề...">
                    <button class="btn btn-dark" type="submit"><i class="bi bi-search me-1"></i>Tìm</button>
                </div>
            </div>
            <c:if test="${not empty keyword}">
                <div class="col-auto">
                    <a href="${pageContext.request.contextPath}/admin/videos?tab=list" class="btn btn-sm btn-outline-secondary">Xóa lọc</a>
                </div>
            </c:if>
        </form>

        <div class="table-responsive">
            <table class="table oe-table align-middle mb-0">
                <thead>
                    <tr>
                        <th>Poster</th>
                        <th>YouTube Id</th>
                        <th>Video Title</th>
                        <th class="text-center">Views</th>
                        <th class="text-center">Likes</th>
                        <th class="text-center">Status</th>
                        <th class="text-center">Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:choose>
                        <c:when test="${empty videos}">
                            <tr><td colspan="7" class="text-center text-muted py-4">Không tìm thấy tiểu phẩm nào.</td></tr>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="v" items="${videos}">
                                <c:set var="vFavCount" value="${videoFavoriteCounts[v.id] != null ? videoFavoriteCounts[v.id] : 0}"/>
                                <tr>
                                    <td style="width: 84px;">
                                        <img src="${fn:escapeXml(v.resolvedPoster)}"
                                             onerror="this.src='https://img.youtube.com/vi/${fn:escapeXml(v.id)}/hqdefault.jpg'"
                                             style="width: 72px; height: 42px; object-fit: cover; border-radius: 7px;" alt="Poster">
                                    </td>
                                    <td><code class="text-dark fw-semibold"><c:out value="${v.id}"/></code></td>
                                    <td class="fw-semibold text-dark"><c:out value="${v.title}"/></td>
                                    <td class="text-center text-muted small tabular-nums"><fmt:formatNumber value="${v.views}" pattern="#,###"/></td>
                                    <td class="text-center">
                                        <a href="${pageContext.request.contextPath}/admin/reports?tab=favorite-users&amp;favVideoId=${fn:escapeXml(v.id)}"
                                           class="badge text-decoration-none ${vFavCount > 0 ? 'bg-danger-subtle text-danger-emphasis' : 'bg-light text-muted border'} rounded-pill px-3 py-1 tabular-nums"
                                           title="Xem danh sách người thích">
                                            <i class="bi bi-heart-fill me-1"></i>${vFavCount}
                                        </a>
                                    </td>
                                    <td class="text-center">
                                        <span class="badge rounded-pill ${v.active ? 'bg-success-subtle text-success-emphasis' : 'bg-secondary-subtle text-secondary-emphasis'}">
                                            ${v.active ? 'Active' : 'Inactive'}
                                        </span>
                                    </td>
                                    <td class="text-center">
                                        <c:url var="vEditUrl" value="/admin/videos">
                                            <c:param name="action" value="edit"/>
                                            <c:param name="id" value="${v.id}"/>
                                            <c:param name="page" value="${currentPage}"/>
                                            <c:if test="${not empty keyword}"><c:param name="keyword" value="${keyword}"/></c:if>
                                        </c:url>
                                        <div class="d-inline-flex gap-1">
                                            <a href="${vEditUrl}"
                                               class="btn btn-sm btn-outline-dark rounded-3 px-3">Edit</a>
                                            <c:if test="${v.active}">
                                                <a href="${pageContext.request.contextPath}/detail?id=${fn:escapeXml(v.id)}"
                                                   class="btn btn-sm btn-outline-secondary rounded-3 px-2" title="Xem trên trang chủ">
                                                    <i class="bi bi-box-arrow-up-right"></i>
                                                </a>
                                            </c:if>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </tbody>
            </table>
        </div>

        <c:url var="vFirstUrl" value="/admin/videos">
            <c:param name="tab" value="list"/>
            <c:if test="${not empty keyword}"><c:param name="keyword" value="${keyword}"/></c:if>
            <c:param name="page" value="1"/>
        </c:url>
        <c:url var="vPrevUrl" value="/admin/videos">
            <c:param name="tab" value="list"/>
            <c:if test="${not empty keyword}"><c:param name="keyword" value="${keyword}"/></c:if>
            <c:param name="page" value="${currentPage - 1}"/>
        </c:url>
        <c:url var="vNextUrl" value="/admin/videos">
            <c:param name="tab" value="list"/>
            <c:if test="${not empty keyword}"><c:param name="keyword" value="${keyword}"/></c:if>
            <c:param name="page" value="${currentPage + 1}"/>
        </c:url>
        <c:url var="vLastUrl" value="/admin/videos">
            <c:param name="tab" value="list"/>
            <c:if test="${not empty keyword}"><c:param name="keyword" value="${keyword}"/></c:if>
            <c:param name="page" value="${totalPages}"/>
        </c:url>

        <div class="d-flex flex-column flex-sm-row justify-content-between align-items-center mt-3 pt-3 border-top gap-2">
            <span class="text-muted small tabular-nums">${totalVideos} videos • Trang ${currentPage} / ${totalPages}</span>
            <div class="oe-pager d-flex gap-2">
                <a class="btn btn-sm ${currentPage <= 1 ? 'disabled' : ''}" href="${vFirstUrl}">|&lt;</a>
                <a class="btn btn-sm ${currentPage <= 1 ? 'disabled' : ''}" href="${vPrevUrl}">&lt;&lt;</a>
                <a class="btn btn-sm ${currentPage >= totalPages ? 'disabled' : ''}" href="${vNextUrl}">&gt;&gt;</a>
                <a class="btn btn-sm ${currentPage >= totalPages ? 'disabled' : ''}" href="${vLastUrl}">&gt;|</a>
            </div>
        </div>
    </div>
</div>
