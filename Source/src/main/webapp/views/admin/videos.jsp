<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>

<div class="d-flex flex-column flex-sm-row justify-content-between align-items-sm-center gap-2 mb-3">
    <div>
        <h4 class="fw-bold mb-1 oe-text-ink">Quản lý Tiểu phẩm</h4>
        <p class="oe-text-muted small mb-0">Thêm mới, chỉnh sửa thông tin, xem thử video và quản lý trạng thái hiển thị.</p>
    </div>
    <span class="oe-pill-stat tabular-nums align-self-start align-self-sm-auto">
        <i class="bi bi-film me-1 text-danger"></i>Tổng: ${totalVideos} videos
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
                    <div class="oe-desc-box p-2 text-center position-relative overflow-hidden">
                        <img id="posterPreviewImg"
                             src="${not empty formVideo.id ? fn:escapeXml(formVideo.resolvedPoster) : 'https://placehold.co/640x360/0f172a/94a3b8?text=POSTER+PREVIEW'}"
                             class="img-fluid rounded-3" style="aspect-ratio: 16 / 9; width: 100%; object-fit: cover;" alt="Poster">
                    </div>
                    <div class="d-flex justify-content-between align-items-center mt-2">
                        <span class="oe-text-muted small">Xem trước Poster 16:9</span>
                        <button type="button" id="previewVideoBtn" onclick="openVideoPreviewModal()"
                                class="btn btn-sm btn-oe-soft px-3">
                            <i class="bi bi-play-circle me-1 text-danger"></i>Xem thử Video
                        </button>
                    </div>
                    <div class="mt-3">
                        <label class="form-label fw-semibold small oe-text-secondary">Poster URL (tùy chọn)</label>
                        <input type="text" id="videoPosterInput" name="poster" class="form-control"
                               value="${fn:escapeXml(formVideo.poster)}"
                               oninput="updatePosterPreview()"
                               placeholder="Để trống sẽ tự lấy thumbnail YouTube">
                    </div>
                </div>

                <div class="col-md-7">
                    <div class="mb-3">
                        <label class="form-label fw-semibold small oe-text-secondary">YouTube ID</label>
                        <c:choose>
                            <c:when test="${editMode}">
                                <input type="text" id="videoIdInput" name="id" class="form-control"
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
                        <label class="form-label fw-semibold small oe-text-secondary">Video Title</label>
                        <input type="text" name="title" class="form-control" required="required"
                               value="${fn:escapeXml(formVideo.title)}" placeholder="Nhập tiêu đề tiểu phẩm">
                    </div>
                    <div class="row g-3">
                        <div class="col-sm-6">
                            <label class="form-label fw-semibold small oe-text-secondary">Views Count</label>
                            <input type="number" name="views" min="0" class="form-control tabular-nums" required="required"
                                   value="${formVideo.views}">
                        </div>
                        <div class="col-sm-6">
                            <label class="form-label fw-semibold small oe-text-secondary d-block">Status</label>
                            <div class="oe-segmented-group">
                                <c:choose>
                                    <c:when test="${formVideo.active}">
                                        <input type="radio" class="btn-check" name="active" id="activeTrue" value="true" checked="checked">
                                        <label class="btn btn-seg-active" for="activeTrue"><i class="bi bi-check-circle me-1"></i>Active</label>
                                        <input type="radio" class="btn-check" name="active" id="activeFalse" value="false">
                                        <label class="btn btn-seg-inactive" for="activeFalse"><i class="bi bi-eye-slash me-1"></i>Inactive</label>
                                    </c:when>
                                    <c:otherwise>
                                        <input type="radio" class="btn-check" name="active" id="activeTrue" value="true">
                                        <label class="btn btn-seg-active" for="activeTrue"><i class="bi bi-check-circle me-1"></i>Active</label>
                                        <input type="radio" class="btn-check" name="active" id="activeFalse" value="false" checked="checked">
                                        <label class="btn btn-seg-inactive" for="activeFalse"><i class="bi bi-eye-slash me-1"></i>Inactive</label>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-12">
                    <label class="form-label fw-semibold small oe-text-secondary">Description</label>
                    <textarea name="description" rows="3" class="form-control"
                              placeholder="Mô tả nội dung tiểu phẩm..."><c:out value="${formVideo.description}"/></textarea>
                </div>
            </div>

            <div class="border-top pt-3 mt-4 d-flex flex-wrap justify-content-end gap-2">
                <c:choose>
                    <c:when test="${editMode}">
                        <button type="submit" name="action" value="create" class="btn btn-outline-success btn-sm px-3 py-2" disabled="disabled">Create</button>
                        <button type="submit" name="action" value="update" class="btn btn-oe-primary btn-sm px-4 py-2">Update</button>
                        <button type="button" class="btn btn-outline-danger btn-sm px-3 py-2"
                                onclick="return openConfirmDeleteModal(this, 'tiểu phẩm &quot;${fn:escapeXml(formVideo.title)}&quot;');">Delete</button>
                    </c:when>
                    <c:otherwise>
                        <button type="submit" name="action" value="create" class="btn btn-oe-primary btn-sm px-4 py-2">Create</button>
                        <button type="submit" name="action" value="update" class="btn btn-oe-soft btn-sm px-3 py-2" disabled="disabled">Update</button>
                        <button type="button" class="btn btn-outline-danger btn-sm px-3 py-2" disabled="disabled">Delete</button>
                    </c:otherwise>
                </c:choose>
                <button type="submit" name="action" value="reset" formnovalidate="formnovalidate" class="btn btn-oe-soft btn-sm px-3 py-2">Reset</button>
            </div>
        </form>
    </div>

    <div class="tab-pane fade ${activeTab == 'list' ? 'show active' : ''}" id="videoListTab">
        <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-3 mb-3">
            <form action="${pageContext.request.contextPath}/admin/videos" method="get" class="d-flex flex-wrap gap-2 align-items-center flex-grow-1">
                <input type="hidden" name="tab" value="list">
                <div class="oe-search-wrap" style="max-width: 340px;">
                    <i class="bi bi-search oe-search-icon"></i>
                    <input type="text" name="keyword" class="form-control" value="${fn:escapeXml(keyword)}"
                           placeholder="Tìm theo YouTube ID hoặc tiêu đề...">
                    <button class="oe-search-submit" type="submit" title="Tìm kiếm">
                        <i class="bi bi-arrow-right-short fs-5"></i>
                    </button>
                </div>
                <c:if test="${not empty keyword}">
                    <a href="${pageContext.request.contextPath}/admin/videos?tab=list" class="btn btn-sm btn-oe-soft px-3">Xóa lọc</a>
                </c:if>
            </form>

            <div class="btn-group btn-group-sm" role="group">
                <button type="button" class="btn btn-oe-soft active" onclick="filterAdminRows(this, 'status', 'all', 'adminVideoTableBody')">All</button>
                <button type="button" class="btn btn-oe-soft" onclick="filterAdminRows(this, 'status', 'active', 'adminVideoTableBody')">Active</button>
                <button type="button" class="btn btn-oe-soft" onclick="filterAdminRows(this, 'status', 'inactive', 'adminVideoTableBody')">Inactive</button>
            </div>
        </div>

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
                <tbody id="adminVideoTableBody">
                    <c:choose>
                        <c:when test="${empty videos}">
                            <tr><td colspan="7" class="text-center oe-text-muted py-4">Không tìm thấy tiểu phẩm nào.</td></tr>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="v" items="${videos}">
                                <c:set var="vFavCount" value="${videoFavoriteCounts[v.id] != null ? videoFavoriteCounts[v.id] : 0}"/>
                                <tr data-status="${v.active ? 'active' : 'inactive'}">
                                    <td style="width: 88px;">
                                        <img src="${fn:escapeXml(v.resolvedPoster)}"
                                             onerror="this.src='https://img.youtube.com/vi/${fn:escapeXml(v.id)}/hqdefault.jpg'"
                                             style="width: 76px; height: 44px; object-fit: cover; border-radius: 8px;" alt="Poster">
                                    </td>
                                    <td><code class="oe-text-secondary fw-semibold"><c:out value="${v.id}"/></code></td>
                                    <td class="fw-semibold oe-text-ink"><c:out value="${v.title}"/></td>
                                    <td class="text-center oe-text-muted small tabular-nums"><fmt:formatNumber value="${v.views}" pattern="#,###"/></td>
                                    <td class="text-center">
                                        <a href="${pageContext.request.contextPath}/admin/reports?tab=favorite-users&amp;favVideoId=${fn:escapeXml(v.id)}"
                                           class="badge text-decoration-none ${vFavCount > 0 ? 'bg-danger-subtle text-danger-emphasis' : 'bg-secondary-subtle text-secondary-emphasis'} rounded-pill px-3 py-1 tabular-nums"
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
                                            <a href="${vEditUrl}" class="btn btn-sm btn-oe-soft px-3">Edit</a>
                                            <c:if test="${v.active}">
                                                <a href="${pageContext.request.contextPath}/detail?id=${fn:escapeXml(v.id)}"
                                                   class="btn btn-sm btn-oe-soft px-2" title="Xem trên trang người dùng">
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
            <span class="oe-text-muted small tabular-nums">${totalVideos} videos • Trang ${currentPage} / ${totalPages}</span>
            <div class="oe-pager d-flex gap-2">
                <a class="btn btn-sm ${currentPage <= 1 ? 'disabled' : ''}" href="${vFirstUrl}" title="Trang đầu"><i class="bi bi-chevron-double-left"></i></a>
                <a class="btn btn-sm ${currentPage <= 1 ? 'disabled' : ''}" href="${vPrevUrl}" title="Trang trước"><i class="bi bi-chevron-left"></i></a>
                <a class="btn btn-sm ${currentPage >= totalPages ? 'disabled' : ''}" href="${vNextUrl}" title="Trang sau"><i class="bi bi-chevron-right"></i></a>
                <a class="btn btn-sm ${currentPage >= totalPages ? 'disabled' : ''}" href="${vLastUrl}" title="Trang cuối"><i class="bi bi-chevron-double-right"></i></a>
            </div>
        </div>
    </div>
</div>

<!-- Video Embed Preview Modal -->
<div class="modal fade oe-modal" id="oeVideoPreviewModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-lg modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h6 class="modal-title fw-bold"><i class="bi bi-play-btn-fill text-danger me-2"></i>Xem thử Video YouTube</h6>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body p-0">
                <div class="ratio ratio-16x9 bg-black">
                    <iframe id="oePreviewIframe" class="oe-yt-iframe" src="" title="Preview Video"></iframe>
                </div>
            </div>
        </div>
    </div>
</div>
