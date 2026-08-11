<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core" %>
<%@taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<jsp:include page="header.jsp" />

<style>
    /* Target card improvements */
    .target-card {
        border: none;
        border-radius: 16px;
        background: #ffffff;
        transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        padding: 2rem 1rem;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.04);
    }
    .target-card:hover {
        transform: translateY(-8px);
        box-shadow: 0 16px 32px rgba(0, 0, 0, 0.1);
        background: linear-gradient(135deg, #f8f9ff 0%, #ffffff 100%);
    }
    .target-icon-wrapper {
        width: 80px;
        height: 80px;
        display: flex;
        align-items: center;
        justify-content: center;
        margin: 0 auto 1rem;
        border-radius: 50%;
        background: linear-gradient(135deg, #142c46 0%, #0d1b2a 100%);
        color: #e8c565;
        transition: all 0.3s ease;
        font-size: 2.5rem;
        box-shadow: 0 8px 20px rgba(13, 27, 42, 0.3);
    }
    .target-card:hover .target-icon-wrapper {
        transform: scale(1.1) rotateY(10deg);
        box-shadow: 0 12px 28px rgba(212, 175, 55, 0.35);
    }

    /* Product card enhancements */
    .ui-product-card {
        border: none;
        border-radius: 16px;
        overflow: hidden;
        background: #ffffff;
        box-shadow: 0 4px 16px rgba(0, 0, 0, 0.02);
        transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        position: relative;
    }
    .ui-product-card:hover {
        transform: translateY(-8px);
        box-shadow: 0 16px 32px rgba(0, 0, 0, 0.08);
    }
    .ui-product-card::before {
        content: '';
        position: absolute;
        top: 0;
        left: 0;
        right: 0;
        height: 4px;
        background: linear-gradient(90deg, #e8c565, #b8952e);
        transform: scaleX(0);
        transform-origin: left;
        transition: transform 0.3s ease;
        z-index: 1;
    }
    .ui-product-card:hover::before {
        transform: scaleX(1);
    }
    .img-container {
        position: relative;
        overflow: hidden;
        aspect-ratio: 4 / 3;
        background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
    }
    .img-container img {
        width: 100%;
        height: 100%;
        object-fit: cover;
        transition: transform 0.5s ease;
    }
    .ui-product-card:hover .img-container img {
        transform: scale(1.1);
    }
    .ui-product-title {
        font-size: 0.95rem;
        font-weight: 600;
        line-height: 1.4;
        height: 2.8rem;
        display: -webkit-box;
        -webkit-line-clamp: 2;
        -webkit-box-orient: vertical;
        overflow: hidden;
        color: #1a1a1a;
    }
    .ui-product-price {
        font-size: 1.2rem;
        font-weight: 800;
        background: linear-gradient(135deg, #e8c565, #b8952e);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        background-clip: text;
    }

    /* Benefits section */
    .benefit-item {
        text-align: center;
        padding: 2rem;
    }
    .benefit-icon {
        width: 70px;
        height: 70px;
        margin: 0 auto 1.5rem;
        background: linear-gradient(135deg, #142c46 0%, #0d1b2a 100%);
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        color: #e8c565;
        font-size: 2rem;
        box-shadow: 0 8px 20px rgba(13, 27, 42, 0.25);
    }

    /* Section header */
    .section-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 2rem;
        padding-bottom: 1rem;
        border-bottom: 2px solid #e9ecef;
    }
    .section-title {
        font-size: 1.8rem;
        font-weight: 800;
        color: #1a1a1a;
        display: flex;
        align-items: center;
        gap: 0.5rem;
    }
</style>

<div class="container-fluid hero-banner-premium mb-5 py-5">
    <div class="container">
        <div class="row align-items-center g-5 py-lg-5">
            <div class="col-lg-6 hero-content-premium">
                <span class="hero-badge-premium"><i class="bi bi-stars"></i>Khuyến mãi tựu trường đặc biệt</span>
                <h1 class="hero-title-premium">
                    <span class="title-serif">Tri Thức Lớn,</span>
                    <span class="title-sans">Tiện Ích Nhiều</span>
                </h1>
                <p class="hero-subtitle-premium">Cung cấp trọn bộ dụng cụ học tập, văn phòng phẩm cao cấp cùng các tựa sách chuyên ngành chính hãng để hỗ trợ tối đa cho hành trình học tập của bạn.</p>
                <div class="hero-cta-premium">
                    <a href="products" class="btn btn-premium-gold btn-lg">
                        <i class="bi bi-bag-fill me-2"></i>Mua ngay bây giờ
                    </a>
                    <a href="products" class="btn btn-premium-glass btn-lg">
                        <i class="bi bi-eye me-2"></i>Xem chi tiết
                    </a>
                </div>
            </div>
            <div class="col-lg-6 d-none d-lg-flex justify-content-center align-items-center hero-visual-premium" style="height: 300px;">
                <div class="hero-visual-glow" style="top: -20px; right: 60px;"></div>
                <i class="bi bi-backpack-fill" style="font-size: 15rem; opacity: 0.9; position: relative;"></i>
                <i class="bi bi-pencil-fill" style="font-size: 8rem; color: rgba(212, 175, 55, 0.65); position: absolute; top: 30px; right: 40px;"></i>
            </div>
        </div>
    </div>
</div>

<div class="container mb-5">
    <div class="row g-4 text-center">
        <div class="col-6 col-md-3">
            <div class="card target-card shadow-sm">
                <div class="target-icon-wrapper">
                    <i class="bi bi-backpack-fill"></i>
                </div>
                <h6 class="fw-bold text-dark mb-1">Học sinh</h6>
                <p class="text-muted small mb-0">Dụng cụ vẽ, tập vở, bút chì</p>
            </div>
        </div>
        <div class="col-6 col-md-3">
            <div class="card target-card shadow-sm">
                <div class="target-icon-wrapper">
                    <i class="bi bi-mortarboard-fill"></i>
                </div>
                <h6 class="fw-bold text-dark mb-1">Sinh viên</h6>
                <p class="text-muted small mb-0">Giáo trình, bút dạ, sổ tay</p>
            </div>
        </div>
        <div class="col-6 col-md-3">
            <div class="card target-card shadow-sm">
                <div class="target-icon-wrapper">
                    <i class="bi bi-journal-bookmark-fill"></i>
                </div>
                <h6 class="fw-bold text-dark mb-1">Giáo viên</h6>
                <p class="text-muted small mb-0">Phấn, bảng, công cụ giảng dạy</p>
            </div>
        </div>
        <div class="col-6 col-md-3">
            <div class="card target-card shadow-sm">
                <div class="target-icon-wrapper">
                    <i class="bi bi-briefcase-fill"></i>
                </div>
                <h6 class="fw-bold text-dark mb-1">Văn phòng</h6>
                <p class="text-muted small mb-0">Dán dấu, kẹp giấy, lá thơm</p>
            </div>
        </div>
    </div>
</div>


<div class="container-fluid section-band-navy mb-5 py-5">
  <div class="container">
    <div class="section-header">
        <h3 class="section-title">
            <i class="bi bi-fire text-warning"></i>Sản phẩm mới nhất
        </h3>
        <a href="products" class="btn btn-link text-decoration-none fw-bold p-0 d-flex align-items-center gap-1">
            Xem tất cả <i class="bi bi-arrow-right"></i>
        </a>
    </div>

    <div class="row row-cols-1 row-cols-sm-2 row-cols-md-3 row-cols-lg-4 g-4">
        <c:forEach var="product" items="${products}" end="7">
            <div class="col">
                <div class="card ui-product-card h-100 d-flex flex-column">
                    <div class="img-container">
                        <a href="product-detail?id=${product.productId}">
                            <img src="${pageContext.request.contextPath}/${product.imageUrl}" alt="${product.productName}" onerror="this.src='https://placehold.co/300x200?text=Sản+phẩm'">
                        </a>
                    </div>
                    
                    <div class="card-body p-3 d-flex flex-column flex-grow-1">
                        <span class="badge bg-secondary-subtle text-secondary align-self-start mb-2 rounded-2" style="font-size: 0.7rem; padding: 0.45em 0.65em;">
                            ${product.categoryName}
                        </span>
                        
                        <h5 class="ui-product-title mb-3">
                            <a href="product-detail?id=${product.productId}" class="text-dark text-decoration-none hover-primary transition-all">
                                ${product.productName}
                            </a>
                        </h5>
                        
                        <div class="mt-auto pt-2 border-top border-light">
                            <div class="d-flex justify-content-between align-items-center">
                                <span class="ui-product-price">
                                    <fmt:formatNumber value="${product.price}" type="currency" currencySymbol="đ" maxFractionDigits="0" />
                                </span>
                                
                                <c:choose>
                                    <c:when test="${product.quantity > 0}">
                                        <c:choose>
                                            <c:when test="${not empty sessionScope.account}">
                                                <div class="d-flex gap-2">
                                                    <form action="add-to-cart" method="POST" class="m-0">
                                                        <input type="hidden" name="productId" value="${product.productId}">
                                                        <input type="hidden" name="quantity" value="1">
                                                        <button type="submit" class="btn btn-primary btn-sm rounded-circle d-flex align-items-center justify-content-center p-2 shadow-sm" style="width: 34px; height: 34px;" title="Thêm vào giỏ">
                                                            <i class="bi bi-cart-plus"></i>
                                                        </button>
                                                    </form>
                                                    <form action="wishlist" method="POST" class="m-0">
                                                        <input type="hidden" name="action" value="add">
                                                        <input type="hidden" name="productId" value="${product.productId}">
                                                        <button type="submit" class="btn btn-outline-danger btn-sm rounded-circle d-flex align-items-center justify-content-center p-2 shadow-sm" style="width: 34px; height: 34px;" title="Thêm vào yêu thích">
                                                            <i class="bi bi-heart"></i>
                                                        </button>
                                                    </form>
                                                </div>
                                            </c:when>
                                            <c:otherwise>
                                                <a href="login?next=home" class="btn btn-outline-primary btn-sm rounded-pill px-3 fw-semibold" style="font-size: 0.75rem;">Đăng nhập mua</a>
                                            </c:otherwise>
                                        </c:choose>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge bg-danger-subtle text-danger px-2.5 py-1.5 rounded-2 small fw-bold">Hết hàng</span>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
  </div>
</div>

<!-- Benefits Section -->
<div class="container my-5 py-5">
    <div class="section-header mb-5">
        <h3 class="section-title">
            <i class="bi bi-star-fill text-warning"></i>Tại sao chọn StationerySale?
        </h3>
    </div>
    <div class="row g-4">
        <div class="col-md-6 col-lg-3">
            <div class="benefit-item">
                <div class="benefit-icon">
                    <i class="bi bi-shield-check"></i>
                </div>
                <h5 class="fw-bold mb-2">Sản phẩm chính hãng</h5>
                <p class="text-muted">Đảm bảo 100% hàng chính hãng, có bảo hành và đổi trả nếu sản phẩm bị lỗi.</p>
            </div>
        </div>
        <div class="col-md-6 col-lg-3">
            <div class="benefit-item">
                <div class="benefit-icon">
                    <i class="bi bi-truck"></i>
                </div>
                <h5 class="fw-bold mb-2">Giao hàng nhanh</h5>
                <p class="text-muted">Giao hàng trong 2-3 ngày tại Hà Nội, 3-5 ngày tại các tỉnh thành khác.</p>
            </div>
        </div>
        <div class="col-md-6 col-lg-3">
            <div class="benefit-item">
                <div class="benefit-icon">
                    <i class="bi bi-wallet2"></i>
                </div>
                <h5 class="fw-bold mb-2">Giá cạnh tranh</h5>
                <p class="text-muted">Giá luôn rẻ nhất thị trường với nhiều chương trình khuyến mãi hấp dẫn.</p>
            </div>
        </div>
        <div class="col-md-6 col-lg-3">
            <div class="benefit-item">
                <div class="benefit-icon">
                    <i class="bi bi-headset"></i>
                </div>
                <h5 class="fw-bold mb-2">Hỗ trợ 24/7</h5>
                <p class="text-muted">Đội ngũ hỗ trợ khách hàng sẵn sàng giúp bạn bất kỳ lúc nào trong ngày.</p>
            </div>
        </div>
    </div>
</div>

<!-- Testimonials Section -->
<div class="container-fluid bg-light py-5 my-5">
    <div class="container">
        <div class="section-header mb-5">
            <h3 class="section-title">
                <i class="bi bi-chat-hearts text-warning"></i>Đánh giá từ khách hàng
            </h3>
        </div>
        <div class="row g-4">
            <div class="col-md-6 col-lg-4">
                <div class="card border-0 shadow-sm rounded-4 p-4 testimonial-card-premium" style="background: linear-gradient(135deg, #fff5e6 0%, #ffffff 100%);">
                    <div class="d-flex justify-content-between align-items-start mb-3">
                        <div>
                            <h6 class="fw-bold mb-1">Nguyễn Thị Lan</h6>
                            <span class="text-muted small">Học sinh lớp 10</span>
                        </div>
                        <div class="text-warning">
                            <i class="bi bi-star-fill"></i>
                            <i class="bi bi-star-fill"></i>
                            <i class="bi bi-star-fill"></i>
                            <i class="bi bi-star-fill"></i>
                            <i class="bi bi-star-fill"></i>
                        </div>
                    </div>
                    <p class="text-muted mb-0 small">"Sản phẩm chất lượng, giao hàng nhanh, giá rất hợp lý. Tôi sẽ mua lại ở đây."</p>
                </div>
            </div>
            <div class="col-md-6 col-lg-4">
                <div class="card border-0 shadow-sm rounded-4 p-4 testimonial-card-premium" style="background: linear-gradient(135deg, #e6f3ff 0%, #ffffff 100%);">
                    <div class="d-flex justify-content-between align-items-start mb-3">
                        <div>
                            <h6 class="fw-bold mb-1">Trần Minh Tuấn</h6>
                            <span class="text-muted small">Sinh viên Đại học</span>
                        </div>
                        <div class="text-warning">
                            <i class="bi bi-star-fill"></i>
                            <i class="bi bi-star-fill"></i>
                            <i class="bi bi-star-fill"></i>
                            <i class="bi bi-star-fill"></i>
                            <i class="bi bi-star-half"></i>
                        </div>
                    </div>
                    <p class="text-muted mb-0 small">"Rất hài lòng với chất lượng dịch vụ. Mình đã tìm được những sản phẩm cần thiết."</p>
                </div>
            </div>
            <div class="col-md-6 col-lg-4">
                <div class="card border-0 shadow-sm rounded-4 p-4 testimonial-card-premium" style="background: linear-gradient(135deg, #f0e6ff 0%, #ffffff 100%);">
                    <div class="d-flex justify-content-between align-items-start mb-3">
                        <div>
                            <h6 class="fw-bold mb-1">Hoàng Thu Hương</h6>
                            <span class="text-muted small">Giáo viên</span>
                        </div>
                        <div class="text-warning">
                            <i class="bi bi-star-fill"></i>
                            <i class="bi bi-star-fill"></i>
                            <i class="bi bi-star-fill"></i>
                            <i class="bi bi-star-fill"></i>
                            <i class="bi bi-star-fill"></i>
                        </div>
                    </div>
                    <p class="text-muted mb-0 small">"Tìm được đầy đủ các giáo cụ tại một nơi rất tiện. Đội ngũ tư vấn rất chuyên nghiệp."</p>
                </div>
            </div>
        </div>
    </div>
</div>