<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="header.jsp" />

<div class="container-fluid auth-ambient my-4">
    <div class="row justify-content-center align-items-center">
        <div class="col-md-6 col-lg-5">
            <div class="auth-glass-card">
                <div class="text-center mb-4">
                    <div class="auth-icon-premium mb-3">
                        <i class="bi bi-shield-lock"></i>
                    </div>
                    <h3 class="auth-title-premium m-0">Đăng Nhập</h3>
                    <p class="auth-subtitle-premium small mt-1">Vui lòng truy cập tài khoản để tiếp tục mua sắm</p>
                </div>

                <c:if test="${not empty error}">
                    <div class="alert auth-alert-premium alert-danger alert-dismissible fade show mb-4 small d-flex align-items-center" role="alert">
                        <i class="bi bi-exclamation-triangle-fill me-2 fs-6"></i>
                        <div>${error}</div>
                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                </c:if>

                <c:if test="${not empty message}">
                    <div class="alert auth-alert-premium mb-4 small d-flex align-items-center" role="alert">
                        <i class="bi bi-check-circle-fill me-2 fs-6"></i>
                        <div>${message}</div>
                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                </c:if>

                <form action="login" method="POST">
                    <c:if test="${not empty param.next}">
                        <input type="hidden" name="next" value="${param.next}" />
                    </c:if>
                    <c:if test="${not empty next}">
                        <input type="hidden" name="next" value="${next}" />
                    </c:if>

                    <div class="mb-3">
                        <label for="email" class="auth-label-premium">Địa chỉ Email</label>
                        <div class="premium-input-group">
                            <i class="bi bi-envelope premium-input-icon"></i>
                            <input type="email" class="premium-input" id="email" name="email" required placeholder="nhapemail@gmail.com" value="${email}">
                        </div>
                    </div>

                    <div class="mb-4">
                        <label for="password" class="auth-label-premium">Mật khẩu</label>
                        <div class="premium-input-group">
                            <i class="bi bi-lock premium-input-icon"></i>
                            <input type="password" class="premium-input" id="password" name="password" required placeholder="••••••••">
                        </div>
                        <div class="text-end mt-2">
                            <a href="forgot-password" class="auth-forgot-link">Quên mật khẩu?</a>
                        </div>
                    </div>

                    <button type="submit" class="btn btn-auth-premium w-100 d-flex align-items-center justify-content-center gap-2 mb-3">
                        Đăng Nhập <i class="bi bi-box-arrow-in-right fs-5"></i>
                    </button>
                </form>

                <div class="text-center mt-4 pt-3 border-top auth-divider-premium">
                    <span class="auth-muted-premium small">Chưa có tài khoản? </span>
                    <a href="register" class="auth-switch-link small">Đăng ký ngay</a>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="footer.jsp" />