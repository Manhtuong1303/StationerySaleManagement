<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>

<jsp:include page="header.jsp" />

<div class="container-fluid auth-ambient my-4">
    <div class="row justify-content-center align-items-center">
        <div class="col-md-6 col-lg-5">
            <div class="auth-glass-card">
                <div class="text-center mb-4">
                    <div class="auth-icon-premium mb-3">
                        <i class="bi bi-key"></i>
                    </div>
                    <h3 class="auth-title-premium m-0">Quên Mật Khẩu?</h3>
                    <p class="auth-subtitle-premium small mt-1">Nhập email của bạn để nhận mã xác nhận</p>
                </div>

                <c:if test="${not empty error}">
                    <div class="alert auth-alert-premium alert-danger mb-4 small d-flex align-items-center" role="alert">
                        <i class="bi bi-exclamation-triangle-fill me-2 fs-6"></i>
                        <div><strong>Lỗi:</strong> ${error}</div>
                    </div>
                </c:if>

                <c:if test="${not empty success}">
                    <div class="alert auth-alert-premium mb-4 small d-flex align-items-center" role="alert">
                        <i class="bi bi-check-circle-fill me-2 fs-6"></i>
                        <div><strong>Thành công!</strong> ${success}</div>
                    </div>

                    <form method="POST" action="reset-password">
                        <div class="mb-3">
                            <label for="resetCode" class="auth-label-premium">Mã xác nhận</label>
                            <div class="premium-input-group">
                                <i class="bi bi-shield-check premium-input-icon"></i>
                                <input type="text" class="premium-input" id="resetCode" name="resetCode" placeholder="Nhập mã 6 chữ số" required>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label for="newPassword" class="auth-label-premium">Mật khẩu mới</label>
                            <div class="premium-input-group">
                                <i class="bi bi-lock premium-input-icon"></i>
                                <input type="password" class="premium-input" id="newPassword" name="newPassword" placeholder="Nhập mật khẩu mới" required>
                            </div>
                        </div>

                        <div class="mb-4">
                            <label for="confirmPassword" class="auth-label-premium">Xác nhận mật khẩu</label>
                            <div class="premium-input-group">
                                <i class="bi bi-shield-lock premium-input-icon"></i>
                                <input type="password" class="premium-input" id="confirmPassword" name="confirmPassword" placeholder="Nhập lại mật khẩu" required>
                            </div>
                        </div>

                        <button type="submit" class="btn btn-auth-premium w-100 mb-3">Đặt Lại Mật Khẩu</button>
                    </form>
                </c:if>

                <c:if test="${empty success}">
                    <form method="POST" action="forgot-password">
                        <div class="mb-4">
                            <label for="email" class="auth-label-premium">Địa chỉ Email</label>
                            <div class="premium-input-group">
                                <i class="bi bi-envelope premium-input-icon"></i>
                                <input type="email" class="premium-input" id="email" name="email" placeholder="example@email.com" required value="${email}">
                            </div>
                        </div>

                        <button type="submit" class="btn btn-auth-premium w-100 mb-3">Gửi Mã Xác Nhận</button>
                    </form>
                </c:if>

                <div class="text-center mt-3 pt-3 border-top auth-divider-premium">
                    <span class="auth-muted-premium small">Nhớ mật khẩu? </span>
                    <a href="login" class="auth-switch-link small">Đăng nhập</a>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="footer.jsp" />
