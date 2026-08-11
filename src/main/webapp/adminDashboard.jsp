<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core" %>
<%@taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<jsp:include page="header.jsp" />

<div class="container my-5">
    <div class="admin-page-header">
        <div>
            <h3 class="page-heading-premium"><i class="bi bi-grid-1x2-fill"></i>Tổng quan hệ thống</h3>
            <p class="text-muted small mb-0">Chào mừng trở lại, Admin. Dưới đây là hiệu suất kinh doanh hôm nay.</p>
        </div>
        <span class="badge badge-premium-gold rounded-pill px-3 py-2 small text-uppercase" style="letter-spacing: 0.4px;">
            <i class="bi bi-shield-lock-fill me-1"></i>Admin Mode
        </span>
    </div>

    <div class="row g-4 mb-5">
        <div class="col-md-4">
            <div class="admin-stat-tile">
                <div>
                    <span class="stat-label">Tổng sản phẩm</span>
                    <h2 class="stat-value">${totalProducts}</h2>
                </div>
                <div class="stat-icon stat-icon-navy">
                    <i class="bi bi-box-seam-fill"></i>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="admin-stat-tile">
                <div>
                    <span class="stat-label">Tổng đơn hàng</span>
                    <h2 class="stat-value">${totalOrders}</h2>
                </div>
                <div class="stat-icon stat-icon-sapphire">
                    <i class="bi bi-receipt-cutoff"></i>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="admin-stat-tile">
                <div>
                    <span class="stat-label">Doanh thu đạt được</span>
                    <h2 class="stat-value" style="color: var(--gold-600);">
                        <fmt:formatNumber value="${totalRevenue}" type="currency" currencySymbol="đ" maxFractionDigits="0" />
                    </h2>
                </div>
                <div class="stat-icon stat-icon-gold">
                    <i class="bi bi-currency-exchange"></i>
                </div>
            </div>
        </div>
    </div>

    <h5 class="fw-bold text-secondary text-uppercase mb-4" style="font-size: 0.8rem; letter-spacing: 0.6px;"><i class="bi bi-sliders me-2"></i>Phân hệ quản trị nhanh</h5>

    <div class="row row-cols-1 row-cols-md-2 row-cols-xl-4 g-4">
        <div class="col">
            <div class="admin-quicklink">
                <div>
                    <div class="ql-icon"><i class="bi bi-box-fill"></i></div>
                    <h5 class="fw-bold text-dark mb-2">Quản lý Sản phẩm</h5>
                    <p class="text-muted small mb-4">Thêm mới, sửa đổi thông tin sản phẩm, cập nhật số lượng tồn kho.</p>
                </div>
                <a href="admin-product" class="btn btn-outline-premium-gold rounded-pill px-4 py-2 small w-100">Truy cập</a>
            </div>
        </div>

        <div class="col">
            <div class="admin-quicklink">
                <div>
                    <div class="ql-icon"><i class="bi bi-tags-fill"></i></div>
                    <h5 class="fw-bold text-dark mb-2">Quản lý Danh mục</h5>
                    <p class="text-muted small mb-4">Phân loại sách và văn phòng phẩm, quản lý danh mục hiển thị hệ thống.</p>
                </div>
                <a href="admin-category" class="btn btn-outline-premium-gold rounded-pill px-4 py-2 small w-100">Truy cập</a>
            </div>
        </div>

        <div class="col">
            <div class="admin-quicklink">
                <div>
                    <div class="ql-icon"><i class="bi bi-receipt"></i></div>
                    <h5 class="fw-bold text-dark mb-2">Quản lý Đơn hàng</h5>
                    <p class="text-muted small mb-4">Xem chi tiết hóa đơn đặt hàng và xử lý cập nhật trạng thái vận chuyển.</p>
                </div>
                <a href="admin-order" class="btn btn-outline-premium-gold rounded-pill px-4 py-2 small w-100">Truy cập</a>
            </div>
        </div>

        <div class="col">
            <div class="admin-quicklink">
                <div>
                    <div class="ql-icon"><i class="bi bi-bar-chart-line-fill"></i></div>
                    <h5 class="fw-bold text-dark mb-2">Báo cáo & Thống kê</h5>
                    <p class="text-muted small mb-4">Tổng hợp doanh thu chi tiết, lọc đơn hàng và xem sản phẩm bán chạy.</p>
                </div>
                <a href="admin-report" class="btn btn-outline-premium-gold rounded-pill px-4 py-2 small w-100">Xem báo cáo</a>
            </div>
        </div>
    </div>
</div>

<jsp:include page="footer.jsp" />