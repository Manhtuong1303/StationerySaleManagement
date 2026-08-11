<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core" %>
<%@taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<jsp:include page="header.jsp" />

<style>
    /* Định dạng màu sắc hệ thống sao */
    .star-rating {
        color: #ffc107; /* Màu vàng cam chuẩn Bootstrap */
    }
    .star-rating .star-rating-inactive {
        color: #e9ecef !important;
    }

    /* Khối quản lý bình luận */
    .review-item:last-child {
        border-bottom: none !important;
    }
</style>

<div class="container my-5">
    <div class="card border-0 shadow-sm rounded-4 p-4 section-card-premium bg-white mb-5">
        <div class="row g-5">
            <div class="col-md-5">
                <div class="detail-img-frame p-3 text-center">
                    <img src="${pageContext.request.contextPath}/${product.imageUrl}" class="img-fluid rounded-3" alt="${product.productName}" onerror="this.src='https://placehold.co/400x300?text=Sản+phẩm'" style="max-height: 380px; object-fit: contain;">
                </div>
            </div>

            <div class="col-md-7 d-flex flex-column justify-content-between">
                <div>
                    <span class="badge badge-premium-gold px-3 py-2 rounded-2 mb-2" style="font-size: 0.75rem;">
                        ${product.categoryName}
                    </span>
                    <h2 class="fw-bold text-dark mb-2">${product.productName}</h2>

                    <div class="d-flex align-items-center gap-2 mb-4">
                        <div class="star-rating d-flex gap-0.5">
                            <c:forEach var="i" begin="1" end="5">
                                <c:choose>
                                    <c:when test="${i <= avgRating}">
                                        <i class="bi bi-star-fill"></i>
                                    </c:when>
                                    <c:when test="${i - 0.5 <= avgRating}">
                                        <i class="bi bi-star-half"></i>
                                    </c:when>
                                    <c:otherwise>
                                        <i class="bi bi-star star-rating-inactive"></i>
                                    </c:otherwise>
                                </c:choose>
                            </c:forEach>
                        </div>
                        <span class="text-dark small fw-bold">(${avgRating > 0 ? avgRating : 'Chưa có'} / 5.0)</span>
                        <span class="text-muted small">| <i class="bi bi-chat-dots me-1"></i>${reviews.size()} đánh giá</span>
                    </div>

                    <div class="price-panel-premium mb-4">
                        <div class="price-label">Giá bán</div>
                        <div class="price-value">
                            <fmt:formatNumber value="${product.price}" type="currency" currencySymbol="đ" maxFractionDigits="0" />
                        </div>
                    </div>

                    <div class="mb-4 d-flex align-items-center">
                        <span class="text-secondary small fw-semibold">Tình trạng:</span>
                        <c:choose>
                            <c:when test="${product.quantity > 0}">
                                <span class="badge bg-success-subtle text-success ms-2 px-2.5 py-1.5 rounded-2 fw-medium">Còn hàng (${product.quantity})</span>
                            </c:when>
                            <c:otherwise>
                                <span class="badge bg-danger-subtle text-danger ms-2 px-2.5 py-1.5 rounded-2 fw-medium">Hết hàng</span>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>

                <div class="mt-4 pt-3 border-top border-light">
                    <c:choose>
                        <c:when test="${product.quantity > 0}">
                            <c:choose>
                                <c:when test="${not empty sessionScope.account}">
                                    <form action="add-to-cart" method="POST" class="d-flex flex-wrap gap-3 align-items-center m-0">
                                        <input type="hidden" name="productId" value="${product.productId}">
                                        <div style="width: 90px;">
                                            <input type="number" name="quantity" value="1" min="1" max="${product.quantity}" class="form-control qty-input-premium text-center py-2.5 fw-bold" required>
                                        </div>
                                        <button type="submit" class="btn btn-premium-gold px-5 fw-bold fs-6">
                                            Thêm Vào Giỏ Hàng <i class="bi bi-cart-plus ms-1"></i>
                                        </button>
                                    </form>

                                    <form action="wishlist" method="POST" class="mt-3 m-0">
                                        <input type="hidden" name="action" value="add">
                                        <input type="hidden" name="productId" value="${product.productId}">
                                        <button type="submit" class="btn btn-outline-premium-gold btn-sm rounded-pill px-3">
                                            <i class="bi bi-heart-fill me-1"></i>Thêm vào yêu thích
                                        </button>
                                    </form>
                                </c:when>
                                <c:otherwise>
                                    <a href="login?next=product-detail?id=${product.productId}" class="btn btn-premium-gold px-5 fw-bold fs-6">
                                        Đăng nhập để mua sắm <i class="bi bi-arrow-right ms-1"></i>
                                    </a>
                                </c:otherwise>
                            </c:choose>
                        </c:when>
                        <c:otherwise>
                            <button class="btn btn-secondary btn-lg rounded-pill px-5 disabled border-0" disabled>Hết hàng tạm thời</button>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>

    <div class="card border-0 shadow-sm rounded-4 p-4 section-card-premium bg-white mb-5">
        <h4 class="section-title-premium"><i class="bi bi-journal-text"></i>Mô tả sản phẩm</h4>
        <div class="text-secondary p-1" style="line-height: 1.8; white-space: pre-line; font-size: 0.95rem;">
            ${product.description}
        </div>
    </div>

    <div class="card border-0 shadow-sm rounded-4 p-4 section-card-premium bg-white">
        <h4 class="section-title-premium"><i class="bi bi-stars"></i>Đánh giá từ khách hàng</h4>

        <div class="row g-5">
            <div class="col-lg-5 border-end pe-lg-4">
                <h5 class="fw-bold text-dark mb-3">Viết đánh giá của bạn</h5>

                <c:choose>
                    <c:when test="${not empty sessionScope.account}">
                        <form action="product-detail" method="POST" class="m-0">
                            <input type="hidden" name="productId" value="${product.productId}">

                            <div class="mb-3">
                                <label for="ratingSelect" class="form-label small fw-semibold text-secondary">Chọn số sao:</label>
                                <select class="form-select qty-input-premium py-2" id="ratingSelect" name="rating" required>
                                    <option value="5">⭐⭐⭐⭐⭐ 5 sao - Tuyệt vời</option>
                                    <option value="4">⭐⭐⭐⭐ 4 sao - Tốt</option>
                                    <option value="3">⭐⭐⭐ 3 sao - Bình thường</option>
                                    <option value="2">⭐⭐ 2 sao - Chưa tốt</option>
                                    <option value="1">⭐ 1 sao - Tệ</option>
                                </select>
                            </div>

                            <div class="mb-3">
                                <label for="commentArea" class="form-label small fw-semibold text-secondary">Bình luận nhận xét:</label>
                                <textarea class="form-control qty-input-premium" id="commentArea" name="comment" rows="4" placeholder="Nhập cảm nhận thực tế của bạn về sản phẩm này..." required></textarea>
                            </div>

                            <button type="submit" class="btn btn-premium-gold px-4 fw-bold" style="padding-top: 0.7rem; padding-bottom: 0.7rem;">
                                Gửi đánh giá <i class="bi bi-send ms-1"></i>
                            </button>
                        </form>
                    </c:when>
                    <c:otherwise>
                        <div class="alert alert-premium-light small d-flex align-items-center" role="alert">
                            <i class="bi bi-info-circle-fill me-2 fs-5"></i>
                            <div>Vui lòng <a href="login" class="fw-bold">đăng nhập</a> để có thể chia sẻ nhận xét của bạn.</div>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>

            <div class="col-lg-7 ps-lg-4">
                <c:choose>
                    <c:when test="${empty reviews}">
                        <div class="text-center py-5 text-muted">
                            <div class="d-inline-flex p-3 bg-light rounded-circle text-secondary mb-3">
                                <i class="bi bi-chat-left-heart fs-2"></i>
                            </div>
                            <span class="small d-block fw-medium">Sản phẩm này chưa có đánh giá nào.</span>
                            <span class="text-muted extra-small">Hãy là người đầu tiên chia sẻ cảm nhận của bạn!</span>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="d-grid gap-1">
                            <c:forEach var="rev" items="${reviews}">
                                <div class="review-item-premium review-item">
                                    <div class="d-flex gap-3">
                                        <div class="reviewer-avatar">${rev.fullName.substring(0, 1)}</div>
                                        <div class="flex-grow-1">
                                            <div class="d-flex justify-content-between align-items-center mb-1">
                                                <h6 class="fw-bold mb-0 text-dark" style="font-size: 0.95rem;">${rev.fullName}</h6>
                                                <small class="text-muted" style="font-size: 0.8rem;"><i class="bi bi-calendar3 me-1"></i><fmt:formatDate value="${rev.reviewDate}" pattern="dd/MM/yyyy HH:mm"/></small>
                                            </div>
                                            <div class="star-rating mb-2" style="font-size: 0.8rem;">
                                                <c:forEach begin="1" end="5" var="i">
                                                    <i class="bi bi-star-fill ${i <= rev.rating ? '' : 'star-rating-inactive'}"></i>
                                                </c:forEach>
                                            </div>
                                            <p class="text-secondary small mb-0" style="line-height: 1.6;">${rev.comment}</p>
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
</div>

<jsp:include page="footer.jsp" />