<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core" %>
<%@taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<jsp:include page="header.jsp" />

<style>
    .product-img {
        width: 54px;
        height: 54px;
        object-fit: cover;
        border-radius: 12px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.05);
        transition: transform 0.2s ease;
    }
    .product-img:hover {
        transform: scale(1.1);
    }
</style>

<div class="container my-5">
    <div class="admin-page-header">
        <div>
            <h3 class="page-heading-premium"><i class="bi bi-box"></i>Quản lý sản phẩm</h3>
            <p class="text-muted small mb-0">Hệ thống quản lý, cập nhật thông tin và số lượng tồn kho sản phẩm.</p>
        </div>
        <button class="btn btn-premium-gold px-4 d-flex align-items-center gap-2" style="padding-top: 0.7rem; padding-bottom: 0.7rem;" data-bs-toggle="modal" data-bs-target="#addProductModal">
            <i class="bi bi-plus-lg fs-5"></i> Thêm sản phẩm mới
        </button>
    </div>

    <c:if test="${not empty sessionScope.successMessage}">
        <div class="alert alert-success alert-dismissible fade show border-0 shadow-sm rounded-4 p-3 mb-4" role="alert">
            <div class="d-flex align-items-center">
                <i class="bi bi-check-circle-fill me-3 fs-4 text-success"></i>
                <div><strong>Thành công!</strong> ${sessionScope.successMessage}</div>
            </div>
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
        <c:remove var="successMessage" scope="session" />
    </c:if>
    <c:if test="${not empty sessionScope.errorMessage}">
        <div class="alert alert-danger alert-dismissible fade show border-0 shadow-sm rounded-4 p-3 mb-4" role="alert">
            <div class="d-flex align-items-center">
                <i class="bi bi-exclamation-triangle-fill me-3 fs-4 text-danger"></i>
                <div><strong>Lỗi!</strong> ${sessionScope.errorMessage}</div>
            </div>
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
        <c:remove var="errorMessage" scope="session" />
    </c:if>

    <div class="card-premium-surface p-4">
        <div class="table-responsive">
            <table class="table table-admin align-middle mb-0">
                <thead>
                    <tr>
                        <th scope="col" class="ps-3" style="width: 70px;">ID</th>
                        <th scope="col" style="width: 90px;">Hình ảnh</th>
                        <th scope="col">Thông tin sản phẩm</th>
                        <th scope="col" style="width: 160px;">Danh mục</th>
                        <th scope="col" style="width: 150px;">Giá bán</th>
                        <th scope="col" style="width: 140px;">Số lượng</th>
                        <th scope="col" class="text-center" style="width: 130px;">Thao tác</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="p" items="${products}">
                        <tr>
                            <td class="ps-3"><span class="text-muted fw-medium">#${p.productId}</span></td>
                            <td>
                                <img src="${pageContext.request.contextPath}/images/${p.imageUrl}" alt="img" class="product-img border" onerror="this.src='https://placehold.co/100x100?text=SP'">
                            </td>
                            
                            <td>
                                <h6 class="mb-1 fw-bold text-dark" style="font-size: 0.95rem;">${p.productName}</h6>
                                <p class="text-muted mb-0 text-truncate small" style="max-width: 280px;" title="${p.description}">${p.description}</p>
                            </td>
                            
                            <td>
                                <span class="badge bg-light text-dark border px-2.5 py-1.5 rounded-pill fw-medium small">${p.categoryName}</span>
                            </td>
                            
                            <td>
                                <span class="fw-bold" style="color: var(--gold-600);"><fmt:formatNumber value="${p.price}" type="currency" currencySymbol="đ" maxFractionDigits="0" /></span>
                            </td>
                            
                            <td>
                                <c:choose>
                                    <c:when test="${p.quantity > 10}">
                                        <span class="badge bg-success-subtle text-success px-2.5 py-1.5 rounded-pill fw-semibold"><i class="bi bi-circle-fill me-1 small"></i> Còn hàng (${p.quantity})</span>
                                    </c:when>
                                    <c:when test="${p.quantity > 0}">
                                        <span class="badge bg-warning-subtle text-warning px-2.5 py-1.5 rounded-pill fw-semibold"><i class="bi bi-exclamation-circle-fill me-1 small"></i> Chỉ còn ${p.quantity}</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge bg-danger-subtle text-danger px-2.5 py-1.5 rounded-pill fw-semibold"><i class="bi bi-x-circle-fill me-1 small"></i> Hết hàng</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            
                            <td class="text-center text-nowrap">
                                <div class="d-flex justify-content-center gap-2">
                                    <button type="button" class="btn btn-icon-premium btn-icon-edit btn-sm" title="Sửa thông tin"
                                            onclick="openEditModal(${p.productId}, '${p.productName}', '${p.description}', ${p.price}, ${p.quantity}, '${p.imageUrl}', ${p.categoryId});">
                                        <i class="bi bi-pencil"></i>
                                    </button>
                                    <form action="admin-product" method="POST" class="m-0" onsubmit="confirmDelete(event, 'sản phẩm');">
                                        <input type="hidden" name="productId" value="${p.productId}">
                                        <input type="hidden" name="action" value="delete">
                                        <button type="submit" class="btn btn-outline-danger btn-icon-premium btn-sm" title="Xóa sản phẩm">
                                            <i class="bi bi-trash"></i>
                                        </button>
                                    </form>
                                </div>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if var="isEmpty" test="${empty products}">
                        <tr>
                            <td colspan="7" class="text-center py-5 text-muted">
                                <i class="bi bi-inbox fs-1 d-block mb-2 text-secondary"></i>
                                Chưa có sản phẩm nào trong danh sách.
                            </td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>
