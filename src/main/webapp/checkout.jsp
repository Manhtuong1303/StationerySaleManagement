<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core" %>
<%@taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<jsp:include page="header.jsp" />

<c:if test="${empty cart or empty cart.items}">
    <div class="container my-5">
        <div class="alert alert-warning alert-dismissible fade show" role="alert">
            <i class="bi bi-exclamation-triangle-fill me-2"></i>
            <strong>Giỏ hàng trống!</strong> Vui lòng thêm sản phẩm trước khi thanh toán.
            <a href="products" class="btn btn-primary btn-sm ms-3">Quay lại mua sắm</a>
        </div>
    </div>
    <jsp:include page="footer.jsp" />
    <%@ page import="jakarta.servlet.http.HttpServletResponse" %>
    <% response.sendRedirect("cart"); %>
</c:if>

<style>
    .checkout-container {
        background: linear-gradient(135deg, #faf9f5 0%, #ffffff 100%);
        min-height: 100vh;
        padding-top: 2rem;
        padding-bottom: 2rem;
    }

    .checkout-header {
        text-align: center;
        margin-bottom: 3rem;
    }

    .checkout-header h1 {
        font-size: 2.5rem;
        font-weight: 800;
        color: var(--navy-900);
        margin-bottom: 0.5rem;
    }

    .checkout-header h1 i {
        color: var(--gold-500);
    }

    .checkout-header .breadcrumb {
        justify-content: center;
        background: transparent;
        padding: 0;
    }

    .checkout-header .breadcrumb-item a {
        color: var(--gold-600);
    }

    /* Shipping Section */
    .shipping-section {
        background: white;
        border-radius: 16px;
        padding: 2rem;
        box-shadow: 0 4px 16px rgba(0, 0, 0, 0.04);
        margin-bottom: 2rem;
    }

    .form-control, .form-select {
        border: 2px solid #e9ecef;
        border-radius: 10px;
        padding: 0.75rem 1rem;
        transition: all 0.3s ease;
    }

    .form-control:focus, .form-select:focus {
        border-color: var(--gold-500);
        box-shadow: 0 0 0 0.2rem rgba(212, 175, 55, 0.15);
    }

    .form-label {
        font-weight: 700;
        color: var(--navy-900);
        margin-bottom: 0.5rem;
    }
    
    /* Payment Methods */
    .payment-methods {
        display: grid;
        gap: 1.5rem;
    }
    
    .payment-method {
        position: relative;
        cursor: pointer;
    }
    
    .payment-method input[type="radio"] {
        position: absolute;
        opacity: 0;
        cursor: pointer;
    }
    
    .payment-card {
        border: 2px solid #e9ecef;
        border-radius: 12px;
        padding: 1.5rem;
        background: white;
        transition: all 0.3s ease;
        cursor: pointer;
        display: flex;
        align-items: center;
        gap: 1rem;
    }
    
    .payment-method input[type="radio"]:checked + .payment-card {
        border-color: var(--gold-500);
        background: linear-gradient(135deg, rgba(212, 175, 55, 0.07), rgba(212, 175, 55, 0.02));
        box-shadow: 0 8px 20px rgba(212, 175, 55, 0.15);
    }

    .payment-icon {
        font-size: 2rem;
        min-width: 50px;
        text-align: center;
        color: var(--navy-800);
    }

    .payment-details {
        flex: 1;
    }

    .payment-details h6 {
        font-weight: 700;
        margin-bottom: 0.25rem;
        color: #1a1a1a;
    }

    .payment-details p {
        font-size: 0.875rem;
        color: #6c757d;
        margin: 0;
    }

    .payment-method input[type="radio"]:checked + .payment-card .payment-icon,
    .payment-method input[type="radio"]:checked + .payment-card .payment-details h6 {
        color: var(--gold-600);
    }

    .payment-checkbox {
        width: 20px;
        height: 20px;
        border-radius: 50%;
        border: 2px solid #e9ecef;
        display: flex;
        align-items: center;
        justify-content: center;
        transition: all 0.3s ease;
    }

    .payment-method input[type="radio"]:checked ~ .payment-checkbox {
        background: var(--gold-500);
        border-color: var(--gold-500);
        color: white;
    }

    /* Payment method detail panels (QR / bank info / card form) */
    .payment-detail {
        display: none;
        margin-top: -1px;
        padding: 1.25rem 1.5rem;
        border: 2px dashed #f0ead9;
        border-top: none;
        border-radius: 0 0 12px 12px;
        background: #fbfaf4;
    }

    .payment-method input[type="radio"]:checked ~ .payment-detail {
        display: block;
        animation: detailFadeIn 0.25s ease;
    }

    @keyframes detailFadeIn {
        from { opacity: 0; transform: translateY(-6px); }
        to { opacity: 1; transform: translateY(0); }
    }

    .payment-detail .detail-label {
        font-size: 0.8rem;
        font-weight: 700;
        color: #495057;
        margin-bottom: 0.4rem;
    }

    .qr-code-box {
        display: inline-block;
        padding: 0.75rem;
        background: white;
        border: 1px solid #e9ecef;
        border-radius: 12px;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.04);
    }

    .qr-code-box img {
        width: 170px;
        height: 170px;
        display: block;
    }

    .bank-info-row {
        display: flex;
        justify-content: space-between;
        align-items: center;
        gap: 1rem;
        padding: 0.6rem 0;
        border-bottom: 1px dashed #e9ecef;
        font-size: 0.9rem;
    }

    .bank-info-row:last-of-type {
        border-bottom: none;
    }

    .bank-info-row span {
        color: #6c757d;
    }

    .bank-info-row strong {
        color: #1a1a1a;
        text-align: right;
    }

    .copy-btn {
        border: 1px solid #dee2e6;
        background: white;
        border-radius: 6px;
        width: 28px;
        height: 28px;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        cursor: pointer;
        color: #6c757d;
        transition: all 0.2s ease;
        font-size: 0.8rem;
    }

    .copy-btn:hover {
        background: var(--gold-500);
        border-color: var(--gold-500);
        color: white;
    }

    .copy-btn.copied {
        background: #198754;
        border-color: #198754;
        color: white;
    }

    .bank-chip {
        font-weight: 600;
        color: #495057;
        border-color: #dee2e6;
    }

    .bank-chip.active {
        background: var(--gold-500);
        border-color: var(--gold-500);
        color: white;
    }

    .card-form-mini .form-control {
        padding: 0.6rem 0.85rem;
        border-radius: 8px;
        font-size: 0.9rem;
    }

    /* Order Review */
    .order-review {
        background: white;
        border-radius: 16px;
        padding: 2rem;
        box-shadow: 0 4px 16px rgba(0, 0, 0, 0.04);
        position: sticky;
        top: 100px;
    }
    
    .order-item {
        display: flex;
        gap: 1rem;
        padding: 1rem 0;
        border-bottom: 1px solid #e9ecef;
    }
    
    .order-item:last-child {
        border-bottom: none;
    }
    
    .order-item img {
        width: 60px;
        height: 60px;
        object-fit: cover;
        border-radius: 8px;
        background: #f8f9fa;
    }
    
    .order-item-info {
        flex: 1;
    }
    
    .order-item-name {
        font-weight: 700;
        color: #1a1a1a;
        margin-bottom: 0.25rem;
        font-size: 0.9rem;
    }
    
    .order-item-qty {
        font-size: 0.8rem;
        color: #6c757d;
    }
    
    .order-item-price {
        font-weight: 700;
        color: var(--gold-600);
        text-align: right;
    }
    
    .price-breakdown {
        margin-top: 1.5rem;
        padding-top: 1.5rem;
        border-top: 2px solid #e9ecef;
    }
    
    .price-row {
        display: flex;
        justify-content: space-between;
        margin-bottom: 0.75rem;
        font-size: 0.9rem;
    }
    
    .price-row.total {
        font-size: 1.25rem;
        font-weight: 800;
        color: #1a1a1a;
        padding-top: 1rem;
        border-top: 2px solid #e9ecef;
        margin-bottom: 0;
    }
    
    .total-amount {
        background: linear-gradient(135deg, var(--gold-300), var(--gold-600));
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        background-clip: text;
    }

    .btn-place-order {
        width: 100%;
        padding: 1rem;
        background: linear-gradient(135deg, var(--gold-300), var(--gold-600));
        color: var(--navy-950);
        border: none;
        border-radius: 50px;
        font-weight: 800;
        font-size: 1rem;
        cursor: pointer;
        transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        margin-top: 1.5rem;
        box-shadow: 0 10px 26px rgba(212, 175, 55, 0.28);
    }

    .btn-place-order:hover {
        transform: translateY(-3px);
        box-shadow: 0 16px 34px rgba(212, 175, 55, 0.4);
    }
    
    @media (max-width: 768px) {
        .order-review {
            position: static;
        }
    }

    /* Voucher / discount code */
    .voucher-box {
        margin-bottom: 1.5rem;
    }

    .voucher-form {
        display: flex;
        gap: 0.5rem;
    }

    .voucher-input {
        flex: 1;
        min-width: 0;
        border: 2px solid #e9ecef;
        border-radius: 10px;
        padding: 0.55rem 0.85rem;
        font-size: 0.9rem;
        text-transform: uppercase;
        transition: all 0.25s ease;
    }

    .voucher-input:focus {
        outline: none;
        border-color: var(--gold-500);
        box-shadow: 0 0 0 0.2rem rgba(212, 175, 55, 0.15);
    }

    .voucher-applied-chip {
        display: flex;
        align-items: center;
        gap: 0.5rem;
        background: rgba(212, 175, 55, 0.1);
        border: 1px solid rgba(212, 175, 55, 0.35);
        border-radius: 12px;
        padding: 0.65rem 1rem;
        color: var(--navy-900);
    }

    .voucher-applied-chip i.bi-patch-check-fill {
        color: var(--gold-600);
    }

    .voucher-code {
        font-weight: 800;
        letter-spacing: 0.4px;
    }

    .voucher-savings {
        margin-left: auto;
        font-weight: 700;
        color: var(--gold-600);
    }

    .voucher-remove-btn {
        border: none;
        background: transparent;
        color: #9a8f73;
        width: 24px;
        height: 24px;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        border-radius: 50%;
        transition: all 0.2s ease;
        cursor: pointer;
    }

    .voucher-remove-btn:hover {
        background: rgba(190, 46, 61, 0.12);
        color: #be2e3d;
    }

    .voucher-msg {
        margin-top: 0.6rem;
        font-size: 0.82rem;
        font-weight: 600;
    }

    .voucher-msg-success {
        color: #0f7a57;
    }

    .voucher-msg-error {
        color: #be2e3d;
    }
