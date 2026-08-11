<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core" %>
<%@taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<jsp:include page="header.jsp" />

<style>
    /* Làm mượt hành động bung/gập chi tiết đơn hàng */
    .detail-collapse-row {
        background-color: #fdfdfd !important;
        transition: all 0.3s ease;
    }
    .inner-detail-card {
        border-left: 4px solid var(--gold-500, #d4af37) !important;
    }
</style>

<div class="container my-5">
    <div class="admin-page-header">
        <div>
            <h3 class="page-heading-premium"><i class="bi bi-receipt-cutoff"></i>Quản lý đơn hàng</h3>
            <p class="text-muted small mb-0">Theo dõi, kiểm tra chi tiết sản phẩm và cập nhật tiến độ xử lý đơn của khách hàng.</p>
        </div>
    </div>

    <c:if test="${not empty sessionScope.successMessage}">
        <div class="alert alert-success alert-dismissible fade show rounded-3 border-0 shadow-sm p-3 mb-4" role="alert">
            <div class="d-flex align-items-center">
                <i class="bi bi-check-circle-fill me-2 fs-5 text-success"></i>
                <div>${sessionScope.successMessage}</div>
            </div>
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
        <c:remove var="successMessage" scope="session" />
    </c:if>
    <c:if test="${not empty sessionScope.errorMessage}">
        <div class="alert alert-danger alert-dismissible fade show rounded-3 border-0 shadow-sm p-3 mb-4" role="alert">
            <div class="d-flex align-items-center">
                <i class="bi bi-exclamation-triangle-fill me-2 fs-5 text-danger"></i>
                <div>${sessionScope.errorMessage}</div>
            </div>
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
        <c:remove var="errorMessage" scope="session" />
    </c:if>

    <div class="card-premium-surface p-4 table-responsive">
        <table class="table table-admin align-middle mb-0">
            <thead>
                <tr>
                    <th scope="col" class="ps-3" style="width: 110px;">Mã ĐH</th>
                    <th scope="col">Khách hàng</th>
                    <th scope="col">Ngày đặt</th>
                    <th scope="col">Tổng tiền</th>
                    <th scope="col" style="width: 220px;">Trạng thái đơn</th>
                    <th scope="col" class="text-center" style="width: 140px;">Hành động</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="o" items="${orders}">
                    <c:set var="statusClass" value="" />
                    <c:choose>
                        <c:when test="${o.status eq 'Pending'}"><c:set var="statusClass" value="status-pending" /></c:when>
                        <c:when test="${o.status eq 'Confirmed'}"><c:set var="statusClass" value="status-confirmed" /></c:when>
                        <c:when test="${o.status eq 'Shipping'}"><c:set var="statusClass" value="status-shipping" /></c:when>
                        <c:when test="${o.status eq 'Completed'}"><c:set var="statusClass" value="status-completed" /></c:when>
                        <c:when test="${o.status eq 'Cancelled'}"><c:set var="statusClass" value="status-cancelled" /></c:when>
                    </c:choose>

                    <tr>
                        <td class="py-3 ps-3">
                            <span class="badge bg-light text-dark border px-2 py-1.5 fw-semibold font-monospace">#${o.orderId}</span>
                        </td>
                        
                        <td class="py-3">
                            <div class="d-flex flex-column">
                                <span class="fw-bold text-dark fs-6 mb-0">${o.fullName}</span>
                                <span class="text-muted small"><i class="bi bi-telephone me-1"></i>${o.phone}</span>
                            </div>
                        </td>
                        
                        <td class="py-3">
                            <span class="text-secondary small fw-medium">
                                <i class="bi bi-clock me-1"></i><fmt:formatDate value="${o.orderDate}" pattern="dd/MM/yyyy HH:mm"/>
                            </span>
                        </td>
                        
                        <td class="py-3">
                            <span class="fw-bold text-gold-premium fs-6">
                                <fmt:formatNumber value="${o.totalAmount}" type="currency" currencySymbol="đ" maxFractionDigits="0" />
                            </span>
                        </td>
                        
                        <td class="py-3">
                            <form action="admin-order" method="POST" class="mb-0">
                                <input type="hidden" name="orderId" value="${o.orderId}">
                                <select name="status" class="form-select form-select-sm status-select-premium rounded-3 py-1.5 px-3 shadow-sm ${statusClass}" onchange="this.form.submit();">
                                    <option value="Pending" class="status-pending" ${o.status eq 'Pending' ? 'selected' : ''}>⏳ Chờ xử lý (Pending)</option>
                                    <option value="Confirmed" class="status-confirmed" ${o.status eq 'Confirmed' ? 'selected' : ''}>✅ Đã xác nhận (Confirmed)</option>
                                    <option value="Shipping" class="status-shipping" ${o.status eq 'Shipping' ? 'selected' : ''}>🚚 Đang giao (Shipping)</option>
                                    <option value="Completed" class="status-completed" ${o.status eq 'Completed' ? 'selected' : ''}>🎉 Hoàn thành (Completed)</option>
                                    <option value="Cancelled" class="status-cancelled" ${o.status eq 'Cancelled' ? 'selected' : ''}>❌ Đã hủy (Cancelled)</option>
                                </select>
                            </form>
                        </td>
                        
                        <td class="py-3 text-center">
                            <button class="btn btn-sm btn-outline-navy rounded-pill px-3 fw-semibold shadow-sm" type="button"
                                    data-bs-toggle="collapse" data-bs-target="#collapseOrder_${o.orderId}"
                                    aria-expanded="false" aria-controls="collapseOrder_${o.orderId}">
                                Chi tiết <i class="bi bi-chevron-down ms-1 small"></i>
                            </button>
                        </td>
                    </tr>

                    <tr class="collapse detail-collapse-row" id="collapseOrder_${o.orderId}">
                        <td colspan="6" class="p-4 border-0">
                            <div class="card border-0 shadow-sm rounded-4 p-4 bg-white inner-detail-card">
                                <div class="row g-4">

                                    <div class="col-lg-8 border-end-lg">
                                        <h6 class="fw-bold mb-3 text-gold-premium d-flex align-items-center">
                                            <i class="bi bi-basket3-fill me-2"></i>Sản phẩm đã đặt
                                        </h6>
                                        <div class="table-responsive rounded-3 border">
                                            <table class="table align-middle mb-0 small">
                                                <thead class="table-light text-secondary">
                                                    <tr>
                                                        <th scope="col" class="py-2.5 ps-3">Tên mặt hàng</th>
                                                        <th scope="col" class="py-2.5 text-end" style="width: 120px;">Đơn giá</th>
                                                        <th scope="col" class="py-2.5 text-center" style="width: 80px;">SL</th>
                                                        <th scope="col" class="py-2.5 text-end pe-3" style="width: 140px;">Thành tiền</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <c:forEach var="d" items="${o.orderDetails}">
                                                        <tr>
                                                            <td class="py-3 ps-3 fw-medium text-dark">${d.product.productName}</td>
                                                            <td class="py-3 text-end font-monospace"><fmt:formatNumber value="${d.price}" type="currency" currencySymbol="đ" maxFractionDigits="0" /></td>
                                                            <td class="py-3 text-center fw-bold text-secondary">${d.quantity}</td>
                                                            <td class="py-3 text-end font-monospace pe-3 fw-semibold text-dark"><fmt:formatNumber value="${d.price * d.quantity}" type="currency" currencySymbol="đ" maxFractionDigits="0" /></td>
                                                        </tr>
                                                    </c:forEach>
                                                    <c:if test="${not empty o.voucherCode and o.discountAmount > 0}">
                                                        <tr class="text-secondary small">
                                                            <td colspan="3" class="text-end py-2">
                                                                <i class="bi bi-patch-check-fill text-gold-premium me-1"></i>Mã giảm giá "${o.voucherCode}":
                                                            </td>
                                                            <td class="text-end py-2 pe-3 font-monospace">-<fmt:formatNumber value="${o.discountAmount}" type="currency" currencySymbol="đ" maxFractionDigits="0" /></td>
                                                        </tr>
                                                    </c:if>
                                                    <tr class="table-light fw-bold text-dark">
                                                        <td colspan="3" class="text-end py-2.5">Tổng cộng hóa đơn:</td>
                                                        <td class="text-end py-2.5 pe-3 text-gold-premium fs-6 font-monospace"><fmt:formatNumber value="${o.totalAmount}" type="currency" currencySymbol="đ" maxFractionDigits="0" /></td>
                                                    </tr>
                                                </tbody>
                                            </table>
                                        </div>
                                    </div>
                                    
                                    <div class="col-lg-4 ps-lg-4">
                                        <h6 class="fw-bold mb-3 text-gold-premium d-flex align-items-center">
                                            <i class="bi bi-truck me-2"></i>Thông tin vận chuyển
                                        </h6>
                                        <div class="bg-light p-3 rounded-4 border border-light">
                                            <div class="mb-2">
                                                <small class="text-muted d-block uppercase fw-bold font-monospace" style="font-size:0.7rem;">Người nhận</small>
                                                <span class="text-dark fw-bold">${o.fullName}</span>
                                            </div>
                                            <div class="mb-2">
                                                <small class="text-muted d-block uppercase fw-bold font-monospace" style="font-size:0.7rem;">Số điện thoại</small>
                                                <span class="text-dark fw-semibold">${o.phone}</span>
                                            </div>
                                            <div>
                                                <small class="text-muted d-block uppercase fw-bold font-monospace" style="font-size:0.7rem;">Địa chỉ giao hàng</small>
                                                <span class="text-dark small lh-sm d-block">${o.address}</span>
                                            </div>
                                        </div>
                                    </div>
                                    
                                </div>
                            </div>
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${empty orders}">
                    <tr>
                        <td colspan="6" class="text-center py-5 text-muted">
                            <i class="bi bi-inbox fs-1 d-block mb-2 text-black-50"></i>
                            Hiện tại hệ thống chưa ghi nhận đơn hàng nào.
                        </td>
                    </tr>
                </c:if>
            </tbody>
        </table>
    </div>
</div>

<jsp:include page="footer.jsp" />