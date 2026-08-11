<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core" %>
<%@taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<jsp:include page="header.jsp" />

<style>
    /* Đồng bộ kiểu dáng thẻ sản phẩm yêu thích (dạng ngang) */
    .wishlist-card {
        border: 0;
        border-radius: 12px;
        box-shadow: 0 4px 15px rgba(0, 0, 0, 0.02);
        transition: transform 0.3s ease, box-shadow 0.3s ease;
        background: #ffffff;
        overflow: hidden;
    }
    .wishlist-card:hover {
        transform: translateY(-3px);
        box-shadow: 0 8px 20px rgba(0, 0, 0, 0.06);
    }

    /* Chuẩn hóa khung hình ảnh hiển thị tỷ lệ cố định phía bên trái */
    .wishlist-img-wrapper {
        position: relative;
        width: 100%;
        height: 100%;
        min-height: 160px;
        background-color: #f8f9fa;
        overflow: hidden;
    }
    .wishlist-img-wrapper img {
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        object-fit: cover;
        transition: transform 0.4s ease;
    }
    .wishlist-card:hover .wishlist-img-wrapper img {
        transform: scale(1.05);
    }

    /* Giới hạn số dòng của tiêu đề và phần mô tả ngắn */
    .wishlist-title {
        font-size: 1rem;
        font-weight: 600;
        line-height: 1.4;
        display: -webkit-box;
        -webkit-line-clamp: 1;
        -webkit-box-orient: vertical;
        overflow: hidden;
    }
    .wishlist-desc {
        display: -webkit-box;
        -webkit-line-clamp: 2;
        -webkit-box-orient: vertical;
        overflow: hidden;
        line-height: 1.5;
    }
    .wishlist-price {
        font-size: 1.1rem;
        font-weight: 700;
        color: var(--gold-600, #b8952e);
    }
</style>

<div class="container my-5">
    <div class="card card-premium-surface p-4">
        <div class="d-flex flex-column flex-sm-row justify-content-between align-items-start align-items-sm-center gap-3 mb-4 pb-3 border-bottom border-light">
            <div>
                <h4 class="page-heading-premium" style="margin-bottom: 0.35rem;"><i class="bi bi-heart-fill"></i>Danh sách yêu thích</h4>
                <p class="text-muted small mb-0">Các sản phẩm bạn đã lưu để xem và mua sắm sau này.</p>
            </div>
            <a href="products" class="btn btn-outline-premium-gold rounded-pill px-4 btn-sm fw-semibold">
                <i class="bi bi-arrow-left me-1"></i> Tiếp tục mua sắm
            </a>
        </div>

        <c:if test="${not empty sessionScope.successMessage}">
            <div class="alert alert-success alert-dismissible fade show border-0 shadow-sm rounded-3 d-flex align-items-center mb-4" role="alert">
                <i class="bi bi-check-circle-fill me-2 fs-5"></i>
                <div class="small fw-medium">${sessionScope.successMessage}</div>
                <button type="button" class="btn-close shadow-none" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
            <c:remove var="successMessage" scope="session" />
        </c:if>
        
        <c:if test="${not empty sessionScope.errorMessage}">
            <div class="alert alert-danger alert-dismissible fade show border-0 shadow-sm rounded-3 d-flex align-items-center mb-4" role="alert">
                <i class="bi bi-exclamation-triangle-fill me-2 fs-5"></i>
                <div class="small fw-medium">${sessionScope.errorMessage}</div>
                <button type="button" class="btn-close shadow-none" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
            <c:remove var="errorMessage" scope="session" />
        </c:if>

        <c:choose>
            <c:when test="${empty wishlistItems}">
                <div class="empty-state-premium">
                    <div class="empty-icon">
                        <i class="bi bi-heart"></i>
                    </div>
                    <h5>Danh sách yêu thích của bạn đang trống!</h5>
                    <p class="text-muted small max-w-sm mx-auto mb-4">Hãy lướt xem các bộ sưu tập và nhấn nút yêu thích để không bỏ lỡ các ưu đãi từ sản phẩm bạn quan tâm.</p>
                    <a href="products" class="btn btn-premium-gold px-4">Khám phá sản phẩm</a>
                </div>
            </c:when>
            
            <c:otherwise>
                <div class="row row-cols-1 row-cols-lg-2 g-4">
                    <c:forEach var="item" items="${wishlistItems}">
                        <div class="col">
                            <div class="card wishlist-card h-100">
                                <div class="row g-0 h-100">
                                    <div class="col-4 position-relative">
                                        <a href="product-detail?id=${item.product.productId}" class="wishlist-img-wrapper d-block">
                                            <img src="${pageContext.request.contextPath}/${item.product.imageUrl}" alt="${item.product.productName}" onerror="this.src='https://placehold.co/400x300?text=Sản+phẩm'">
                                        </a>
                                    </div>
                                    
                                    <div class="col-8">
                                        <div class="card-body p-3 d-flex flex-column h-100">
                                            <div class="mb-2">
                                                <span class="badge bg-secondary-subtle text-secondary mb-1.5 rounded-2" style="font-size: 0.7rem; font-weight: 500;">
                                                    ${item.product.categoryName}
                                                </span>
                                                <h6 class="wishlist-title mb-1">
                                                    <a href="product-detail?id=${item.product.productId}" class="text-dark text-decoration-none hover-primary">${item.product.productName}</a>
                                                </h6>
                                                <p class="wishlist-desc text-muted small mb-0">${item.product.description}</p>
                                            </div>
                                            
                                            <div class="mt-auto pt-2 d-flex justify-content-between align-items-center border-top border-light-subtle">
                                                <span class="wishlist-price"><fmt:formatNumber value="${item.product.price}" type="currency" currencySymbol="đ" maxFractionDigits="0" /></span>
                                                
                                                <form action="wishlist" method="POST" class="m-0">
                                                    <input type="hidden" name="action" value="remove">
                                                    <input type="hidden" name="wishlistId" value="${item.wishlistId}">
                                                    <button type="submit" class="btn btn-link text-danger text-decoration-none small fw-semibold p-1 d-flex align-items-center gap-1 shadow-none transition-all hover-opacity" title="Xóa khỏi danh sách">
                                                        <i class="bi bi-trash3-fill"></i> <span>Xóa</span>
                                                    </button>
                                                </form>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<jsp:include page="footer.jsp" />