</style>

<div class="checkout-container">
    <div class="container">
        <!-- Header -->
        <div class="checkout-header">
            <h1><i class="bi bi-bag-check-fill"></i> Hoàn tất đơn hàng</h1>
            <nav aria-label="breadcrumb" class="mt-3">
                <ol class="breadcrumb">
                    <li class="breadcrumb-item"><a href="products" class="text-decoration-none">Sản phẩm</a></li>
                    <li class="breadcrumb-item"><a href="cart" class="text-decoration-none">Giỏ hàng</a></li>
                    <li class="breadcrumb-item active">Thanh toán</li>
                </ol>
            </nav>
        </div>

        <c:if test="${not empty error}">
            <div class="alert alert-danger alert-dismissible fade show rounded-3" role="alert">
                <i class="bi bi-exclamation-triangle-fill me-2"></i>${error}
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        </c:if>

        <!-- Standalone voucher forms — kept outside #checkoutForm since HTML does not
             allow nested <form> elements. Their controls live inside the order-review
             card below and target these via the form="..." attribute. -->
        <form id="applyVoucherForm" action="apply-voucher" method="POST"></form>
        <form id="removeVoucherForm" action="apply-voucher" method="POST">
            <input type="hidden" name="action" value="remove">
        </form>

        <form action="checkout" method="POST" id="checkoutForm">
            <input type="hidden" name="paymentMethod" id="paymentMethod" value="cod">
            
            <div class="row g-4">
                <!-- Left Column - Shipping & Payment -->
                <div class="col-lg-7">
                    <!-- Shipping Information -->
                    <div class="shipping-section">
                        <h5 class="section-title-premium">
                            <i class="bi bi-geo-alt"></i> Thông tin giao hàng
                        </h5>
                        
                        <div class="row g-3">
                            <div class="col-md-6">
                                <label for="fullName" class="form-label">Họ và tên nhận hàng *</label>
                                <input type="text" class="form-control" id="fullName" name="fullName" required 
                                       value="${not empty fullName ? fullName : sessionScope.user.fullName}" placeholder="Nhập họ tên">
                            </div>
                            <div class="col-md-6">
                                <label for="phone" class="form-label">Số điện thoại *</label>
                                <input type="tel" class="form-control" id="phone" name="phone" required 
                                       value="${not empty phone ? phone : sessionScope.user.phone}" placeholder="Nhập số điện thoại">
                            </div>
                            <div class="col-12">
                                <label for="address" class="form-label">Địa chỉ giao hàng chi tiết *</label>
                                <textarea class="form-control" id="address" name="address" rows="3" required placeholder="Nhập địa chỉ đầy đủ (số nhà, đường phố, quận, tỉnh)">${not empty address ? address : sessionScope.user.address}</textarea>
                            </div>
                            <div class="col-12">
                                <label for="notes" class="form-label">Ghi chú thêm (tùy chọn)</label>
                                <textarea class="form-control" id="notes" name="notes" rows="2" placeholder="VD: Giao đến cửa hàng, để tại bảo vệ..."></textarea>
                            </div>
                        </div>
                    </div>

                    <!-- Payment Methods -->
                    <div class="shipping-section">
                        <h5 class="section-title-premium">
                            <i class="bi bi-credit-card"></i> Phương thức thanh toán
                        </h5>
                        
                        <div class="payment-methods">
                            <!-- COD -->
                            <label class="payment-method">
                                <input type="radio" name="paymentMethod" value="cod" checked onchange="updatePaymentMethod('cod')">
                                <div class="payment-card">
                                    <div class="payment-icon">
                                        <i class="bi bi-cash-coin"></i>
                                    </div>
                                    <div class="payment-details">
                                        <h6>Thanh toán khi nhận hàng (COD)</h6>
                                        <p>Thanh toán tiền mặt khi nhân viên giao hàng đến</p>
                                    </div>
                                    <div class="payment-checkbox ms-auto">
                                        <i class="bi bi-check"></i>
                                    </div>
                                </div>
                                <div class="payment-detail">
                                    <div class="d-flex align-items-center gap-2 text-success small fw-semibold">
                                        <i class="bi bi-check-circle-fill"></i>
                                        Bạn sẽ thanh toán tiền mặt trực tiếp cho nhân viên giao hàng khi nhận được sản phẩm. Không cần chuẩn bị gì trước.
                                    </div>
                                </div>
                            </label>

                            <!-- Credit Card -->
                            <label class="payment-method">
                                <input type="radio" name="paymentMethod" value="credit_card" onchange="updatePaymentMethod('credit_card')">
                                <div class="payment-card">
                                    <div class="payment-icon">
                                        <i class="bi bi-credit-card-2-front"></i>
                                    </div>
                                    <div class="payment-details">
                                        <h6>Thẻ tín dụng (Visa, Mastercard)</h6>
                                        <p>Thanh toán an toàn với thẻ tín dụng quốc tế</p>
                                    </div>
                                    <div class="payment-checkbox ms-auto">
                                        <i class="bi bi-check"></i>
                                    </div>
                                </div>
                                <div class="payment-detail card-form-mini">
                                    <div class="row g-3">
                                        <div class="col-12">
                                            <label class="form-label small mb-1">Số thẻ</label>
                                            <input type="text" class="form-control card-number-field" placeholder="1234 5678 9012 3456" maxlength="19" inputmode="numeric" autocomplete="off">
                                        </div>
                                        <div class="col-12">
                                            <label class="form-label small mb-1">Tên chủ thẻ</label>
                                            <input type="text" class="form-control text-uppercase" placeholder="NGUYEN VAN A" autocomplete="off">
                                        </div>
                                        <div class="col-6">
                                            <label class="form-label small mb-1">Ngày hết hạn</label>
                                            <input type="text" class="form-control card-expiry-field" placeholder="MM/YY" maxlength="5" autocomplete="off">
                                        </div>
                                        <div class="col-6">
                                            <label class="form-label small mb-1">CVV</label>
                                            <input type="password" class="form-control" placeholder="•••" maxlength="4" inputmode="numeric" autocomplete="off">
                                        </div>
                                    </div>
                                    <div class="small text-muted mt-3">
                                        <i class="bi bi-lock-fill me-1"></i>Thông tin thẻ được mã hóa SSL và không lưu trữ trên hệ thống của chúng tôi.
                                    </div>
                                </div>
                            </label>

                            <!-- Debit Card -->
                            <label class="payment-method">
                                <input type="radio" name="paymentMethod" value="debit_card" onchange="updatePaymentMethod('debit_card')">
                                <div class="payment-card">
                                    <div class="payment-icon">
                                        <i class="bi bi-bank"></i>
                                    </div>
                                    <div class="payment-details">
                                        <h6>Thẻ ghi nợ ngân hàng</h6>
                                        <p>Thanh toán trực tiếp từ tài khoản ngân hàng</p>
                                    </div>
                                    <div class="payment-checkbox ms-auto">
                                        <i class="bi bi-check"></i>
                                    </div>
                                </div>
                                <div class="payment-detail">
                                    <div class="detail-label">Chọn ngân hàng của bạn</div>
                                    <div class="d-flex flex-wrap gap-2 mb-3">
                                        <button type="button" class="btn btn-outline-secondary btn-sm rounded-pill bank-chip">Vietcombank</button>
                                        <button type="button" class="btn btn-outline-secondary btn-sm rounded-pill bank-chip">Techcombank</button>
                                        <button type="button" class="btn btn-outline-secondary btn-sm rounded-pill bank-chip">BIDV</button>
                                        <button type="button" class="btn btn-outline-secondary btn-sm rounded-pill bank-chip">Agribank</button>
                                        <button type="button" class="btn btn-outline-secondary btn-sm rounded-pill bank-chip">MB Bank</button>
                                        <button type="button" class="btn btn-outline-secondary btn-sm rounded-pill bank-chip">ACB</button>
                                    </div>
                                    <div class="small text-muted">
                                        <i class="bi bi-info-circle me-1"></i>Sau khi đặt hàng, bạn sẽ được chuyển đến cổng thanh toán của ngân hàng để nhập thông tin thẻ và mã OTP xác thực.
                                    </div>
                                    <input type="hidden" name="bankCode" id="bankCode" value="">
                                </div>
                            </label>

                            <!-- E-wallet Momo -->
                            <label class="payment-method">
                                <input type="radio" name="paymentMethod" value="momo" onchange="updatePaymentMethod('momo')">
                                <div class="payment-card">
                                    <div class="payment-icon" style="color: #c41e3a;">
                                        <i class="bi bi-wallet2"></i>
                                    </div>
                                    <div class="payment-details">
                                        <h6>Ví Momo</h6>
                                        <p>Thanh toán nhanh qua ứng dụng Momo</p>
                                    </div>
                                    <div class="payment-checkbox ms-auto">
                                        <i class="bi bi-check"></i>
                                    </div>
                                </div>
                                <div class="payment-detail text-center">
                                    <div class="qr-code-box mb-2">
                                        <img src="https://api.qrserver.com/v1/create-qr-code/?size=170x170&data=MoMo%3A%200987654321%20-%20StationerySale" alt="Momo QR">
                                    </div>
                                    <div class="fw-bold" style="color:#c41e3a;">0987 654 321</div>
                                    <div class="small text-muted mb-2">Chủ ví: CUA HANG STATIONERYSALE</div>
                                    <div class="small text-muted text-start mx-auto" style="max-width: 360px;">
                                        <i class="bi bi-phone me-1"></i>Mở app Momo → Quét mã QR hoặc chuyển đến số điện thoại trên → Nội dung: mã đơn hàng của bạn.
                                    </div>
                                </div>
                            </label>

                            <!-- E-wallet ZaloPay -->
                            <label class="payment-method">
                                <input type="radio" name="paymentMethod" value="zalopay" onchange="updatePaymentMethod('zalopay')">
                                <div class="payment-card">
                                    <div class="payment-icon" style="color: #0084ff;">
                                        <i class="bi bi-wallet2"></i>
                                    </div>
                                    <div class="payment-details">
                                        <h6>ZaloPay</h6>
                                        <p>Thanh toán qua ứng dụng ZaloPay</p>
                                    </div>
                                    <div class="payment-checkbox ms-auto">
                                        <i class="bi bi-check"></i>
                                    </div>
                                </div>
                                <div class="payment-detail text-center">
                                    <div class="qr-code-box mb-2">
                                        <img src="https://api.qrserver.com/v1/create-qr-code/?size=170x170&data=ZaloPay%3A%200987654321%20-%20StationerySale" alt="ZaloPay QR">
                                    </div>
                                    <div class="fw-bold" style="color:#0084ff;">0987 654 321</div>
                                    <div class="small text-muted mb-2">Chủ ví: CUA HANG STATIONERYSALE</div>
                                    <div class="small text-muted text-start mx-auto" style="max-width: 360px;">
                                        <i class="bi bi-phone me-1"></i>Mở app Zalo → Ví ZaloPay → Quét mã QR hoặc chuyển đến số điện thoại trên → Nội dung: mã đơn hàng của bạn.
                                    </div>
                                </div>
                            </label>

                            <!-- Bank Transfer -->
                            <label class="payment-method">
                                <input type="radio" name="paymentMethod" value="bank_transfer" onchange="updatePaymentMethod('bank_transfer')">
                                <div class="payment-card">
                                    <div class="payment-icon" style="color: #005eb8;">
                                        <i class="bi bi-arrow-left-right"></i>
                                    </div>
                                    <div class="payment-details">
                                        <h6>Chuyển khoản ngân hàng</h6>
                                        <p>Chuyển khoản trước khi giao hàng</p>
                                    </div>
                                    <div class="payment-checkbox ms-auto">
                                        <i class="bi bi-check"></i>
                                    </div>
                                </div>
                                <div class="payment-detail">
                                    <div class="row g-4 align-items-center">
                                        <div class="col-md-4 text-center">
                                            <div class="qr-code-box">
                                                <img src="https://img.vietqr.io/image/970436-0123456789-compact2.png?accountName=CUA%20HANG%20STATIONERYSALE" alt="VietQR chuyển khoản">
                                            </div>
                                            <div class="small text-muted mt-2">Quét mã bằng app ngân hàng bất kỳ (VietQR)</div>
                                        </div>
                                        <div class="col-md-8">
                                            <div class="bank-info-row">
                                                <span>Ngân hàng</span>
                                                <strong>Vietcombank</strong>
                                            </div>
                                            <div class="bank-info-row">
                                                <span>Chủ tài khoản</span>
                                                <strong>CUA HANG STATIONERYSALE</strong>
                                            </div>
                                            <div class="bank-info-row">
                                                <span>Số tài khoản</span>
                                                <strong class="d-flex align-items-center gap-2">
                                                    0123456789
                                                    <button type="button" class="copy-btn" data-copy="0123456789" title="Sao chép số tài khoản">
                                                        <i class="bi bi-clipboard"></i>
                                                    </button>
                                                </strong>
                                            </div>
                                            <div class="bank-info-row">
                                                <span>Nội dung CK</span>
                                                <strong>Thanh toan don hang [Ma DH]</strong>
                                            </div>
                                            <div class="small text-muted mt-2">
                                                <i class="bi bi-info-circle me-1"></i>Mã đơn hàng dùng làm nội dung chuyển khoản sẽ được cung cấp ngay sau khi bạn đặt hàng thành công. Đơn hàng được xử lý sau khi chúng tôi xác nhận đã nhận thanh toán.
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </label>
                        </div>

                        <div class="alert alert-premium-light small mb-0">
                            <i class="bi bi-shield-check me-1"></i> <strong>Thanh toán an toàn:</strong> Tất cả giao dịch được mã hóa SSL 256-bit và bảo vệ bởi các quy trình bảo mật hàng đầu.
                        </div>
                    </div>
                </div>

                <!-- Right Column - Order Review -->
                <div class="col-lg-5">
                    <div class="order-review">
                        <h5 class="section-title-premium">
                            <i class="bi bi-bag"></i> Kiểm tra đơn hàng
                        </h5>
                        
                        <div class="order-items">
                            <c:forEach var="item" items="${cart.items}">
                                <div class="order-item">
                                    <img src="${pageContext.request.contextPath}/${item.product.imageUrl}" alt="${item.product.productName}" onerror="this.src='https://placehold.co/60x60?text=SP'">
                                    <div class="order-item-info">
                                        <div class="order-item-name">${item.product.productName}</div>
                                        <div class="order-item-qty">Số lượng: ${item.quantity}</div>
                                    </div>
                                    <div class="order-item-price">
                                        <fmt:formatNumber value="${item.product.price * item.quantity}" type="currency" currencySymbol="đ" maxFractionDigits="0" />
                                    </div>
                                </div>
                            </c:forEach>
                        </div>

                        <!-- Voucher / discount code -->
                        <div class="voucher-box">
                            <c:choose>
                                <c:when test="${not empty sessionScope.appliedVoucher}">
                                    <div class="voucher-applied-chip">
                                        <i class="bi bi-patch-check-fill"></i>
                                        <span class="voucher-code">${sessionScope.appliedVoucher.code}</span>
                                        <span class="voucher-savings">-<fmt:formatNumber value="${sessionScope.voucherDiscount}" type="currency" currencySymbol="đ" maxFractionDigits="0" /></span>
                                        <button type="submit" form="removeVoucherForm" class="voucher-remove-btn" title="Bỏ mã giảm giá">
                                            <i class="bi bi-x-lg"></i>
                                        </button>
                                    </div>
                                </c:when>
                                <c:otherwise>
                                    <div class="voucher-form">
                                        <input type="text" name="voucherCode" form="applyVoucherForm" class="voucher-input" placeholder="Nhập mã giảm giá" autocomplete="off">
                                        <button type="submit" form="applyVoucherForm" class="btn btn-outline-premium-gold btn-sm">Áp dụng</button>
                                    </div>
                                </c:otherwise>
                            </c:choose>
                            <c:if test="${not empty sessionScope.voucherMessage}">
                                <div class="voucher-msg ${sessionScope.voucherError ? 'voucher-msg-error' : 'voucher-msg-success'}">
                                    ${sessionScope.voucherMessage}
                                </div>
                                <c:remove var="voucherMessage" scope="session" />
                                <c:remove var="voucherError" scope="session" />
                            </c:if>
                        </div>

                        <c:set var="voucherDiscountVal" value="${not empty sessionScope.voucherDiscount ? sessionScope.voucherDiscount : 0}" />
                        <c:set var="finalTotal" value="${cart.totalAmount - voucherDiscountVal}" />
                        <c:if test="${finalTotal < 0}"><c:set var="finalTotal" value="0" /></c:if>

                        <div class="price-breakdown">
                            <div class="price-row">
                                <span class="text-muted">Tạm tính:</span>
                                <span class="fw-semibold"><fmt:formatNumber value="${cart.totalAmount}" type="currency" currencySymbol="đ" maxFractionDigits="0" /></span>
                            </div>
                            <div class="price-row">
                                <span class="text-muted">Giảm giá:</span>
                                <span class="text-success fw-semibold">
                                    <c:choose>
                                        <c:when test="${voucherDiscountVal > 0}">-<fmt:formatNumber value="${voucherDiscountVal}" type="currency" currencySymbol="đ" maxFractionDigits="0" /></c:when>
                                        <c:otherwise>0 đ</c:otherwise>
                                    </c:choose>
                                </span>
                            </div>
                            <div class="price-row">
                                <span class="text-muted">Phí vận chuyển:</span>
                                <span class="text-success fw-semibold">Miễn phí</span>
                            </div>
                            <div class="price-row total">
                                <span>Tổng cộng:</span>
                                <span class="total-amount"><fmt:formatNumber value="${finalTotal}" type="currency" currencySymbol="đ" maxFractionDigits="0" /></span>
                            </div>
                        </div>

                        <button type="submit" class="btn-place-order">
                            <i class="bi bi-check-circle me-2"></i> Xác nhận đặt hàng
                        </button>
                    </div>
                </div>
            </div>
        </form>
    </div>
