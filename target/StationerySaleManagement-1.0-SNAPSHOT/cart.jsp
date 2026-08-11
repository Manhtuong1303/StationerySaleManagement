<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core" %>
<%@taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<jsp:include page="header.jsp" />

<style>
    .cart-img {
        width: 65px;
        height: 65px;
        object-fit: cover;
        border-radius: 10px;
        box-shadow: 0 4px 8px rgba(0,0,0,0.05);
    }
    .summary-card-premium {
        position: sticky;
        top: 20px;
    }
    .btn-action-delete {
        width: 34px;
        height: 34px;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        transition: all 0.2s ease;
    }
</style>

<div class="container my-5">
    <h3 class="page-heading-premium"><i class="bi bi-cart3"></i>Giỏ hàng của bạn</h3>

    <c:if test="${not empty error}">
        <div class="alert alert-danger alert-dismissible fade show border-0 shadow-sm rounded-4 p-3 mb-4" role="alert">
            <div class="d-flex align-items-center">
                <i class="bi bi-exclamation-triangle-fill me-3 fs-4 text-danger"></i>
                <div><strong>Lỗi tác vụ!</strong> ${error}</div>
            </div>
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
    </c:if>

    <c:choose>
        <%-- TRƯỜNG HỢP GIỎ HÀNG TRỐNG --%>
        <c:when test="${empty cart or empty cart.items}">
            <div class="card card-premium-surface empty-state-premium my-5">
                <div class="empty-icon">
                    <i class="bi bi-cart-x"></i>
                </div>
                <h4 class="mb-2">Giỏ hàng của bạn đang trống!</h4>
                <p class="text-muted mx-auto" style="max-width: 500px;">Hãy nhanh tay lấp đầy giỏ hàng bằng những cuốn sách hay truyền cảm hứng và những món văn phòng phẩm chất lượng nhất nhé.</p>
                <div class="mt-3">
                    <a href="products" class="btn btn-premium-gold px-5">
                        <i class="bi bi-bag-plus me-2"></i>Mua sắm ngay bây giờ
                    </a>
                </div>
            </div>
        </c:when>

        <%-- TRƯỜNG HỢP CÓ SẢN PHẨM TRONG GIỎ HÀNG --%>
        <c:otherwise>
            <div class="row g-4">
                <div class="col-lg-8">
                    <div class="card card-premium-surface p-4">
                        <div class="table-responsive">
                            <table class="table table-premium align-middle mb-0">
                                <thead>
                                    <tr>
                                        <th scope="col" class="ps-2" style="width: 90px;">Hình ảnh</th>
                                        <th scope="col">Thông tin sản phẩm</th>
                                        <th scope="col" style="width: 120px;">Đơn giá</th>
                                        <th scope="col" style="width: 110px;">Số lượng</th>
                                        <th scope="col" style="width: 140px;">Thành tiền</th>
                                        <th scope="col" class="text-center" style="width: 80px;">Xóa</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="item" items="${cart.items}">
                                        <tr>
                                            <td class="ps-2">
                                                <img src="${pageContext.request.contextPath}/images/${item.product.imageUrl}" alt="${item.product.productName}" class="cart-img border" onerror="this.src='https://placehold.co/100x100?text=SP'">
                                            </td>
                                            
                                            <td>
                                                <h6 class="mb-1 fw-bold">
                                                    <a href="product-detail?id=${item.product.productId}" class="text-dark text-decoration-none hover-primary" style="font-size: 0.95rem;">${item.product.productName}</a>
                                                </h6>
                                                <span class="badge bg-light text-secondary border small"><i class="bi bi-boxes me-1"></i>Còn lại: ${item.product.quantity}</span>
                                            </td>
                                            
                                            <td>
                                                <span class="fw-medium text-secondary"><fmt:formatNumber value="${item.product.price}" type="currency" currencySymbol="đ" maxFractionDigits="0" /></span>
                                            </td>
                                            
                                            <td>
                                                <form action="remove-cart" method="POST" class="m-0">
                                                    <input type="hidden" name="cartItemId" value="${item.cartItemId}">
                                                    <input type="hidden" name="action" value="update">
                                                    <input type="number" name="quantity" value="${item.quantity}" min="1" max="${item.product.quantity}"
                                                           class="form-control form-control-sm text-center qty-input-premium"
                                                           style="max-width: 80px; font-weight: 600;"
                                                           onchange="this.form.submit();">
                                                </form>
                                            </td>
                                            
                                            <td>
                                                <span class="fw-bold" style="font-size: 1rem; color: var(--navy-900, #0d1b2a);"><fmt:formatNumber value="${item.product.price * item.quantity}" type="currency" currencySymbol="đ" maxFractionDigits="0" /></span>
                                            </td>
                                            
                                            <td class="text-center">
                                                <form action="remove-cart" method="POST" class="m-0" onsubmit="confirmDelete(event, 'sản phẩm trong giỏ');">
                                                    <input type="hidden" name="cartItemId" value="${item.cartItemId}">
                                                    <input type="hidden" name="action" value="remove">
                                                    <button type="submit" class="btn btn-outline-danger btn-action-delete rounded-circle btn-sm" title="Xóa khỏi giỏ hàng">
                                                        <i class="bi bi-trash"></i>
                                                    </button>
                                                </form>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>

                <div class="col-lg-4">
                    <div class="card card-premium-surface summary-card-premium p-4">
                        <h5 class="section-title-premium"><i class="bi bi-receipt"></i>Tóm tắt đơn hàng</h5>

                        <div class="d-flex justify-content-between align-items-center mb-3">
                            <span class="text-secondary small fw-medium">Tổng số lượng:</span>
                            <span class="fw-bold text-dark">${cart.totalQuantity} sản phẩm</span>
                        </div>

                        <div class="d-flex justify-content-between align-items-center mb-4">
                            <span class="text-secondary small fw-medium">Phí vận chuyển:</span>
                            <span class="text-success small fw-bold">Miễn phí</span>
                        </div>

                        <div class="summary-total-premium mb-4">
                            <div class="summary-label">Tổng tiền thanh toán</div>
                            <div class="summary-value"><fmt:formatNumber value="${cart.totalAmount}" type="currency" currencySymbol="đ" maxFractionDigits="0" /></div>
                        </div>

                        <div class="d-grid gap-2">
                            <a href="checkout" class="btn btn-premium-gold py-2.5 d-flex align-items-center justify-content-center gap-2 fs-6">
                                Tiến Hành Thanh Toán <i class="bi bi-arrow-right-short fs-5"></i>
                            </a>
                            <a href="products" class="btn btn-outline-premium-gold rounded-pill py-2.5 fw-semibold small">
                                <i class="bi bi-arrow-left me-1"></i> Tiếp tục mua hàng
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<jsp:include page="footer.jsp" />