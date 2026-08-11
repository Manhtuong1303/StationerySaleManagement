<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core" %>
<%@taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<jsp:include page="header.jsp" />

<style>
    /* Làm đẹp Sidebar Danh mục */
    .category-link {
        display: block;
        padding: 0.65rem 1rem;
        color: #495057;
        text-decoration: none;
        border-radius: 8px;
        transition: all 0.2s ease;
        font-size: 0.9rem;
        font-weight: 500;
    }
    .category-link:hover {
        background-color: rgba(255, 255, 255, 0.08);
        color: #e8c565;
        padding-left: 1.25rem;
    }
    .category-link.active {
        background-color: rgba(212, 175, 55, 0.16);
        color: #e8c565;
        font-weight: 600;
    }

    /* Chuẩn hóa Thẻ sản phẩm (Product Card) */
    .product-card {
        border: 0;
        border-radius: 12px;
        box-shadow: 0 4px 15px rgba(0, 0, 0, 0.02);
        overflow: hidden;
        height: 100%;
        transition: transform 0.3s ease, box-shadow 0.3s ease;
        display: flex;
        flex-direction: column;
        background: #ffffff;
    }
    .product-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.08);
    }
    
    /* Đồng bộ tỷ lệ khung ảnh, chống méo hình */
    .product-img-wrapper {
        position: relative;
        width: 100%;
        padding-top: 75%; /* Tỷ lệ khung hình 4:3 */
        background-color: #f8f9fa;
        overflow: hidden;
    }
    .product-img-wrapper img {
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        object-fit: cover;
        transition: transform 0.5s ease;
    }
    .product-card:hover .product-img-wrapper img {
        transform: scale(1.06);
    }

    /* Giới hạn tiêu đề sản phẩm tối đa 2 dòng */
    .product-title {
        font-size: 0.95rem;
        font-weight: 600;
        line-height: 1.4;
        height: 2.8rem;
        display: -webkit-box;
        -webkit-line-clamp: 2;
        -webkit-box-orient: vertical;
        overflow: hidden;
        margin-bottom: 0.5rem;
    }
    .product-price {
        font-size: 1.1rem;
        font-weight: 700;
        color: #b8952e;
    }
</style>