</div>

<div class="modal fade" id="addProductModal" tabindex="-1" aria-labelledby="addProductModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-lg">
        <div class="modal-content modal-content-premium">
            <div class="modal-header modal-header-premium py-3">
                <h5 class="modal-title fw-bold" id="addProductModalLabel"><i class="bi bi-plus-circle me-2"></i>Thêm sản phẩm mới</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            
            <form action="admin-product" method="POST" enctype="multipart/form-data">
                <input type="hidden" name="action" value="create">
                <div class="modal-body p-4">
                    <div class="row g-3">
                        <div class="col-md-6">
                            <label class="form-label small fw-semibold text-secondary">Tên sản phẩm<span class="req-dot"></span></label>
                            <input type="text" class="form-control form-control-premium" name="productName" placeholder="Nhập tên sản phẩm" required>
                        </div>
                        
                        <div class="col-md-6">
                            <label class="form-label small fw-semibold text-secondary">Danh mục phân loại<span class="req-dot"></span></label>
                            <select class="form-select form-control-premium" name="categoryId" required>
                                <c:forEach var="c" items="${categories}">
                                    <option value="${c.categoryId}">${c.categoryName}</option>
                                </c:forEach>
                            </select>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label small fw-semibold text-secondary">Giá bán (VNĐ)<span class="req-dot"></span></label>
                            <input type="number" class="form-control form-control-premium" name="price" min="0" placeholder="e.g. 150000" required>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label small fw-semibold text-secondary">Số lượng tồn kho<span class="req-dot"></span></label>
                            <input type="number" class="form-control form-control-premium" name="quantity" min="0" placeholder="e.g. 50" required>
                        </div>

                        <div class="col-12">
                            <label class="form-label small fw-semibold text-secondary">Ảnh sản phẩm<span class="req-dot"></span></label>
                            <div class="file-input-wrapper">
                                <label for="productImage" class="file-input-label">
                                    <i class="bi bi-cloud-arrow-up"></i> Click hoặc kéo thả ảnh vào đây (JPG, PNG, WebP - Tối đa 5MB)
                                </label>
                                <input type="file" id="productImage" name="productImage" accept=".jpg,.jpeg,.png,.gif,.webp" required>
                                <div id="imagePreview"></div>
                            </div>
                        </div>

                        <div class="col-12">
                            <label class="form-label small fw-semibold text-secondary">Mô tả chi tiết sản phẩm</label>
                            <textarea class="form-control form-control-premium" name="description" rows="4" placeholder="Nhập thông tin mô tả chi tiết về sản phẩm tại đây..."></textarea>
                        </div>
                    </div>
                </div>
                
                <div class="modal-footer px-4 py-3 bg-light border-top-0 d-flex justify-content-end gap-2">
                    <button type="button" class="btn btn-light rounded-pill px-4 fw-medium text-secondary border" data-bs-dismiss="modal">Hủy bỏ</button>
                    <button type="submit" class="btn btn-premium-gold px-4">Thêm mới sản phẩm</button>
                </div>
            </form>
        </div>
    </div>
</div>

