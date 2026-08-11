<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core" %>
<%@taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<jsp:include page="header.jsp" />

<style>
    /* Bo góc mịn cho ảnh đại diện chính */
    .profile-avatar-display {
        transition: transform 0.3s ease;
    }
    .profile-avatar-display:hover {
        transform: scale(1.03);
    }
</style>

<div class="container my-5">
    <h3 class="page-heading-premium"><i class="bi bi-person-circle"></i>Thông tin tài khoản</h3>

    <div class="row g-4">
        <div class="col-lg-4">
            <div class="card card-premium-surface p-4 text-center">
                <div class="mb-3 d-inline-block position-relative mx-auto">
                    <img src="${pageContext.request.contextPath}/images/${sessionScope.user.avatar}" alt="Avatar" class="profile-avatar-display rounded-circle avatar-ring-premium" style="width: 125px; height: 125px; object-fit: cover;" onerror="this.src='https://cdn-icons-png.flaticon.com/512/149/149071.png'">
                </div>
                <h5 class="fw-bold text-dark mb-1">${sessionScope.user.fullName}</h5>
                <div class="mb-3">
                    <span class="badge badge-premium-gold rounded-pill px-3 py-1.5" style="font-size: 0.75rem; letter-spacing: 0.3px;">
                        ${sessionScope.account.role}
                    </span>
                </div>
                <hr class="w-100 my-3 opacity-10">
                
                <div class="text-start small text-secondary px-2">
                    <p class="mb-2.5 d-flex align-items-center gap-2">
                        <i class="bi bi-envelope text-muted"></i>
                        <span><strong>Email:</strong> ${sessionScope.account.email}</span>
                    </p>
                    <p class="mb-2.5 d-flex align-items-center gap-2">
                        <i class="bi bi-calendar-check text-muted"></i>
                        <span><strong>Ngày tham gia:</strong> <fmt:formatDate value="${sessionScope.account.createdDate}" pattern="dd/MM/yyyy"/></span>
                    </p>
                    <p class="mb-0 d-flex align-items-center gap-2">
                        <i class="bi bi-shield-check text-muted"></i>
                        <span><strong>Trạng thái:</strong> <span class="badge bg-success-subtle text-success px-2 py-1 rounded-2">Hoạt động</span></span>
                    </p>
                </div>
            </div>
        </div>

        <div class="col-lg-8">
            <div class="card card-premium-surface p-4">
                <h5 class="section-title-premium"><i class="bi bi-pencil-square"></i>Cập nhật thông tin</h5>

                <c:if test="${not empty message}">
                    <div class="alert alert-success alert-dismissible fade show border-0 shadow-sm rounded-3 d-flex align-items-center mb-4" role="alert">
                        <i class="bi bi-check-circle-fill me-2 fs-5"></i>
                        <div class="small fw-medium">${message}</div>
                        <button type="button" class="btn-close shadow-none" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                </c:if>

                <c:if test="${not empty error}">
                    <div class="alert alert-danger alert-dismissible fade show border-0 shadow-sm rounded-3 d-flex align-items-center mb-4" role="alert">
                        <i class="bi bi-exclamation-triangle-fill me-2"></i>
                        <div class="small fw-medium">${error}</div>
                        <button type="button" class="btn-close shadow-none" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                </c:if>

                <form action="profile" method="POST" class="m-0">
                    <div class="mb-3">
                        <label for="email" class="form-label small fw-semibold text-secondary">Địa chỉ Email (Không thể thay đổi)</label>
                        <div class="input-group">
                            <span class="input-group-text bg-light border-end-0 text-muted"><i class="bi bi-lock-fill"></i></span>
                            <input type="email" class="form-control border-start-0 ps-1" id="email" value="${sessionScope.account.email}" readonly>
                        </div>
                    </div>

                    <div class="mb-3">
                        <label for="fullName" class="form-label small fw-semibold text-secondary">Họ và tên <span class="text-danger">*</span></label>
                        <input type="text" class="form-control rounded-3 py-2" id="fullName" name="fullName" required 
                               value="${sessionScope.user.fullName}" placeholder="Nhập họ và tên đầy đủ của bạn">
                    </div>

                    <div class="mb-3">
                        <label for="phone" class="form-label small fw-semibold text-secondary">Số điện thoại</label>
                        <input type="tel" class="form-control rounded-3 py-2" id="phone" name="phone" 
                               value="${sessionScope.user.phone}" placeholder="Nhập số điện thoại liên hệ">
                    </div>

                    <div class="mb-3">
                        <label for="address" class="form-label small fw-semibold text-secondary">Địa chỉ giao hàng mặc định</label>
                        <textarea class="form-control rounded-3" id="address" name="address" rows="3" placeholder="Nhập số nhà, tên đường, phường/xã, quận/huyện...">${sessionScope.user.address}</textarea>
                    </div>

                    <div class="mb-4">
                        <label class="form-label small fw-semibold text-secondary d-block mb-2.5">Thay đổi ảnh đại diện</label>
                        <div class="d-flex gap-3 flex-wrap align-items-center">
                            <div class="form-check form-check-inline p-0 m-0">
                                <input type="radio" name="avatar" id="avatar1" value="avatar1.png" class="btn-check" ${sessionScope.user.avatar eq 'avatar1.png' ? 'checked' : ''}>
                                <label for="avatar1" class="btn avatar-preset-premium">
                                    <img src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png" class="rounded-circle" style="width: 46px; height: 46px; object-fit: cover;" alt="Avatar Boy">
                                </label>
                            </div>
                            <div class="form-check form-check-inline p-0 m-0">
                                <input type="radio" name="avatar" id="avatar2" value="avatar2.png" class="btn-check" ${sessionScope.user.avatar eq 'avatar2.png' ? 'checked' : ''}>
                                <label for="avatar2" class="btn avatar-preset-premium">
                                    <img src="https://cdn-icons-png.flaticon.com/512/3135/3135768.png" class="rounded-circle" style="width: 46px; height: 46px; object-fit: cover;" alt="Avatar Girl">
                                </label>
                            </div>
                            <div class="form-check form-check-inline p-0 m-0">
                                <input type="radio" name="avatar" id="avatar3" value="avatar3.png" class="btn-check" ${sessionScope.user.avatar eq 'avatar3.png' ? 'checked' : ''}>
                                <label for="avatar3" class="btn avatar-preset-premium">
                                    <img src="https://cdn-icons-png.flaticon.com/512/4140/4140037.png" class="rounded-circle" style="width: 46px; height: 46px; object-fit: cover;" alt="Avatar Hipster">
                                </label>
                            </div>
                            <div class="form-check form-check-inline p-0 m-0">
                                <input type="radio" name="avatar" id="avatarDefault" value="default-avatar.png" class="btn-check" ${sessionScope.user.avatar eq 'default-avatar.png' ? 'checked' : ''}>
                                <label for="avatarDefault" class="btn avatar-preset-premium">
                                    <img src="https://cdn-icons-png.flaticon.com/512/149/149071.png" class="rounded-circle" style="width: 46px; height: 46px; object-fit: cover;" alt="Avatar Default">
                                </label>
                            </div>
                        </div>
                    </div>

                    <div class="pt-2 border-top border-light-subtle">
                        <button type="submit" class="btn btn-premium-gold px-4" style="padding-top: 0.75rem; padding-bottom: 0.75rem;">
                            Lưu Thay Đổi <i class="bi bi-save ms-1"></i>
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<jsp:include page="footer.jsp" />