<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>

<div class="d-flex flex-column flex-sm-row justify-content-between align-items-sm-center gap-2 mb-3">
    <div>
        <h4 class="fw-bold mb-1">Quản lý Người sử dụng</h4>
        <p class="text-muted small mb-0">Xem danh sách tài khoản, cập nhật thông tin hoặc điều chỉnh quyền hạn.</p>
    </div>
    <span class="badge bg-white text-dark border px-3 py-2 fw-semibold">
        Tổng: ${totalUsers} users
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
            USER EDITION
        </button>
    </li>
    <li class="nav-item">
        <button class="nav-link text-uppercase ${activeTab == 'list' ? 'active' : ''}"
                data-bs-toggle="tab" data-bs-target="#userListTab" type="button">
            USER LIST
        </button>
    </li>
</ul>

<div class="tab-content oe-admin-panel p-4">
    <div class="tab-pane fade ${activeTab == 'edition' ? 'show active' : ''}" id="userEditionTab">
        <form action="${pageContext.request.contextPath}/admin/users" method="post">
            <input type="hidden" name="editMode" value="${editMode}">
            <div class="row g-3">
                <div class="col-md-6">
                    <label class="form-label fw-semibold small text-secondary">Username</label>
                    <input type="text" name="id" class="form-control bg-light" readonly="readonly"
                           value="${fn:escapeXml(formUser.id)}" placeholder="Chọn user ở tab User List để sửa">
                </div>
                <div class="col-md-6">
                    <label class="form-label fw-semibold small text-secondary">Password</label>
                    <input type="text" name="password" class="form-control" required="required"
                           value="${fn:escapeXml(formUser.password)}">
                </div>
                <div class="col-md-6">
                    <label class="form-label fw-semibold small text-secondary">Fullname</label>
                    <input type="text" name="fullname" class="form-control" required="required"
                           value="${fn:escapeXml(formUser.fullname)}">
                </div>
                <div class="col-md-6">
                    <label class="form-label fw-semibold small text-secondary">Email</label>
                    <input type="email" name="email" class="form-control" required="required"
                           value="${fn:escapeXml(formUser.email)}">
                </div>
                <div class="col-12">
                    <label class="form-label fw-semibold small text-secondary d-block">Vai trò</label>
                    <div class="form-check form-check-inline">
                        <c:choose>
                            <c:when test="${formUser.admin}">
                                <input class="form-check-input" type="radio" name="admin" id="roleAdmin" value="true" checked="checked">
                            </c:when>
                            <c:otherwise>
                                <input class="form-check-input" type="radio" name="admin" id="roleAdmin" value="true">
                            </c:otherwise>
                        </c:choose>
                        <label class="form-check-label small fw-semibold" for="roleAdmin">Admin</label>
                    </div>
                    <div class="form-check form-check-inline">
                        <c:choose>
                            <c:when test="${!formUser.admin}">
                                <input class="form-check-input" type="radio" name="admin" id="roleUser" value="false" checked="checked">
                            </c:when>
                            <c:otherwise>
                                <input class="form-check-input" type="radio" name="admin" id="roleUser" value="false">
                            </c:otherwise>
                        </c:choose>
                        <label class="form-check-label small fw-semibold" for="roleUser">User</label>
                    </div>
                </div>
            </div>

            <div class="border-top pt-3 mt-4 d-flex flex-wrap justify-content-end gap-2">
                <c:choose>
                    <c:when test="${editMode}">
                        <button type="submit" name="action" value="update" class="btn btn-dark btn-sm px-4 py-2">Update</button>
                        <button type="submit" name="action" value="delete" class="btn btn-outline-danger btn-sm px-3 py-2"
                                onclick="return confirm('Bạn chắc chắn muốn xóa người dùng này?');">Delete</button>
                    </c:when>
                    <c:otherwise>
                        <button type="submit" name="action" value="update" class="btn btn-outline-secondary btn-sm px-3 py-2" disabled="disabled">Update</button>
                        <button type="submit" name="action" value="delete" class="btn btn-outline-danger btn-sm px-3 py-2" disabled="disabled">Delete</button>
                    </c:otherwise>
                </c:choose>
                <button type="submit" name="action" value="reset" formnovalidate="formnovalidate" class="btn btn-outline-secondary btn-sm px-3 py-2">Reset</button>
            </div>
        </form>
    </div>

    <div class="tab-pane fade ${activeTab == 'list' ? 'show active' : ''}" id="userListTab">
        <div class="table-responsive">
            <table class="table table-hover align-middle mb-0">
                <thead class="table-light small text-uppercase text-secondary">
                    <tr>
                        <th>User</th>
                        <th>Password</th>
                        <th>Fullname</th>
                        <th>Email</th>
                        <th class="text-center">Role</th>
                        <th class="text-center">Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="u" items="${users}">
                        <tr>
                            <td>
                                <div class="d-flex align-items-center gap-2">
                                    <span class="oe-avatar-badge text-uppercase">${fn:substring(u.id, 0, 1)}</span>
                                    <code class="text-dark fw-semibold"><c:out value="${u.id}"/></code>
                                </div>
                            </td>
                            <td class="text-muted small"><c:out value="${u.password}"/></td>
                            <td class="fw-medium"><c:out value="${u.fullname}"/></td>
                            <td class="text-muted small"><c:out value="${u.email}"/></td>
                            <td class="text-center">
                                <span class="badge rounded-pill ${u.admin ? 'bg-danger-subtle text-danger-emphasis' : 'bg-light text-dark border'}">
                                    ${u.admin ? 'Admin' : 'User'}
                                </span>
                            </td>
                            <td class="text-center">
                                <a href="${pageContext.request.contextPath}/admin/users?action=edit&amp;id=${fn:escapeXml(u.id)}&amp;page=${currentPage}"
                                   class="btn btn-sm btn-outline-dark rounded-3 px-3">Edit</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>

        <div class="d-flex flex-column flex-sm-row justify-content-between align-items-center mt-3 pt-3 border-top gap-2">
            <span class="text-muted small">${totalUsers} users • Trang ${currentPage} / ${totalPages}</span>
            <div class="oe-pager d-flex gap-2">
                <a class="btn btn-sm ${currentPage <= 1 ? 'disabled' : ''}"
                   href="${pageContext.request.contextPath}/admin/users?tab=list&amp;page=1">|&lt;</a>
                <a class="btn btn-sm ${currentPage <= 1 ? 'disabled' : ''}"
                   href="${pageContext.request.contextPath}/admin/users?tab=list&amp;page=${currentPage - 1}">&lt;&lt;</a>
                <a class="btn btn-sm ${currentPage >= totalPages ? 'disabled' : ''}"
                   href="${pageContext.request.contextPath}/admin/users?tab=list&amp;page=${currentPage + 1}">&gt;&gt;</a>
                <a class="btn btn-sm ${currentPage >= totalPages ? 'disabled' : ''}"
                   href="${pageContext.request.contextPath}/admin/users?tab=list&amp;page=${totalPages}">&gt;|</a>
            </div>
        </div>
    </div>
</div>
