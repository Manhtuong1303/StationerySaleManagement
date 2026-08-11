<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core" %>
<%@taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<jsp:include page="header.jsp" />

<style>
    /* Làm mượt danh sách sản phẩm lặp */
    .order-item-row:last-child {
        border-bottom: none !important;
    }
    .order-card-premium {
        transition: transform 0.2s ease, box-shadow 0.2s ease;
    }
    .order-card-premium:hover {
        transform: translateY(-3px);
        box-shadow: 0 12px 28px rgba(13, 27, 42, 0.08) !important;
    }
</style>

<div class="container my-5">
    <h3 class="page-heading-premium"><i class="bi bi-clock-history"></i>Lịch sử mua hàng</h3>

    <c:if test="${not empty sessionScope.successMessage}">
        <div class="alert alert-success alert-dismissible fade show rounded-3 border-0 shadow-sm mb-4" role="alert">
            <i class="bi bi-check-circle-fill me-2"></i>${sessionScope.successMessage}
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
        <c:remove var="successMessage" scope="session" />
    </c:if>
    <c:if test="${not empty sessionScope.errorMessage}">
        <div class="alert alert-danger alert-dismissible fade show rounded-3 border-0 shadow-sm mb-4" role="alert">
            <i class="bi bi-exclamation-triangle-fill me-2"></i>${sessionScope.errorMessage}
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
        <c:remove var="errorMessage" scope="session" />
    </c:if>
    <c:if test="${not empty sessionScope.bankTransferInfo}">
        <div class="alert alert-premium-light shadow-sm mb-4 p-4" role="alert">
            <div class="d-flex gap-3">
                <div class="fs-2" style="color: var(--gold-600);">
                    <i class="bi bi-bank"></i>
                </div>
                <div class="w-100">
                    <h5 class="fw-bold mb-2" style="color: var(--navy-900);">Thông tin chuyển khoản thanh toán</h5>
                    <pre class="bg-white p-3 rounded border font-monospace mb-0 text-dark" style="white-space: pre-line; font-size: 0.95rem;">${sessionScope.bankTransferInfo}</pre>
                    <small class="text-muted mt-2 d-block">Vui lòng chuyển khoản đúng số tiền và nội dung để hệ thống tự động xác nhận đơn hàng.</small>
                </div>
            </div>
        </div>
        <c:remove var="bankTransferInfo" scope="session" />
    </c:if>

    <c:choose>
        <c:when test="${empty orders}">
            <div class="card card-premium-surface empty-state-premium">
                <div class="empty-icon">
                    <i class="bi bi-receipt-cutoff"></i>
                </div>
                <h5>Bạn chưa có đơn hàng nào!</h5>
                <p class="text-muted small max-w-md mx-auto mb-4">Hãy chọn cho mình những món đồ ưng ý nhất và hoàn thành đơn hàng đầu tiên của bạn tại StationerySale.</p>
                <a href="products" class="btn btn-premium-gold px-4">Khám phá sản phẩm <i class="bi bi-arrow-right ms-1"></i></a>
            </div>
        </c:when>

        <c:otherwise>
            <div class="d-grid gap-4">
                <c:forEach var="order" items="${orders}">
                    <c:set var="statusClass" value="" />
                    <c:choose>
                        <c:when test="${order.status eq 'Pending'}"><c:set var="statusClass" value="status-pending" /></c:when>
                        <c:when test="${order.status eq 'Confirmed'}"><c:set var="statusClass" value="status-confirmed" /></c:when>
                        <c:when test="${order.status eq 'Shipping'}"><c:set var="statusClass" value="status-shipping" /></c:when>
                        <c:when test="${order.status eq 'Completed'}"><c:set var="statusClass" value="status-completed" /></c:when>
                        <c:otherwise><c:set var="statusClass" value="status-cancelled" /></c:otherwise>
                    </c:choose>
                    <div class="card order-card-premium card-premium-surface overflow-hidden">
                        <div class="card-header bg-light-subtle border-bottom border-light py-3 px-4 d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-2">
                            <div>
                                <span class="fw-bold text-dark">Mã đơn hàng: #${order.orderId}</span>
                                <span class="text-muted ms-md-3 small d-block d-md-inline-block mt-1 mt-md-0">
                                    <i class="bi bi-calendar3 me-1"></i>Ngày đặt: <fmt:formatDate value="${order.orderDate}" pattern="dd/MM/yyyy HH:mm"/>
                                </span>
                            </div>

                            <div>
                                <span class="status-chip ${statusClass}">
                                    <c:choose>
                                        <c:when test="${order.status eq 'Pending'}"><i class="bi bi-hourglass-split"></i> Chờ xử lý</c:when>
                                        <c:when test="${order.status eq 'Confirmed'}"><i class="bi bi-check-circle"></i> Đã xác nhận</c:when>
                                        <c:when test="${order.status eq 'Shipping'}"><i class="bi bi-truck"></i> Đang giao hàng</c:when>
                                        <c:when test="${order.status eq 'Completed'}"><i class="bi bi-bag-check-fill"></i> Đã hoàn thành</c:when>
                                        <c:otherwise><i class="bi bi-x-circle"></i> Đã hủy</c:otherwise>
                                    </c:choose>
                                </span>
                            </div>
                        </div>

                        <div class="card-body px-4 py-2">
                            <div class="d-grid gap-1">
                                <c:forEach var="detail" items="${order.orderDetails}">
                                    <div class="d-flex align-items-center gap-3 py-3 border-bottom order-item-row">
                                        <img src="${pageContext.request.contextPath}/${detail.product.imageUrl}" alt="${detail.product.productName}" class="rounded border" style="width: 56px; height: 56px; object-fit: cover;" onerror="this.src='https://placehold.co/100x100?text=SP'">
                                        <div class="flex-grow-1">
                                            <h6 class="mb-1 fw-semibold text-dark" style="font-size: 0.9rem;">
                                                <a href="product-detail?id=${detail.product.productId}" class="text-dark text-decoration-none hover-primary">${detail.product.productName}</a>
                                            </h6>
                                            <small class="text-muted d-block">Số lượng: <span class="text-dark fw-medium">${detail.quantity}</span> &times; <fmt:formatNumber value="${detail.price}" type="currency" currencySymbol="đ" maxFractionDigits="0" /></small>
                                        </div>
                                        <div class="text-end">
                                            <span class="fw-semibold text-dark" style="font-size: 0.95rem;"><fmt:formatNumber value="${detail.price * detail.quantity}" type="currency" currencySymbol="đ" maxFractionDigits="0" /></span>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                        </div>

                        <div class="card-footer bg-light-subtle border-top border-light py-3 px-4 d-flex flex-column flex-sm-row justify-content-between align-items-sm-center gap-3">
                            <div>
                                <c:if test="${order.status eq 'Pending'}">
                                    <form action="orders" method="POST" onsubmit="return confirmCancelOrder(event);">
                                        <input type="hidden" name="orderId" value="${order.orderId}">
                                        <input type="hidden" name="action" value="cancel">
                                        <button type="submit" class="btn btn-outline-danger btn-sm rounded-pill px-3 fw-medium">
                                            <i class="bi bi-x-circle me-1"></i>Yêu cầu huỷ đơn
                                        </button>
                                    </form>
                                </c:if>
                            </div>
                            <div class="text-sm-end">
                                <c:if test="${not empty order.voucherCode and order.discountAmount > 0}">
                                    <div class="small mb-1">
                                        <span class="badge badge-premium-gold rounded-pill">
                                            <i class="bi bi-patch-check-fill me-1"></i>${order.voucherCode}
                                        </span>
                                        <span class="text-muted">đã giảm <fmt:formatNumber value="${order.discountAmount}" type="currency" currencySymbol="đ" maxFractionDigits="0" /></span>
                                    </div>
                                </c:if>
                                <div class="d-flex align-items-center justify-content-between justify-content-sm-end gap-2">
                                    <span class="text-secondary small">Thành tiền:</span>
                                    <span class="fw-bold fs-4" style="color: var(--gold-600);"><fmt:formatNumber value="${order.totalAmount}" type="currency" currencySymbol="đ" maxFractionDigits="0" /></span>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<script>
    function confirmCancelOrder(event) {
        if (!confirm("Bạn có chắc chắn muốn hủy đơn hàng này không? Hành động này không thể hoàn tác.")) {
            event.preventDefault();
            return false;
        }
        return true;
    }
</script>

<jsp:include page="footer.jsp" />