<div class="modal fade" id="editProductModal" tabindex="-1" aria-labelledby="editProductModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-lg">
        <div class="modal-content modal-content-premium">
            <div class="modal-header modal-header-premium py-3">
                <h5 class="modal-title fw-bold" id="editProductModalLabel"><i class="bi bi-pencil-square me-2"></i>Sửa thông tin sản phẩm</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            
            <form action="admin-product" method="POST" enctype="multipart/form-data">
                <input type="hidden" name="action" value="update">
                <input type="hidden" name="productId" id="editProductId">
                
                <div class="modal-body p-4">
                    <div class="row g-3">
                        <div class="col-md-6">
                            <label class="form-label small fw-semibold text-secondary">Tên sản phẩm<span class="req-dot"></span></label>
                            <input type="text" class="form-control form-control-premium" name="productName" id="editProductName" required>
                        </div>
                        
                        <div class="col-md-6">
                            <label class="form-label small fw-semibold text-secondary">Danh mục phân loại<span class="req-dot"></span></label>
                            <select class="form-select form-control-premium" name="categoryId" id="editProductCategory" required>
                                <c:forEach var="c" items="${categories}">
                                    <option value="${c.categoryId}">${c.categoryName}</option>
                                </c:forEach>
                            </select>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label small fw-semibold text-secondary">Giá bán (VNĐ)<span class="req-dot"></span></label>
                            <input type="number" class="form-control form-control-premium" name="price" id="editProductPrice" min="0" required>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label small fw-semibold text-secondary">Số lượng tồn kho<span class="req-dot"></span></label>
                            <input type="number" class="form-control form-control-premium" name="quantity" id="editProductQuantity" min="0" required>
                        </div>

                        <div class="col-12">
                            <label class="form-label small fw-semibold text-secondary">Ảnh sản phẩm</label>
                            <input type="file" class="form-control form-control-premium" name="productImage" id="editProductImageFile" accept=".jpg,.jpeg,.png,.gif,.webp">
                            <input type="hidden" name="existingImageUrl" id="editExistingImageUrl">
                            <div class="form-text text-muted">Để giữ ảnh cũ, không chọn file mới.</div>
                        </div>

                        <div class="col-12">
                            <label class="form-label small fw-semibold text-secondary">Mô tả sản phẩm</label>
                            <textarea class="form-control form-control-premium" name="description" id="editProductDescription" rows="4"></textarea>
                        </div>
                    </div>
                </div>
                
                <div class="modal-footer px-4 py-3 bg-light border-top-0 d-flex justify-content-end gap-2">
                    <button type="button" class="btn btn-light rounded-pill px-4 fw-medium text-secondary border" data-bs-dismiss="modal">Hủy bỏ</button>
                    <button type="submit" class="btn btn-navy-solid px-4 py-2">Lưu thay đổi</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
    function openEditModal(id, name, desc, price, qty, img, catId) {
        document.getElementById('editProductId').value = id;
        document.getElementById('editProductName').value = name;
        document.getElementById('editProductDescription').value = desc;
        document.getElementById('editProductPrice').value = price;
        document.getElementById('editProductQuantity').value = qty;
        document.getElementById('editExistingImageUrl').value = img;
        document.getElementById('editProductCategory').value = catId;
        
        var modal = new bootstrap.Modal(document.getElementById('editProductModal'));
        modal.show();
    }
    
    // Handle image preview
    document.getElementById('productImage').addEventListener('change', function(e) {
        const file = e.target.files[0];
        if (file) {
            const reader = new FileReader();
            reader.onload = function(event) {
                const preview = document.getElementById('imagePreview');
                preview.innerHTML = '<img src="' + event.target.result + '" class="file-input-preview" alt="preview">';
            };
            reader.readAsDataURL(file);
        }
    });
    
    // Drag and drop functionality
    const fileInput = document.getElementById('productImage');
    const fileLabel = document.querySelector('.file-input-label');
    
    if (fileLabel) {
        fileLabel.addEventListener('dragover', function(e) {
            e.preventDefault();
            fileLabel.style.backgroundColor = '#fbf4dd';
            fileLabel.style.borderColor = '#d4af37';
        });
        
        fileLabel.addEventListener('dragleave', function() {
            fileLabel.style.backgroundColor = '';
            fileLabel.style.borderColor = '';
        });
        
        fileLabel.addEventListener('drop', function(e) {
            e.preventDefault();
            const files = e.dataTransfer.files;
            if (files.length > 0) {
                fileInput.files = files;
                const event = new Event('change', { bubbles: true });
                fileInput.dispatchEvent(event);
            }
            fileLabel.style.backgroundColor = '';
            fileLabel.style.borderColor = '';
        });
    }
    
    function confirmDelete(event, itemName) {
        if (!confirm('Bạn có chắc chắn muốn xóa ' + itemName + ' này không?')) {
            event.preventDefault();
        }
    }
</script>

<jsp:include page="footer.jsp" />