<div class="container my-5">
    <div class="row">
        <div class="col-lg-3 mb-4">
            <div class="card border-0 shadow-sm rounded-3 p-3 panel-navy sticky-top" style="top: 20px; z-index: 10;">
                <h5 class="fw-bold mb-3 pb-2 border-bottom text-dark"><i class="bi bi-funnel-fill text-warning me-2"></i>Danh mục</h5>
                <div class="d-grid gap-1">
                    <a href="products" class="category-link ${empty selectedCategoryId ? 'active' : ''}">
                        <i class="bi bi-grid-fill me-2 opacity-70"></i>Tất cả sản phẩm
                    </a>
                    <c:forEach var="cat" items="${categories}">
                        <a href="products?categoryId=${cat.categoryId}&query=${query}&sort=${selectedSort}" 
                           class="category-link ${selectedCategoryId eq cat.categoryId ? 'active' : ''}">
                            <i class="bi bi-chevron-right me-2 small opacity-50"></i>${cat.categoryName}
                        </a>
                    </c:forEach>
                </div>
            </div>
        </div>

        <div class="col-lg-9">
            <div class="card border-0 shadow-sm rounded-3 p-4 panel-navy mb-4">
                <div class="d-flex flex-column flex-sm-row justify-content-between align-items-sm-center gap-3">
                    <div>
                        <h4 class="fw-bold text-dark mb-1">
                            <c:choose>
                                <c:when test="${not empty selectedCategoryId}">
                                    <c:forEach var="cat" items="${categories}">
                                        <c:if test="${cat.categoryId eq selectedCategoryId}">
                                            ${cat.categoryName}
                                        </c:if>
                                    </c:forEach>
                                </c:when>
                                <c:otherwise>
                                    Tất cả sản phẩm
                                </c:otherwise>
                            </c:choose>
                        </h4>
                        <c:if test="${not empty query}">
                            <span class="text-muted small">Kết quả tìm kiếm cho: <strong class="text-warning">"${query}"</strong> (${products.size()} sản phẩm)</span>
                        </c:if>
                    </div>

                    <div class="d-flex align-items-center gap-2 ms-sm-auto">
                        <label for="sortSelect" class="text-nowrap small fw-semibold text-secondary">Sắp xếp:</label>
                        <select class="form-select form-select-sm rounded-pill px-3 py-1.5 border-light-subtle bg-light" id="sortSelect" onchange="location = this.value;" style="min-width: 170px;">
                            <option value="products?categoryId=${selectedCategoryId}&query=${query}&sort=default" ${empty selectedSort or selectedSort eq 'default' ? 'selected' : ''}>Mới nhất</option>
                            <option value="products?categoryId=${selectedCategoryId}&query=${query}&sort=price_asc" ${selectedSort eq 'price_asc' ? 'selected' : ''}>Giá: Thấp đến Cao</option>
                            <option value="products?categoryId=${selectedCategoryId}&query=${query}&sort=price_desc" ${selectedSort eq 'price_desc' ? 'selected' : ''}>Giá: Cao đến Thấp</option>
                        </select>
                    </div>
                </div>
            </div>

            <c:choose>
                <c:when test="${empty products}">
                    <div class="text-center py-5 bg-white rounded-4 shadow-sm card border-0">
                        <div class="d-inline-flex p-4 bg-light rounded-circle text-muted mx-auto mb-3">
                            <i class="bi bi-search fs-1"></i>
                        </div>
                        <h5 class="fw-bold text-dark">Không tìm thấy sản phẩm phù hợp!</h5>
                        <p class="text-muted small max-w-sm mx-auto mb-4">Vui lòng thử tìm kiếm lại với từ khóa khác hoặc quay lại xem toàn bộ danh mục sản phẩm của chúng tôi.</p>
                        <div>
                            <a href="products" class="btn btn-primary rounded-pill px-4 shadow-sm fw-medium">Xem tất cả sản phẩm</a>
                        </div>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="row row-cols-1 row-cols-sm-2 row-cols-md-3 g-4">
                        <c:forEach var="product" items="${products}">
                            <div class="col">
                                <div class="card product-card">
                                    <a href="product-detail?id=${product.productId}" class="product-img-wrapper">
                                        <img src="${pageContext.request.contextPath}/${product.imageUrl}" alt="${product.productName}" onerror="this.src='https://placehold.co/400x300?text=Sản+phẩm'">
                                    </a>
                                    
                                    <div class="card-body p-3 d-flex flex-column">
                                        <span class="badge bg-primary-subtle text-primary align-self-start mb-2 px-2.5 py-1.5 rounded-2 small" style="font-size: 0.7rem; font-weight: 600;">
                                            ${product.categoryName}
                                        </span>
                                        <h6 class="product-title">
                                            <a href="product-detail?id=${product.productId}" class="text-dark text-decoration-none hover-primary">${product.productName}</a>
                                        </h6>
                                        
                                        <div class="mt-auto pt-3 border-top border-light">
                                            <div class="d-flex justify-content-between align-items-center">
                                                <span class="product-price"><fmt:formatNumber value="${product.price}" type="currency" currencySymbol="đ" maxFractionDigits="0" /></span>
                                                <div class="d-flex align-items-center">
                                                    <c:choose>
                                                        <c:when test="${product.quantity > 0}">
                                                            <c:choose>
                                                                <c:when test="${not empty sessionScope.account}">
                                                                    <form action="add-to-cart" method="POST" class="m-0">
                                                                        <input type="hidden" name="productId" value="${product.productId}">
                                                                        <input type="hidden" name="quantity" value="1">
                                                                        <button type="submit" class="btn btn-primary btn-sm rounded-circle d-flex align-items-center justify-content-center p-2 shadow-sm" title="Thêm vào giỏ" style="width: 34px; height: 34px;">
                                                                            <i class="bi bi-cart-plus fs-6"></i>
                                                                        </button>
                                                                    </form>
                                                                    <form action="wishlist" method="POST" class="ms-2 m-0">
                                                                        <input type="hidden" name="action" value="add">
                                                                        <input type="hidden" name="productId" value="${product.productId}">
                                                                        <button type="submit" class="btn btn-outline-danger btn-sm rounded-circle d-flex align-items-center justify-content-center p-2 shadow-sm" title="Thêm vào yêu thích" style="width: 34px; height: 34px;">
                                                                            <i class="bi bi-heart small"></i>
                                                                        </button>
                                                                    </form>
                                                                </c:when>
                                                                <c:otherwise>
                                                                    <a href="login?next=products" class="btn btn-outline-primary btn-sm rounded-pill px-2.5 py-1" style="font-size: 0.75rem; font-weight: 600;">Mua ngay</a>
                                                                </c:otherwise>
                                                            </c:choose>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="badge bg-danger-subtle text-danger px-2.5 py-1.5 rounded-2" style="font-size: 0.75rem;">Hết hàng</span>
                                                        </c:otherwise>
                                                    </c:choose>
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
</div>

<jsp:include page="footer.jsp" />