<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>

<div class="row justify-content-center py-4">
    <div class="col-md-10 col-lg-8">
        <div class="oe-auth-card">
            <div class="p-4 p-md-5">
                <div class="d-flex flex-wrap align-items-center justify-content-between gap-3 pb-4 mb-4 border-bottom">
                    <div class="d-flex align-items-center gap-3">
                        <span class="oe-user-avatar" style="width: 52px; height: 52px; font-size: 1.2rem;">
                            ${fn:substring(formUser.id, 0, 1)}
                        </span>
                        <div>
                            <h4 class="fw-bold mb-0 oe-text-ink"><c:out value="${formUser.fullname}"/></h4>
                            <div class="d-flex align-items-center gap-2 mt-1">
                                <span class="oe-text-muted small">@<c:out value="${formUser.id}"/></span>
                                <span class="badge rounded-pill ${formUser.admin ? 'bg-danger-subtle text-danger-emphasis' : 'bg-primary-subtle text-primary-emphasis'}">
                                    ${formUser.admin ? 'Admin' : 'Member'}
                                </span>
                            </div>
                        </div>
                    </div>
                    <a href="${pageContext.request.contextPath}/change-password" class="btn btn-sm btn-oe-soft px-3">
                        <i class="bi bi-shield-lock me-1"></i>Đổi mật khẩu
                    </a>
                </div>

                <c:if test="${not empty message}">
                    <div class="alert alert-success small rounded-3"><i class="bi bi-check-circle-fill me-2"></i><c:out value="${message}"/></div>
                </c:if>
                <c:if test="${not empty error}">
                    <div class="alert alert-danger small rounded-3"><i class="bi bi-exclamation-triangle-fill me-2"></i><c:out value="${error}"/></div>
                </c:if>

                <form action="${pageContext.request.contextPath}/edit-profile" method="post">
                    <div class="row g-3">
                        <div class="col-md-6">
                            <label class="form-label fw-semibold small oe-text-secondary">Username</label>
                            <input type="text" name="id" class="form-control" readonly="readonly"
                                   value="${fn:escapeXml(formUser.id)}">
                        </div>
                        <div class="col-md-6">
                            <label class="form-label fw-semibold small oe-text-secondary">Password</label>
                            <div class="input-group">
                                <input type="password" name="password" class="form-control" required="required"
                                       value="${fn:escapeXml(formUser.password)}">
                                <button class="btn" type="button" onclick="togglePasswordInput(this)" title="Hiện/Ẩn mật khẩu">
                                    <i class="bi bi-eye"></i>
                                </button>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label fw-semibold small oe-text-secondary">Fullname</label>
                            <input type="text" name="fullname" class="form-control" required="required"
                                   value="${fn:escapeXml(formUser.fullname)}">
                        </div>
                        <div class="col-md-6">
                            <label class="form-label fw-semibold small oe-text-secondary">Email Address</label>
                            <input type="email" name="email" class="form-control" required="required"
                                   value="${fn:escapeXml(formUser.email)}">
                        </div>
                    </div>
                    <div class="d-flex justify-content-between align-items-center mt-4 pt-3 border-top">
                        <a href="${pageContext.request.contextPath}/home" class="small oe-text-muted text-decoration-none fw-semibold">
                            <i class="bi bi-arrow-left me-1"></i>Về trang chủ
                        </a>
                        <button type="submit" class="btn btn-oe-primary">
                            <i class="bi bi-check2-circle me-1"></i>Update Profile
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>
