<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="header.jsp" />

<div class="container-fluid auth-ambient my-4">
    <div class="row justify-content-center">
        <div class="col-md-9 col-lg-8">
            <div class="auth-glass-card">
                <div class="text-center mb-4">
                    <div class="auth-icon-premium mb-3">
                        <i class="bi bi-person-plus"></i>
                    </div>
                    <h3 class="auth-title-premium mb-2">Đăng Ký Tài Khoản</h3>
                    <p class="auth-subtitle-premium small mb-0">Vui lòng điền đầy đủ thông tin bên dưới để tạo tài khoản mới</p>
                </div>

                <c:if test="${not empty error}">
                    <div class="alert auth-alert-premium alert-danger alert-dismissible fade show d-flex align-items-center mb-4" role="alert">
                        <i class="bi bi-exclamation-triangle-fill me-2 fs-5"></i>
                        <div class="small fw-medium">${error}</div>
                        <button type="button" class="btn-close shadow-none" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                </c:if>

                <form action="register" method="POST" class="m-0">
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label for="email" class="auth-label-premium">Địa chỉ Email<span class="req-dot"></span></label>
                            <div class="premium-input-group">
                                <i class="bi bi-envelope premium-input-icon"></i>
                                <input type="email" class="premium-input" id="email" name="email" required placeholder="nhapemail@gmail.com" value="${email}">
                            </div>
                        </div>

                        <div class="col-md-6 mb-3">
                            <label for="fullName" class="auth-label-premium">Họ và tên<span class="req-dot"></span></label>
                            <div class="premium-input-group">
                                <i class="bi bi-person premium-input-icon"></i>
                                <input type="text" class="premium-input" id="fullName" name="fullName" required placeholder="Nguyễn Văn A" value="${fullName}">
                            </div>
                        </div>

                        <div class="col-md-6 mb-3">
                            <label for="phone" class="auth-label-premium">Số điện thoại</label>
                            <div class="premium-input-group">
                                <i class="bi bi-telephone premium-input-icon"></i>
                                <input type="tel" class="premium-input" id="phone" name="phone" placeholder="0912345678" value="${phone}">
                            </div>
                        </div>

                        <div class="col-md-6 mb-3">
                            <label for="address" class="auth-label-premium">Địa chỉ giao hàng</label>
                            <div class="premium-input-group">
                                <i class="bi bi-geo-alt premium-input-icon"></i>
                                <input type="text" class="premium-input" id="address" name="address" placeholder="Số 12, Ngõ 34, Phố X, Quận Y" value="${address}">
                            </div>
                        </div>

                        <div class="col-md-6 mb-3">
                            <label for="password" class="auth-label-premium">Mật khẩu<span class="req-dot"></span></label>
                            <div class="premium-input-group">
                                <i class="bi bi-lock premium-input-icon"></i>
                                <input type="password" class="premium-input" id="password" name="password" required placeholder="Mật khẩu (>= 6 ký tự)">
                            </div>
                        </div>

                        <div class="col-md-6 mb-3">
                            <label for="confirmPassword" class="auth-label-premium">Xác nhận mật khẩu<span class="req-dot"></span></label>
                            <div class="premium-input-group">
                                <i class="bi bi-shield-lock premium-input-icon"></i>
                                <input type="password" class="premium-input" id="confirmPassword" name="confirmPassword" required placeholder="Nhập lại mật khẩu">
                            </div>
                        </div>
                    </div>

                    <button type="submit" class="btn btn-auth-premium w-100 mt-2 mb-2">
                        Đăng Ký Tài Khoản <i class="bi bi-person-plus-fill ms-1"></i>
                    </button>
                </form>

                <div class="text-center mt-4 pt-3 border-top auth-divider-premium">
                    <span class="auth-muted-premium small">Đã có tài khoản? </span>
                    <a href="login" class="auth-switch-link small ms-1">Đăng nhập ngay</a>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="footer.jsp" />