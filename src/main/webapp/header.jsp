<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core" %>
<%@taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Stationery & Books Shop</title>
    <!-- Apply saved theme before first paint to avoid a light/dark flash -->
    <script>
        (function () {
            var saved = localStorage.getItem('theme');
            var theme = saved === 'dark' ? 'dark' : 'light';
            document.documentElement.setAttribute('data-bs-theme', theme);
        })();
    </script>
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&family=Playfair+Display:ital,wght@0,600;1,600;1,700&display=swap" rel="stylesheet">
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
    <!-- Custom CSS -->
    <link href="${pageContext.request.contextPath}/web/css/style.css?v=3" rel="stylesheet">
    <!-- Premium Theme -->
    <link href="${pageContext.request.contextPath}/web/css/premium-theme.css?v=3" rel="stylesheet">

    <style>
        body {
            font-family: 'Inter', sans-serif;
        }
        .dropdown-menu {
            animation: fadeIn 0.2s ease-out;
        }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body class="d-flex flex-column min-vh-100">
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg sticky-top premium-navbar py-3">
        <div class="container">
            <!-- Brand Logo -->
            <a class="navbar-brand d-flex align-items-center premium-brand" href="home">
                <i class="bi bi-book-half me-2 brand-accent"></i>
                <span class="brand-mark">Stationery</span><span class="brand-accent">Sale</span>
            </a>

            <button class="navbar-toggler border-0 shadow-none" type="button" data-bs-toggle="collapse" data-bs-target="#navbarContent" aria-controls="navbarContent" aria-expanded="false" aria-label="Toggle navigation" style="filter: invert(1);">
                <span class="navbar-toggler-icon"></span>
            </button>

            <div class="collapse navbar-collapse" id="navbarContent">
                <!-- Search Bar -->
                <form class="premium-search-form d-flex mx-auto col-lg-5 my-3 my-lg-0 position-relative" action="products" method="GET">
                    <input class="form-control premium-search-input rounded-pill pe-5 ps-4 py-2" type="search" placeholder="Tìm kiếm sách, bút, dụng cụ học tập..." aria-label="Search" name="query" value="${query}">
                    <button class="btn premium-search-btn rounded-pill position-absolute end-0 top-0 bottom-0 px-4 d-flex align-items-center" type="submit">
                        <i class="bi bi-search"></i>
                    </button>
                </form>

                <ul class="navbar-nav ms-auto align-items-lg-center gap-2">
                    <li class="nav-item">
                        <a class="nav-link premium-nav-link px-3 fw-medium" href="home">Trang chủ</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link premium-nav-link px-3 fw-medium" href="products">Sản phẩm</a>
                    </li>

                    <!-- Light / Dark mode toggle -->
                    <li class="nav-item mx-lg-1">
                        <button type="button" class="nav-link d-inline-flex align-items-center icon-glass-btn" id="themeToggleBtn" onclick="toggleTheme()" data-tooltip="Chế độ sáng / tối">
                            <i class="bi bi-moon-stars fs-5" id="themeToggleIcon"></i>
                        </button>
                    </li>

                    <!-- Cart Icon with Badge -->
                    <li class="nav-item mx-lg-1">
                        <a class="nav-link position-relative d-inline-flex align-items-center icon-glass-btn" href="cart" data-tooltip="Giỏ hàng">
                            <i class="bi bi-cart3 fs-5"></i>
                            <c:if test="${not empty sessionScope.cart and sessionScope.cart.totalQuantity > 0}">
                                <span class="badge-count">${sessionScope.cart.totalQuantity}</span>
                            </c:if>
                        </a>
                    </li>

                    <!-- Wishlist Icon with Badge -->
                    <li class="nav-item mx-lg-1 me-lg-3">
                        <a class="nav-link position-relative d-inline-flex align-items-center icon-glass-btn" href="wishlist" data-tooltip="Danh sách yêu thích">
                            <i class="bi bi-heart fs-5"></i>
                            <c:if test="${not empty sessionScope.wishlistCount and sessionScope.wishlistCount > 0}">
                                <span class="badge-count">${sessionScope.wishlistCount}</span>
                            </c:if>
                        </a>
                    </li>

                    <!-- Authentication State -->
                    <c:choose>
                        <c:when test="${not empty sessionScope.account}">
                            <li class="nav-item dropdown">
                                <a class="nav-link dropdown-toggle premium-dropdown-toggle d-flex align-items-center gap-2 fw-medium rounded-pill px-3 py-1.5" href="#" id="userDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                                    <c:choose>
                                        <c:when test="${sessionScope.account.role eq 'Admin'}">
                                            <i class="bi bi-shield-lock-fill text-danger fs-5"></i>
                                            <span class="fw-semibold">Admin Mode</span>
                                        </c:when>
                                        <c:otherwise>
                                            <img src="${pageContext.request.contextPath}/images/${sessionScope.user.avatar}" alt="Avatar" class="rounded-circle border" style="width: 24px; height: 24px; object-fit: cover;" onerror="this.src='https://cdn-icons-png.flaticon.com/512/149/149071.png'">
                                            <span>${sessionScope.user.fullName}</span>
                                        </c:otherwise>
                                    </c:choose>
                                </a>
                                <ul class="dropdown-menu dropdown-menu-end shadow border-0 mt-2 p-2 rounded-3" aria-labelledby="userDropdown">
                                    <c:choose>
                                        <c:when test="${sessionScope.account.role eq 'Admin'}">
                                            <li><a class="dropdown-item py-2 rounded-2 small" href="admin-dashboard"><i class="bi bi-speedometer2 me-2 text-primary"></i>Bảng điều khiển</a></li>
                                            <li><a class="dropdown-item py-2 rounded-2 small" href="admin-product"><i class="bi bi-box me-2 text-primary"></i>Quản lý sản phẩm</a></li>
                                            <li><a class="dropdown-item py-2 rounded-2 small" href="admin-category"><i class="bi bi-tags me-2 text-primary"></i>Quản lý danh mục</a></li>
                                            <li><a class="dropdown-item py-2 rounded-2 small" href="admin-order"><i class="bi bi-receipt me-2 text-primary"></i>Quản lý đơn hàng</a></li>
                                        </c:when>
                                        <c:otherwise>
                                            <li><a class="dropdown-item py-2 rounded-2 small" href="profile"><i class="bi bi-person me-2 text-primary"></i>Hồ sơ cá nhân</a></li>
                                            <li><a class="dropdown-item py-2 rounded-2 small" href="orders"><i class="bi bi-clock-history me-2 text-primary"></i>Lịch sử mua hàng</a></li>
                                            <li><a class="dropdown-item py-2 rounded-2 small" href="wishlist"><i class="bi bi-heart me-2 text-primary"></i>Yêu thích</a></li>
                                        </c:otherwise>
                                    </c:choose>
                                    <li><hr class="dropdown-divider my-1"></li>
                                    <li><a class="dropdown-item py-2 rounded-2 small text-danger" href="logout"><i class="bi bi-box-arrow-right me-2"></i>Đăng xuất</a></li>
                                </ul>
                            </li>
                        </c:when>
                        <c:otherwise>
                            <div class="d-flex gap-2">
                                <li class="nav-item">
                                    <a class="btn btn-nav-outline-gold rounded-pill px-4 btn-sm py-2 fw-medium" href="login">Đăng nhập</a>
                                </li>
                                <li class="nav-item">
                                    <a class="btn btn-nav-gold rounded-pill px-4 btn-sm py-2 fw-medium" href="register">Đăng ký</a>
                                </li>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </ul>
            </div>
        </div>
    </nav>
    <main class="flex-grow-1 py-5 bg-light">