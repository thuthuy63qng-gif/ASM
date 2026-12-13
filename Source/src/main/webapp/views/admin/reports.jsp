<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>

<div class="mb-4">
    <h4 class="fw-bold mb-1">Báo cáo – Thống kê</h4>
    <p class="text-muted small mb-0">Tổng hợp lượt yêu thích, danh sách tài khoản đã tương tác và lịch sử chia sẻ theo từng tiểu phẩm.</p>
</div>

<div class="row g-3 mb-4">
    <div class="col-6 col-xl-3">
        <div class="oe-kpi-card d-flex align-items-center gap-3">
            <span class="oe-kpi-icon bg-primary-subtle text-primary"><i class="bi bi-film"></i></span>
            <div>
                <div class="text-muted small">Tổng tiểu phẩm</div>
                <div class="fs-5 fw-bold tabular-nums">${totalVideos}</div>
            </div>
        </div>
    </div>
    <div class="col-6 col-xl-3">
        <div class="oe-kpi-card d-flex align-items-center gap-3">
            <span class="oe-kpi-icon bg-success-subtle text-success"><i class="bi bi-people"></i></span>
            <div>
                <div class="text-muted small">Tài khoản</div>
                <div class="fs-5 fw-bold tabular-nums">${totalUsers}</div>
            </div>
        </div>
    </div>
    <div class="col-6 col-xl-3">
        <div class="oe-kpi-card d-flex align-items-center gap-3">
            <span class="oe-kpi-icon bg-danger-subtle text-danger"><i class="bi bi-heart-fill"></i></span>
            <div>
                <div class="text-muted small">Lượt yêu thích</div>
                <div class="fs-5 fw-bold tabular-nums">${totalFavorites}</div>
            </div>
        </div>
    </div>
    <div class="col-6 col-xl-3">
        <div class="oe-kpi-card d-flex align-items-center gap-3">
            <span class="oe-kpi-icon bg-warning-subtle text-warning-emphasis"><i class="bi bi-share-fill"></i></span>
            <div>
                <div class="text-muted small">Lượt chia sẻ</div>
                <div class="fs-5 fw-bold tabular-nums">${totalShares}</div>
            </div>
        </div>
    </div>
</div>

<ul class="nav nav-tabs oe-admin-tabs" role="tablist">
    <li class="nav-item">
        <a class="nav-link text-uppercase ${activeTab == 'favorites' ? 'active' : ''}"
           href="${pageContext.request.contextPath}/admin/reports?tab=favorites">
            <i class="bi bi-bar-chart me-1"></i>FAVORITES
        </a>
    </li>
    <li class="nav-item">
        <a class="nav-link text-uppercase ${activeTab == 'favorite-users' ? 'active' : ''}"
           href="${pageContext.request.contextPath}/admin/reports?tab=favorite-users">
            <i class="bi bi-heart me-1"></i>FAVORITE USERS
        </a>
    </li>
    <li class="nav-item">
        <a class="nav-link text-uppercase ${activeTab == 'shared-friends' ? 'active' : ''}"
           href="${pageContext.request.contextPath}/admin/reports?tab=shared-friends">
            <i class="bi bi-send me-1"></i>SHARED FRIENDS
        </a>
    </li>
</ul>

