<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core" %>

</main>

    <footer class="bg-dark text-white pt-5 pb-4 border-top mt-auto">
        <div class="container text-center text-md-start">
            <div class="row text-center text-md-start">
                
                <div class="col-md-3 col-lg-3 col-xl-3 mx-auto mt-3">
                    <h5 class="text-uppercase mb-4 font-weight-bold text-warning fw-bold">
                        <i class="bi bi-book-half me-2"></i>StationerySale
                    </h5>
                    <p class="text-white-50 small">
                        A leading system supplying premium books and stationery designed for students, educators, and office professionals.
                    </p>
                    <p class="text-white-50 small">
                        Bringing knowledge and convenience into every corner of your daily life.
                    </p>
                </div>
                
                <div class="col-md-2 col-lg-2 col-xl-2 mx-auto mt-3">
                    <h6 class="text-uppercase mb-4 font-weight-bold text-warning fw-bold">For You</h6>
                    <ul class="list-unstyled">
                        <li class="mb-2"><a href="products?query=Học+sinh" class="text-white-50 text-decoration-none small hover-warning transition-all">K-12 Students</a></li>
                        <li class="mb-2"><a href="products?query=Đại+học" class="text-white-50 text-decoration-none small hover-warning transition-all">University Students</a></li>
                        <li class="mb-2"><a href="products?query=Giáo+trình" class="text-white-50 text-decoration-none small hover-warning transition-all">Teachers & Lecturers</a></li>
                        <li class="mb-2"><a href="products?query=Văn+phòng" class="text-white-50 text-decoration-none small hover-warning transition-all">Office Staff</a></li>
                    </ul>
                </div>
                
                <div class="col-md-3 col-lg-2 col-xl-2 mx-auto mt-3">
                    <h6 class="text-uppercase mb-4 font-weight-bold text-warning fw-bold">Featured Categories</h6>
                    <ul class="list-unstyled">
                        <li class="mb-2"><a href="products?categoryId=1" class="text-white-50 text-decoration-none small hover-warning transition-all">Writing Instruments</a></li>
                        <li class="mb-2"><a href="products?categoryId=2" class="text-white-50 text-decoration-none small hover-warning transition-all">Notebooks & Journals</a></li>
                        <li class="mb-2"><a href="products?categoryId=9" class="text-white-50 text-decoration-none small hover-warning transition-all">IT Specialist Books</a></li>
                        <li class="mb-2"><a href="products?categoryId=11" class="text-white-50 text-decoration-none small hover-warning transition-all">Literature & Novels</a></li>
                    </ul>
                </div>
                
                <div class="col-md-4 col-lg-3 col-xl-3 mx-auto mt-3 text-white-50 small">
                    <h6 class="text-uppercase mb-4 font-weight-bold text-warning fw-bold">Contact</h6>
                    <p><i class="bi bi-geo-alt-fill me-2 text-warning"></i> Dao Tan, Dien Ban Dong, Da Nang</p>
                    <p><i class="bi bi-envelope-fill me-2 text-warning"></i> support@stationerysale.vn</p>
                    <p><i class="bi bi-telephone-fill me-2 text-warning"></i> +84 336 018 902</p>
                    <p><i class="bi bi-clock-fill me-2 text-warning"></i> Mon - Sun / 8:00 AM - 10:00 PM</p>
                </div>
                
            </div>
            
            <hr class="mb-4 mt-4 border-secondary">
            
            <div class="row align-items-center">
                <div class="col-md-7 col-lg-8 text-center text-md-start">
                    <p class="small text-white-50 mb-0">
                        &copy; 2026 StationerySale. Modern and minimalist design inspiring study and work productivity.
                    </p>
                </div>
                <div class="col-md-5 col-lg-4 text-center text-md-end mt-2 mt-md-0">
                    <a href="#" class="btn btn-outline-light btn-sm rounded-circle me-2 social-icon"><i class="bi bi-facebook"></i></a>
                    <a href="#" class="btn btn-outline-light btn-sm rounded-circle me-2 social-icon"><i class="bi bi-images"></i></a>
                    <a href="#" class="btn btn-outline-light btn-sm rounded-circle social-icon"><i class="bi bi-twitter-x"></i></a>
                </div>
            </div>
        </div>
    </footer>

    <style>
        .hover-warning:hover {
            color: #ffc107 !important;
            padding-left: 5px;
        }
        .transition-all {
            transition: all 0.25s ease-in-out;
        }
        .social-icon {
            width: 32px;
            height: 32px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            padding: 0;
            transition: transform 0.2s ease, background-color 0.2s ease, border-color 0.2s ease;
        }
        .social-icon:hover {
            background-color: #d4af37 !important;
            color: #0d1b2a !important;
            border-color: #d4af37 !important;
            transform: translateY(-3px);
        }
    </style>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="${pageContext.request.contextPath}/web/js/main.js?v=3"></script>
</body>
</html>