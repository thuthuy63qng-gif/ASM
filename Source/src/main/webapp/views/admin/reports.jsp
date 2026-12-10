<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>

<div class="mb-3">
    <h4 class="fw-bold mb-1">Báo cáo – Thống kê</h4>
    <p class="text-muted small mb-0">Tổng hợp lượt yêu thích và danh sách người dùng tương tác theo từng tiểu phẩm.</p>
</div>

<ul class="nav nav-tabs oe-admin-tabs" role="tablist">
    <li class="nav-item">
        <a class="nav-link text-uppercase ${activeTab == 'favorites' ? 'active' : ''}"
           href="${pageContext.request.contextPath}/admin/reports?tab=favorites">FAVORITES</a>
    </li>
    <li class="nav-item">
        <a class="nav-link text-uppercase ${activeTab == 'favorite-users' ? 'active' : ''}"
           href="${pageContext.request.contextPath}/admin/reports?tab=favorite-users">FAVORITE USERS</a>
    </li>
    <li class="nav-item">
        <a class="nav-link text-uppercase ${activeTab == 'shared-friends' ? 'active' : ''}"
           href="${pageContext.request.contextPath}/admin/reports?tab=shared-friends">SHARED FRIENDS</a>
    </li>
</ul>

<div class="oe-admin-panel p-4">
    <c:if test="${activeTab == 'favorites'}">
        <div class="table-responsive">
            <table class="table table-hover align-middle mb-0">
                <thead class="table-light small text-uppercase text-secondary">
                    <tr>
                        <th>Video Title</th>
                        <th class="text-center">Favorite Count</th>
                        <th class="text-center">Latest Date</th>
                        <th class="text-center">Oldest Date</th>
                    </tr>
                </thead>
                <tbody>
                    <c:choose>
                        <c:when test="${empty favoriteReports}">
                            <tr><td colspan="4" class="text-center text-muted py-4">Chưa có dữ liệu yêu thích.</td></tr>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="r" items="${favoriteReports}">
                                <tr>
                                    <td class="fw-medium"><c:out value="${r.videoTitle}"/></td>
                                    <td class="text-center">
                                        <span class="badge bg-light text-dark border px-3 py-1 fw-semibold">${r.favoriteCount}</span>
                                    </td>
                                    <td class="text-center text-muted small"><fmt:formatDate value="${r.newestDate}" pattern="dd/MM/yyyy"/></td>
                                    <td class="text-center text-muted small"><fmt:formatDate value="${r.oldestDate}" pattern="dd/MM/yyyy"/></td>
                                </tr>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </tbody>
            </table>
        </div>
    </c:if>

    <c:if test="${activeTab == 'favorite-users'}">
        <form action="${pageContext.request.contextPath}/admin/reports" method="get" class="row g-2 align-items-center mb-4 p-3 bg-light rounded-3 border">
            <input type="hidden" name="tab" value="favorite-users">
            <div class="col-auto">
                <label class="fw-semibold small text-secondary">Tiểu phẩm:</label>
            </div>
            <div class="col-md-6">
                <select name="favVideoId" class="form-select form-select-sm" onchange="this.form.submit()">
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
        </form>

        <div class="table-responsive">
            <table class="table table-hover align-middle mb-0">
                <thead class="table-light small text-uppercase text-secondary">
                    <tr>
                        <th>Username</th>
                        <th>Fullname</th>
                        <th>Email</th>
                        <th class="text-center">Favorite Date</th>
                    </tr>
                </thead>
                <tbody>
                    <c:choose>
                        <c:when test="${empty favoriteUsers}">
                            <tr><td colspan="4" class="text-center text-muted py-4">Không có người dùng nào yêu thích tiểu phẩm này.</td></tr>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="f" items="${favoriteUsers}">
                                <tr>
                                    <td><code class="text-dark fw-semibold"><c:out value="${f.user.id}"/></code></td>
                                    <td class="fw-medium"><c:out value="${f.user.fullname}"/></td>
                                    <td class="text-muted small"><c:out value="${f.user.email}"/></td>
                                    <td class="text-center text-muted small"><fmt:formatDate value="${f.likeDate}" pattern="dd/MM/yyyy"/></td>
                                </tr>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </tbody>
            </table>
        </div>
    </c:if>

    <c:if test="${activeTab == 'shared-friends'}">
        <form action="${pageContext.request.contextPath}/admin/reports" method="get" class="row g-2 align-items-center mb-4 p-3 bg-light rounded-3 border">
            <input type="hidden" name="tab" value="shared-friends">
            <div class="col-auto">
                <label class="fw-semibold small text-secondary">Tiểu phẩm:</label>
            </div>
            <div class="col-md-6">
                <select name="shareVideoId" class="form-select form-select-sm" onchange="this.form.submit()">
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
        </form>

        <div class="table-responsive">
            <table class="table table-hover align-middle mb-0">
                <thead class="table-light small text-uppercase text-secondary">
                    <tr>
                        <th>Sender Name</th>
                        <th>Sender Email</th>
                        <th>Receiver Email</th>
                        <th class="text-center">Sent Date</th>
                    </tr>
                </thead>
                <tbody>
                    <c:choose>
                        <c:when test="${empty sharedFriends}">
                            <tr><td colspan="4" class="text-center text-muted py-4">Chưa có lượt chia sẻ cho tiểu phẩm này.</td></tr>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="s" items="${sharedFriends}">
                                <tr>
                                    <td class="fw-medium"><c:out value="${s.user.fullname}"/></td>
                                    <td class="text-muted small"><c:out value="${s.user.email}"/></td>
                                    <td><span class="badge bg-light text-dark border fw-normal"><c:out value="${s.emails}"/></span></td>
                                    <td class="text-center text-muted small"><fmt:formatDate value="${s.shareDate}" pattern="dd/MM/yyyy"/></td>
                                </tr>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </tbody>
            </table>
        </div>
    </c:if>
</div>