<div class="oe-admin-panel p-4">
    <c:if test="${activeTab == 'favorites'}">
        <div class="table-responsive">
            <table class="table oe-table align-middle mb-0">
                <thead>
                    <tr>
                        <th>Tiểu phẩm</th>
                        <th class="text-center">Số lượt thích</th>
                        <th class="text-center">Ngày thích mới nhất</th>
                        <th class="text-center">Ngày thích cũ nhất</th>
                        <th class="text-end">Chi tiết</th>
                    </tr>
                </thead>
                <tbody>
                    <c:choose>
                        <c:when test="${empty favoriteReports}">
                            <tr><td colspan="5" class="text-center text-muted py-4">Chưa có dữ liệu yêu thích.</td></tr>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="r" items="${favoriteReports}">
                                <tr>
                                    <td>
                                        <div class="fw-semibold text-dark"><c:out value="${r.videoTitle}"/></div>
                                        <code class="text-muted small"><c:out value="${r.videoId}"/></code>
                                    </td>
                                    <td class="text-center">
                                        <span class="badge bg-danger-subtle text-danger-emphasis rounded-pill px-3 py-1 fw-bold tabular-nums">
                                            <i class="bi bi-heart-fill me-1"></i>${r.favoriteCount}
                                        </span>
                                    </td>
                                    <td class="text-center text-muted small tabular-nums"><fmt:formatDate value="${r.newestDate}" pattern="dd/MM/yyyy"/></td>
                                    <td class="text-center text-muted small tabular-nums"><fmt:formatDate value="${r.oldestDate}" pattern="dd/MM/yyyy"/></td>
                                    <td class="text-end">
                                        <a href="${pageContext.request.contextPath}/admin/reports?tab=favorite-users&amp;favVideoId=${fn:escapeXml(r.videoId)}"
                                           class="btn btn-sm btn-outline-dark rounded-3 px-3">
                                            Xem người thích <i class="bi bi-arrow-right ms-1"></i>
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </tbody>
            </table>
        </div>
    </c:if>

    <c:if test="${activeTab == 'favorite-users'}">
        <form action="${pageContext.request.contextPath}/admin/reports" method="get"
              class="row g-2 align-items-center mb-4 p-3 bg-light rounded-3 border">
            <input type="hidden" name="tab" value="favorite-users">
            <div class="col-auto">
                <label class="fw-semibold small text-secondary mb-0">Lọc theo tiểu phẩm:</label>
            </div>
            <div class="col-md-6">
                <select name="favVideoId" class="form-select form-select-sm" onchange="this.form.submit()">
                    <option value="ALL" ${favVideoId == 'ALL' ? 'selected="selected"' : ''}>
                        -- Tất cả tiểu phẩm (Mới nhất) --
                    </option>
                    <c:forEach var="v" items="${favoriteVideos}">
                        <c:choose>
                            <c:when test="${v.id == favVideoId}">
                                <option value="${fn:escapeXml(v.id)}" selected="selected">
                                    <c:out value="${v.title}"/>
                                </option>
                            </c:when>
                            <c:otherwise>
                                <option value="${fn:escapeXml(v.id)}">
                                    <c:out value="${v.title}"/>
                                </option>
                            </c:otherwise>
                        </c:choose>
                    </c:forEach>
                </select>
            </div>
            <div class="col-auto ms-auto">
                <span class="badge bg-white text-dark border px-3 py-2 fw-semibold tabular-nums">
                    ${fn:length(favoriteUsers)} lượt thích
                </span>
            </div>
        </form>

        <div class="table-responsive">
            <table class="table oe-table align-middle mb-0">
                <thead>
                    <tr>
                        <th>Tài khoản</th>
                        <th>Họ và tên</th>
                        <th>Email</th>
                        <th>Tiểu phẩm đã thích</th>
                        <th class="text-center">Ngày thích</th>
                    </tr>
                </thead>
                <tbody>
                    <c:choose>
                        <c:when test="${empty favoriteUsers}">
                            <tr><td colspan="5" class="text-center text-muted py-4">Chưa có người dùng nào yêu thích tiểu phẩm này.</td></tr>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="f" items="${favoriteUsers}">
                                <tr>
                                    <td>
                                        <div class="d-flex align-items-center gap-2">
                                            <span class="oe-avatar-badge text-uppercase">${fn:substring(f.user.id, 0, 1)}</span>
                                            <code class="text-dark fw-semibold"><c:out value="${f.user.id}"/></code>
                                        </div>
                                    </td>
                                    <td class="fw-semibold text-dark"><c:out value="${f.user.fullname}"/></td>
                                    <td class="text-muted small"><c:out value="${f.user.email}"/></td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${f.video.active}">
                                                <a href="${pageContext.request.contextPath}/detail?id=${fn:escapeXml(f.video.id)}"
                                                   class="text-decoration-none fw-medium text-dark">
                                                    <c:out value="${f.video.title}"/>
                                                </a>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="fw-medium text-muted"><c:out value="${f.video.title}"/></span>
                                                <span class="badge bg-secondary-subtle text-secondary-emphasis ms-1">Đã ẩn</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="text-center text-muted small tabular-nums">
                                        <fmt:formatDate value="${f.likeDate}" pattern="dd/MM/yyyy"/>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </tbody>
            </table>
        </div>
    </c:if>

    <c:if test="${activeTab == 'shared-friends'}">
        <form action="${pageContext.request.contextPath}/admin/reports" method="get"
              class="row g-2 align-items-center mb-4 p-3 bg-light rounded-3 border">
            <input type="hidden" name="tab" value="shared-friends">
            <div class="col-auto">
                <label class="fw-semibold small text-secondary mb-0">Lọc theo tiểu phẩm:</label>
            </div>
            <div class="col-md-6">
                <select name="shareVideoId" class="form-select form-select-sm" onchange="this.form.submit()">
                    <option value="ALL" ${shareVideoId == 'ALL' ? 'selected="selected"' : ''}>
                        -- Tất cả tiểu phẩm (Mới nhất) --
                    </option>
                    <c:forEach var="v" items="${sharedVideos}">
                        <c:choose>
                            <c:when test="${v.id == shareVideoId}">
                                <option value="${fn:escapeXml(v.id)}" selected="selected">
                                    <c:out value="${v.title}"/>
                                </option>
                            </c:when>
                            <c:otherwise>
                                <option value="${fn:escapeXml(v.id)}">
                                    <c:out value="${v.title}"/>
                                </option>
                            </c:otherwise>
                        </c:choose>
                    </c:forEach>
                </select>
            </div>
            <div class="col-auto ms-auto">
                <span class="badge bg-white text-dark border px-3 py-2 fw-semibold tabular-nums">
                    ${fn:length(sharedFriends)} lượt chia sẻ
                </span>
            </div>
        </form>

        <div class="table-responsive">
            <table class="table oe-table align-middle mb-0">
                <thead>
                    <tr>
                        <th>Người gửi</th>
                        <th>Email người gửi</th>
                        <th>Tiểu phẩm chia sẻ</th>
                        <th>Email người nhận</th>
                        <th class="text-center">Ngày gửi</th>
                    </tr>
                </thead>
                <tbody>
                    <c:choose>
                        <c:when test="${empty sharedFriends}">
                            <tr><td colspan="5" class="text-center text-muted py-4">Chưa có lượt chia sẻ nào.</td></tr>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="s" items="${sharedFriends}">
                                <tr>
                                    <td class="fw-semibold text-dark"><c:out value="${s.user.fullname}"/></td>
                                    <td class="text-muted small"><c:out value="${s.user.email}"/></td>
                                    <td class="small fw-medium text-dark"><c:out value="${s.video.title}"/></td>
                                    <td><span class="badge bg-light text-dark border fw-normal"><c:out value="${s.emails}"/></span></td>
                                    <td class="text-center text-muted small tabular-nums"><fmt:formatDate value="${s.shareDate}" pattern="dd/MM/yyyy"/></td>
                                </tr>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </tbody>
            </table>
        </div>
    </c:if>
</div>
