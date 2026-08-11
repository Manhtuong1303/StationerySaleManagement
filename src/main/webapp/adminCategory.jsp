<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="header.jsp" />

<div class="container my-5">
    <div class="admin-page-header">
        <div>
            <h3 class="page-heading-premium"><i class="bi bi-tags-fill"></i>Quản lý danh mục</h3>
            <p class="text-muted small mb-0">Xem, thêm mới, sửa đổi hoặc xóa các danh mục sản phẩm của hệ thống.</p>
        </div>
        <button class="btn btn-premium-gold px-4 align-self-start align-self-md-auto" style="padding-top: 0.7rem; padding-bottom: 0.7rem;" data-bs-toggle="modal" data-bs-target="#addCategoryModal">
            <i class="bi bi-plus-lg me-1"></i>Thêm danh mục mới
        </button>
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

    <div class="row">
        <div class="col-lg-9 mx-auto">
            <div class="card-premium-surface p-4 table-responsive">
                <table class="table table-admin align-middle mb-0">
                    <thead>
                        <tr>
                            <th scope="col" class="ps-3" style="width: 120px;">Mã ID</th>
                            <th scope="col">Tên danh mục</th>
                            <th scope="col" class="text-center" style="width: 180px;">Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="c" items="${categories}">
                            <tr>
                                <td class="py-3 ps-3"><span class="badge bg-light text-dark border px-2 py-1.5 fw-semibold font-monospace">#${c.categoryId}</span></td>
                                <td class="py-3"><span class="fw-semibold text-dark fs-6">${c.categoryName}</span></td>
                                <td class="py-3 text-center">
                                    <div class="d-flex justify-content-center gap-2">
                                        <button type="button" class="btn btn-sm btn-outline-navy rounded-3 px-2 py-1.5" title="Sửa tên"
                                                onclick="openEditModal(${c.categoryId}, '${c.categoryName}');">
                                            <i class="bi bi-pencil-square me-1"></i>Sửa
                                        </button>
                                        <form action="admin-category" method="POST" onsubmit="confirmDelete(event, 'danh mục');" class="mb-0">
                                            <input type="hidden" name="categoryId" value="${c.categoryId}">
                                            <input type="hidden" name="action" value="delete">
                                            <button type="submit" class="btn btn-sm btn-outline-danger rounded-3 px-2 py-1.5" title="Xóa danh mục">
                                                <i class="bi bi-trash3 me-1"></i>Xóa
                                            </button>
                                        </form>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty categories}">
                            <tr>
                                <td colspan="3" class="text-center py-5 text-muted">
                                    <i class="bi bi-folder-x fs-1 d-block mb-2 text-black-50"></i>
                                    Chưa có danh mục nào được tạo.
                                </td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<div class="modal fade" id="addCategoryModal" tabindex="-1" aria-labelledby="addCategoryModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content modal-content-premium">
            <div class="modal-header modal-header-premium py-3">
                <h5 class="modal-title fw-bold" id="addCategoryModalLabel"><i class="bi bi-plus-circle-fill me-2"></i>Thêm danh mục mới</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>

            <form action="admin-category" method="POST">
                <input type="hidden" name="action" value="create">
                <div class="modal-body p-4">
                    <div class="mb-2">
                        <label class="form-label small fw-semibold text-secondary">Tên danh mục<span class="req-dot"></span></label>
                        <input type="text" class="form-control form-control-premium form-control-lg fs-6" name="categoryName" required placeholder="Ví dụ: Sách Văn Học, Dụng Cụ Học Tập...">
                    </div>
                </div>

                <div class="modal-footer px-4 py-3 bg-light border-0">
                    <button type="button" class="btn btn-light border rounded-pill px-4" data-bs-dismiss="modal">Hủy bỏ</button>
                    <button type="submit" class="btn btn-premium-gold px-4">Thêm mới</button>
                </div>
            </form>
        </div>
    </div>
</div>

<div class="modal fade" id="editCategoryModal" tabindex="-1" aria-labelledby="editCategoryModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content modal-content-premium">
            <div class="modal-header modal-header-premium py-3">
                <h5 class="modal-title fw-bold" id="editCategoryModalLabel"><i class="bi bi-pencil-square me-2"></i>Chỉnh sửa danh mục</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>

            <form action="admin-category" method="POST">
                <input type="hidden" name="action" value="update">
                <input type="hidden" name="categoryId" id="editCategoryId">

                <div class="modal-body p-4">
                    <div class="mb-2">
                        <label class="form-label small fw-semibold text-secondary">Tên danh mục mới<span class="req-dot"></span></label>
                        <input type="text" class="form-control form-control-premium form-control-lg fs-6" name="categoryName" id="editCategoryName" required>
                    </div>
                </div>

                <div class="modal-footer px-4 py-3 bg-light border-0">
                    <button type="button" class="btn btn-light border rounded-pill px-4" data-bs-dismiss="modal">Hủy bỏ</button>
                    <button type="submit" class="btn btn-navy-solid px-4 py-2">Lưu thay đổi</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
    function openEditModal(id, name) {
        document.getElementById('editCategoryId').value = id;
        document.getElementById('editCategoryName').value = name;
        
        var modal = new bootstrap.Modal(document.getElementById('editCategoryModal'));
        modal.show();
    }
</script>

<jsp:include page="footer.jsp" />