</div>

<script>
    function updatePaymentMethod(method) {
        document.getElementById('paymentMethod').value = method;
    }

    // Copy bank account number to clipboard
    document.querySelectorAll('.copy-btn').forEach(function (btn) {
        btn.addEventListener('click', function () {
            var text = this.getAttribute('data-copy');
            var icon = this.querySelector('i');
            navigator.clipboard.writeText(text).then(function () {
                icon.className = 'bi bi-check-lg';
                btn.classList.add('copied');
                setTimeout(function () {
                    icon.className = 'bi bi-clipboard';
                    btn.classList.remove('copied');
                }, 1500);
            });
        });
    });

    // Bank chip selection for debit card
    document.querySelectorAll('.bank-chip').forEach(function (chip) {
        chip.addEventListener('click', function () {
            document.querySelectorAll('.bank-chip').forEach(function (c) { c.classList.remove('active'); });
            this.classList.add('active');
            document.getElementById('bankCode').value = this.textContent.trim();
        });
    });

    // Auto-format credit card number and expiry fields
    var cardNumberField = document.querySelector('.card-number-field');
    if (cardNumberField) {
        cardNumberField.addEventListener('input', function () {
            var digits = this.value.replace(/\D/g, '').slice(0, 16);
            this.value = digits.replace(/(.{4})/g, '$1 ').trim();
        });
    }
    var cardExpiryField = document.querySelector('.card-expiry-field');
    if (cardExpiryField) {
        cardExpiryField.addEventListener('input', function () {
            var digits = this.value.replace(/\D/g, '').slice(0, 4);
            this.value = digits.length > 2 ? digits.slice(0, 2) + '/' + digits.slice(2) : digits;
        });
    }
</script>

<jsp:include page="footer.jsp" />

