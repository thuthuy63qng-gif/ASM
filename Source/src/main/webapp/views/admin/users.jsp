<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>

<div class="d-flex flex-column flex-sm-row justify-content-between align-items-sm-center gap-2 mb-3">
    <div>
        <h4 class="fw-bold mb-1 oe-text-ink">Quản lý Người sử dụng</h4>
        <p class="oe-text-muted small mb-0">Tìm kiếm tài khoản, theo dõi lượt yêu thích, cập nhật thông tin hoặc phân quyền.</p>
    </div>
    <span class="oe-pill-stat tabular-nums align-self-start align-self-sm-auto">
        <i class="bi bi-people-fill me-1 text-primary"></i>Tổng: ${totalUsers} tài khoản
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
                data-bs-toggle="tab" data-bs-target="#userEditionTab" type="button">
            <i class="bi bi-pencil-square me-1"></i>USER EDITION
        </button>
    </li>
    <li class="nav-item">
        <button class="nav-link text-uppercase ${activeTab == 'list' ? 'active' : ''}"
                data-bs-toggle="tab" data-bs-target="#userListTab" type="button">
            <i class="bi bi-people me-1"></i>USER LIST
        </button>
    </li>
</ul>

<div class="tab-content oe-admin-panel p-4">
    <div class="tab-pane fade ${activeTab == 'edition' ? 'show active' : ''}" id="userEditionTab">
        <form action="${pageContext.request.contextPath}/admin/users" method="post">
            <input type="hidden" name="editMode" value="${editMode}">
            <input type="hidden" name="page" value="${currentPage}">
            <input type="hidden" name="keyword" value="${fn:escapeXml(keyword)}">
            <div class="row g-3">
                <div class="col-md-6">
                    <label class="form-label fw-semibold small oe-text-secondary">Username</label>
                    <input type="text" name="id" class="form-control" readonly="readonly"
                           value="${fn:escapeXml(formUser.id)}" placeholder="Chọn user ở tab USER LIST để sửa">
                </div>
                <div class="col-md-6">
                    <label class="form-label fw-semibold small oe-text-secondary">Password</label>
                    <div class="input-group">
                        <input type="password" name="password" class="form-control" required="required"
                               value="${fn:escapeXml(formUser.password)}" placeholder="••••••••">
                        <button class="btn btn-eye" type="button" onclick="togglePasswordInput(this)" title="Hiện/Ẩn mật khẩu">
                            <i class="bi bi-eye"></i>
                        </button>
                    </div>
                </div>
                <div class="col-md-6">
                    <label class="form-label fw-semibold small oe-text-secondary">Fullname</label>
                    <input type="text" name="fullname" class="form-control" required="required"
                           value="${fn:escapeXml(formUser.fullname)}" placeholder="Họ và tên">
                </div>
                <div class="col-md-6">
                    <label class="form-label fw-semibold small oe-text-secondary">Email</label>
                    <input type="email" name="email" class="form-control" required="required"
                           value="${fn:escapeXml(formUser.email)}" placeholder="email@example.com">
                </div>
                <div class="col-12">
                    <label class="form-label fw-semibold small oe-text-secondary d-block">Role</label>
                    <div class="oe-segmented-group">
                        <c:choose>
                            <c:when test="${formUser.admin}">
                                <input type="radio" class="btn-check" name="admin" id="roleAdmin" value="true" checked="checked">
                                <label class="btn btn-seg-admin" for="roleAdmin"><i class="bi bi-shield-check me-1"></i>Admin</label>
                                <input type="radio" class="btn-check" name="admin" id="roleUser" value="false">
                                <label class="btn btn-seg-user" for="roleUser"><i class="bi bi-person me-1"></i>User</label>
                            </c:when>
                            <c:otherwise>
                                <input type="radio" class="btn-check" name="admin" id="roleAdmin" value="true">
                                <label class="btn btn-seg-admin" for="roleAdmin"><i class="bi bi-shield-check me-1"></i>Admin</label>
                                <input type="radio" class="btn-check" name="admin" id="roleUser" value="false" checked="checked">
                                <label class="btn btn-seg-user" for="roleUser"><i class="bi bi-person me-1"></i>User</label>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </div>

            <div class="border-top pt-3 mt-4 d-flex flex-wrap justify-content-end gap-2">
                <c:choose>
                    <c:when test="${editMode}">
                        <button type="submit" name="action" value="update" class="btn btn-oe-primary btn-sm px-4 py-2">Update</button>
                        <button type="button" class="btn btn-outline-danger btn-sm px-3 py-2"
                                onclick="return openConfirmDeleteModal(this, 'tài khoản @${fn:escapeXml(formUser.id)}');">Delete</button>
                    </c:when>
                    <c:otherwise>
                        <button type="submit" name="action" value="update" class="btn btn-oe-soft btn-sm px-3 py-2" disabled="disabled">Update</button>
                        <button type="button" class="btn btn-outline-danger btn-sm px-3 py-2" disabled="disabled">Delete</button>
                    </c:otherwise>
                </c:choose>
                <button type="submit" name="action" value="reset" formnovalidate="formnovalidate" class="btn btn-oe-soft btn-sm px-3 py-2">Reset</button>
            </div>
        </form>
    </div>

    <div class="tab-pane fade ${activeTab == 'list' ? 'show active' : ''}" id="userListTab">
        <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-3 mb-3">
            <form action="${pageContext.request.contextPath}/admin/users" method="get" class="d-flex flex-wrap gap-2 align-items-center flex-grow-1">
                <input type="hidden" name="tab" value="list">
                <div class="oe-search-wrap" style="max-width: 340px;">
                    <i class="bi bi-search oe-search-icon"></i>
                    <input type="text" name="keyword" class="form-control" value="${fn:escapeXml(keyword)}"
                           placeholder="Tìm theo username, họ tên hoặc email...">
                    <button class="oe-search-submit" type="submit" title="Tìm kiếm">
                        <i class="bi bi-arrow-right-short fs-5"></i>
                    </button>
                </div>
                <c:if test="${not empty keyword}">
                    <a href="${pageContext.request.contextPath}/admin/users?tab=list" class="btn btn-sm btn-oe-soft px-3">Xóa lọc</a>
                </c:if>
            </form>

            <div class="btn-group btn-group-sm" role="group">
                <button type="button" class="btn btn-oe-soft active" onclick="filterAdminRows(this, 'role', 'all', 'adminUserTableBody')">All</button>
                <button type="button" class="btn btn-oe-soft" onclick="filterAdminRows(this, 'role', 'admin', 'adminUserTableBody')">Admin</button>
                <button type="button" class="btn btn-oe-soft" onclick="filterAdminRows(this, 'role', 'user', 'adminUserTableBody')">User</button>
            </div>
        </div>

        <div class="table-responsive">
            <table class="table oe-table align-middle mb-0">
                <thead>
                    <tr>
                        <th>Username</th>
                        <th>Fullname</th>
                        <th>Email</th>
                        <th class="text-center">Favorites</th>
                        <th class="text-center">Role</th>
                        <th class="text-center">Action</th>
                    </tr>
                </thead>
                <tbody id="adminUserTableBody">
                    <c:choose>
                        <c:when test="${empty users}">
                            <tr><td colspan="6" class="text-center oe-text-muted py-4">Không tìm thấy tài khoản nào.</td></tr>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="u" items="${users}">
                                <c:set var="favCount" value="${userFavoriteCounts[u.id] != null ? userFavoriteCounts[u.id] : 0}"/>
                                <tr data-role="${u.admin ? 'admin' : 'user'}">
                                    <td>
                                        <div class="d-flex align-items-center gap-2">
                                            <span class="oe-avatar-badge text-uppercase">${fn:substring(u.id, 0, 1)}</span>
                                            <code class="oe-text-secondary fw-semibold"><c:out value="${u.id}"/></code>
                                        </div>
                                    </td>
                                    <td class="fw-semibold oe-text-ink"><c:out value="${u.fullname}"/></td>
                                    <td class="oe-text-muted small"><c:out value="${u.email}"/></td>
                                    <td class="text-center">
                                        <span class="badge ${favCount > 0 ? 'bg-danger-subtle text-danger-emphasis' : 'bg-secondary-subtle text-secondary-emphasis'} rounded-pill px-3 py-1 tabular-nums">
                                            <i class="bi bi-heart-fill me-1"></i>${favCount}
                                        </span>
                                    </td>
                                    <td class="text-center">
                                        <span class="badge rounded-pill ${u.admin ? 'bg-danger-subtle text-danger-emphasis' : 'bg-primary-subtle text-primary-emphasis'}">
                                            ${u.admin ? 'Admin' : 'User'}
                                        </span>
                                    </td>
                                    <td class="text-center">
                                        <c:url var="uEditUrl" value="/admin/users">
                                            <c:param name="action" value="edit"/>
                                            <c:param name="id" value="${u.id}"/>
                                            <c:param name="page" value="${currentPage}"/>
                                            <c:if test="${not empty keyword}"><c:param name="keyword" value="${keyword}"/></c:if>
                                        </c:url>
                                        <a href="${uEditUrl}" class="btn btn-sm btn-oe-soft px-3">Edit</a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </tbody>
            </table>
        </div>

        <c:url var="uFirstUrl" value="/admin/users">
            <c:param name="tab" value="list"/>
            <c:if test="${not empty keyword}"><c:param name="keyword" value="${keyword}"/></c:if>
            <c:param name="page" value="1"/>
        </c:url>
        <c:url var="uPrevUrl" value="/admin/users">
            <c:param name="tab" value="list"/>
            <c:if test="${not empty keyword}"><c:param name="keyword" value="${keyword}"/></c:if>
            <c:param name="page" value="${currentPage - 1}"/>
        </c:url>
        <c:url var="uNextUrl" value="/admin/users">
            <c:param name="tab" value="list"/>
            <c:if test="${not empty keyword}"><c:param name="keyword" value="${keyword}"/></c:if>
            <c:param name="page" value="${currentPage + 1}"/>
        </c:url>
        <c:url var="uLastUrl" value="/admin/users">
            <c:param name="tab" value="list"/>
            <c:if test="${not empty keyword}"><c:param name="keyword" value="${keyword}"/></c:if>
            <c:param name="page" value="${totalPages}"/>
        </c:url>

        <div class="d-flex flex-column flex-sm-row justify-content-between align-items-center mt-3 pt-3 border-top gap-2">
            <span class="oe-text-muted small tabular-nums">${totalUsers} users • Trang ${currentPage} / ${totalPages}</span>
            <div class="oe-pager d-flex gap-2">
                <a class="btn btn-sm ${currentPage <= 1 ? 'disabled' : ''}" href="${uFirstUrl}" title="Trang đầu"><i class="bi bi-chevron-double-left"></i></a>
                <a class="btn btn-sm ${currentPage <= 1 ? 'disabled' : ''}" href="${uPrevUrl}" title="Trang trước"><i class="bi bi-chevron-left"></i></a>
                <a class="btn btn-sm ${currentPage >= totalPages ? 'disabled' : ''}" href="${uNextUrl}" title="Trang sau"><i class="bi bi-chevron-right"></i></a>
                <a class="btn btn-sm ${currentPage >= totalPages ? 'disabled' : ''}" href="${uLastUrl}" title="Trang cuối"><i class="bi bi-chevron-double-right"></i></a>
            </div>
        </div>
    </div>
</div>
