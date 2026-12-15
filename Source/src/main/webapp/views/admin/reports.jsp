<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>

<div class="mb-4">
    <h4 class="fw-bold mb-1 oe-text-ink">Báo cáo – Thống kê</h4>
    <p class="oe-text-muted small mb-0">Tổng hợp lượt yêu thích, danh sách tài khoản tương tác và lịch sử chia sẻ theo từng tiểu phẩm.</p>
</div>

<div class="row g-3 mb-4">
    <div class="col-6 col-xl-3">
        <div class="oe-kpi-card d-flex align-items-center gap-3">
            <span class="oe-kpi-icon bg-primary-subtle text-primary"><i class="bi bi-film"></i></span>
            <div>
                <div class="oe-text-muted small">Tổng tiểu phẩm</div>
                <div class="fs-5 fw-bold oe-text-ink tabular-nums">${totalVideos}</div>
            </div>
        </div>
    </div>
    <div class="col-6 col-xl-3">
        <div class="oe-kpi-card d-flex align-items-center gap-3">
            <span class="oe-kpi-icon bg-success-subtle text-success"><i class="bi bi-people-fill"></i></span>
            <div>
                <div class="oe-text-muted small">Tài khoản</div>
                <div class="fs-5 fw-bold oe-text-ink tabular-nums">${totalUsers}</div>
            </div>
        </div>
    </div>
    <div class="col-6 col-xl-3">
        <div class="oe-kpi-card d-flex align-items-center gap-3">
            <span class="oe-kpi-icon bg-danger-subtle text-danger"><i class="bi bi-heart-fill"></i></span>
            <div>
                <div class="oe-text-muted small">Lượt yêu thích</div>
                <div class="fs-5 fw-bold oe-text-ink tabular-nums">${totalFavorites}</div>
            </div>
        </div>
    </div>
    <div class="col-6 col-xl-3">
        <div class="oe-kpi-card d-flex align-items-center gap-3">
            <span class="oe-kpi-icon bg-warning-subtle text-warning-emphasis"><i class="bi bi-share-fill"></i></span>
            <div>
                <div class="oe-text-muted small">Lượt chia sẻ</div>
                <div class="fs-5 fw-bold oe-text-ink tabular-nums">${totalShares}</div>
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
        <c:if test="${not empty favoriteReports}">
            <div class="oe-chart-box mb-4">
                <div class="d-flex justify-content-between align-items-center mb-3">
                    <div>
                        <h6 class="fw-bold mb-0 oe-text-ink">
                            <i class="bi bi-graph-up-arrow text-danger me-2"></i>Top tiểu phẩm được yêu thích nhiều nhất
                        </h6>
                        <span class="oe-text-muted" style="font-size: 0.78rem;">Biểu đồ trực quan theo số lượt Favorite</span>
                    </div>
                </div>
                <div style="position: relative; height: 240px;">
                    <canvas id="oeFavoritesChart"></canvas>
                </div>
            </div>
        </c:if>

        <div class="table-responsive">
            <table class="table oe-table align-middle mb-0">
                <thead>
                    <tr>
                        <th>Video Title</th>
                        <th class="text-center">Favorite Count</th>
                        <th class="text-center">Newest Date</th>
                        <th class="text-center">Oldest Date</th>
                        <th class="text-end">Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:choose>
                        <c:when test="${empty favoriteReports}">
                            <tr><td colspan="5" class="text-center oe-text-muted py-4">Chưa có dữ liệu yêu thích.</td></tr>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="r" items="${favoriteReports}">
                                <tr class="oe-fav-report-row"
                                    data-title="${fn:escapeXml(r.videoTitle)}"
                                    data-count="${r.favoriteCount}">
                                    <td>
                                        <div class="fw-semibold oe-text-ink"><c:out value="${r.videoTitle}"/></div>
                                        <code class="oe-text-muted small"><c:out value="${r.videoId}"/></code>
                                    </td>
                                    <td class="text-center">
                                        <span class="badge bg-danger-subtle text-danger-emphasis rounded-pill px-3 py-1 fw-bold tabular-nums">
                                            <i class="bi bi-heart-fill me-1"></i>${r.favoriteCount}
                                        </span>
                                    </td>
                                    <td class="text-center oe-text-muted small tabular-nums"><fmt:formatDate value="${r.newestDate}" pattern="dd/MM/yyyy"/></td>
                                    <td class="text-center oe-text-muted small tabular-nums"><fmt:formatDate value="${r.oldestDate}" pattern="dd/MM/yyyy"/></td>
                                    <td class="text-end">
                                        <a href="${pageContext.request.contextPath}/admin/reports?tab=favorite-users&amp;favVideoId=${fn:escapeXml(r.videoId)}"
                                           class="btn btn-sm btn-oe-soft px-3">
                                            View Users <i class="bi bi-arrow-right ms-1"></i>
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </tbody>
            </table>
        </div>

        <c:if test="${not empty favoriteReports}">
            <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.4/dist/chart.umd.min.js"></script>
            <script>
                (function () {
                    var oeFavChart = null;
                    function buildFavoritesChart(theme) {
                        var canvas = document.getElementById('oeFavoritesChart');
                        if (!canvas || typeof Chart === 'undefined') {
                            return;
                        }
                        var rows = document.querySelectorAll('.oe-fav-report-row');
                        var labels = [];
                        var counts = [];
                        var limit = Math.min(rows.length, 6);
                        for (var i = 0; i < limit; i++) {
                            var title = rows[i].getAttribute('data-title') || '';
                            if (title.length > 34) {
                                title = title.substring(0, 34) + '...';
                            }
                            labels.push(title);
                            counts.push(parseInt(rows[i].getAttribute('data-count'), 10) || 0);
                        }
                        var isDark = theme !== 'light';
                        var tickColor = isDark ? '#cbd5e1' : '#334155';
                        var gridColor = isDark ? 'rgba(148, 163, 184, 0.12)' : 'rgba(15, 23, 42, 0.08)';

                        if (oeFavChart) {
                            oeFavChart.destroy();
                        }
                        oeFavChart = new Chart(canvas, {
                            type: 'bar',
                            data: {
                                labels: labels,
                                datasets: [{
                                    label: 'Favorites',
                                    data: counts,
                                    backgroundColor: 'rgba(225, 29, 72, 0.85)',
                                    hoverBackgroundColor: '#f97316',
                                    borderRadius: 8,
                                    barThickness: 22
                                }]
                            },
                            options: {
                                indexAxis: 'y',
                                responsive: true,
                                maintainAspectRatio: false,
                                plugins: {
                                    legend: { display: false }
                                },
                                scales: {
                                    x: {
                                        beginAtZero: true,
                                        ticks: { precision: 0, color: tickColor },
                                        grid: { color: gridColor }
                                    },
                                    y: {
                                        ticks: { color: tickColor, font: { weight: '600', size: 12 } },
                                        grid: { display: false }
                                    }
                                }
                            }
                        });
                    }

                    document.addEventListener('DOMContentLoaded', function () {
                        var theme = document.documentElement.getAttribute('data-theme') || 'dark';
                        buildFavoritesChart(theme);
                    });

                    window.onOeThemeChange = function (newTheme) {
                        buildFavoritesChart(newTheme);
                    };
                })();
            </script>
        </c:if>
    </c:if>

    <c:if test="${activeTab == 'favorite-users'}">
        <form action="${pageContext.request.contextPath}/admin/reports" method="get"
              class="row g-2 align-items-center mb-4 p-3 oe-desc-box">
            <input type="hidden" name="tab" value="favorite-users">
            <div class="col-auto">
                <label class="fw-semibold small oe-text-secondary mb-0">Video Title:</label>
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
                <span class="oe-pill-stat tabular-nums">
                    ${fn:length(favoriteUsers)} lượt thích
                </span>
            </div>
        </form>

        <div class="table-responsive">
            <table class="table oe-table align-middle mb-0">
                <thead>
                    <tr>
                        <th>Username</th>
                        <th>Fullname</th>
                        <th>Email</th>
                        <th>Video Title</th>
                        <th class="text-center">Favorite Date</th>
                    </tr>
                </thead>
                <tbody>
                    <c:choose>
                        <c:when test="${empty favoriteUsers}">
                            <tr><td colspan="5" class="text-center oe-text-muted py-4">Chưa có người dùng nào yêu thích tiểu phẩm này.</td></tr>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="f" items="${favoriteUsers}">
                                <tr>
                                    <td>
                                        <div class="d-flex align-items-center gap-2">
                                            <span class="oe-avatar-badge text-uppercase">${fn:substring(f.user.id, 0, 1)}</span>
                                            <code class="oe-text-secondary fw-semibold"><c:out value="${f.user.id}"/></code>
                                        </div>
                                    </td>
                                    <td class="fw-semibold oe-text-ink"><c:out value="${f.user.fullname}"/></td>
                                    <td class="oe-text-muted small"><c:out value="${f.user.email}"/></td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${f.video.active}">
                                                <a href="${pageContext.request.contextPath}/detail?id=${fn:escapeXml(f.video.id)}"
                                                   class="text-decoration-none fw-medium oe-text-ink">
                                                    <c:out value="${f.video.title}"/>
                                                </a>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="fw-medium oe-text-muted"><c:out value="${f.video.title}"/></span>
                                                <span class="badge bg-secondary-subtle text-secondary-emphasis ms-1">Inactive</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="text-center oe-text-muted small tabular-nums">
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
              class="row g-2 align-items-center mb-4 p-3 oe-desc-box">
            <input type="hidden" name="tab" value="shared-friends">
            <div class="col-auto">
                <label class="fw-semibold small oe-text-secondary mb-0">Video Title:</label>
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
                <span class="oe-pill-stat tabular-nums">
                    ${fn:length(sharedFriends)} lượt chia sẻ
                </span>
            </div>
        </form>

        <div class="table-responsive">
            <table class="table oe-table align-middle mb-0">
                <thead>
                    <tr>
                        <th>Sender Name</th>
                        <th>Sender Email</th>
                        <th>Video Title</th>
                        <th>Receiver Email</th>
                        <th class="text-center">Sent Date</th>
                    </tr>
                </thead>
                <tbody>
                    <c:choose>
                        <c:when test="${empty sharedFriends}">
                            <tr><td colspan="5" class="text-center oe-text-muted py-4">Chưa có lượt chia sẻ nào.</td></tr>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="s" items="${sharedFriends}">
                                <tr>
                                    <td class="fw-semibold oe-text-ink"><c:out value="${s.user.fullname}"/></td>
                                    <td class="oe-text-muted small"><c:out value="${s.user.email}"/></td>
                                    <td class="small fw-medium oe-text-ink"><c:out value="${s.video.title}"/></td>
                                    <td><span class="oe-pill-stat py-1 px-2 fw-normal"><c:out value="${s.emails}"/></span></td>
                                    <td class="text-center oe-text-muted small tabular-nums"><fmt:formatDate value="${s.shareDate}" pattern="dd/MM/yyyy"/></td>
                                </tr>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </tbody>
            </table>
        </div>
    </c:if>
</div>
