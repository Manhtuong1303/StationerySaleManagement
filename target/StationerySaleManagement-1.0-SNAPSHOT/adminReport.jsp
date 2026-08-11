<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core" %>
<%@taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<jsp:include page="header.jsp" />

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<style>
    .report-table th {
        font-size: 0.72rem;
        text-transform: uppercase;
        letter-spacing: 0.6px;
        font-weight: 700;
        color: #9a8f73;
        background-color: transparent;
        border: none;
        border-bottom: 2px solid #f0ead9;
    }
    .report-table td {
        padding: 0.75rem 0.5rem;
        border-bottom: 1px solid #f2eee3;
    }
    .status-item {
        padding: 8px 12px;
        border-radius: 10px;
        background-color: #fbfaf4;
        margin-bottom: 8px;
        display: flex;
        justify-content: space-between;
        align-items: center;
    }
    .product-thumb {
        width: 44px;
        height: 44px;
        object-fit: cover;
        border-radius: 8px;
        box-shadow: 0 2px 6px rgba(0,0,0,0.05);
    }
</style>

<div class="container my-5">
    <div class="admin-page-header">
        <div>
            <h3 class="page-heading-premium"><i class="bi bi-bar-chart-line"></i>Báo cáo & Thống kê</h3>
            <p class="text-muted small mb-0">Theo dõi doanh thu, trạng thái đơn hàng và hiệu suất bán hàng.</p>
        </div>
        <a href="admin-dashboard" class="btn btn-outline-navy rounded-pill px-4 fw-medium small shadow-sm">
            <i class="bi bi-arrow-left me-1"></i> Quay lại Dashboard
        </a>
    </div>

    <div class="row g-4 mb-4">
        <div class="col-md-4">
            <div class="admin-stat-tile" style="display: block;">
                <div class="d-flex align-items-center justify-content-between mb-3">
                    <span class="stat-label mb-0">Tổng số đơn hàng</span>
                    <div class="stat-icon stat-icon-sapphire" style="width: 48px; height: 48px; font-size: 1.2rem;"><i class="bi bi-bag-check-fill"></i></div>
                </div>
                <h2 class="stat-value mb-0">${totalOrders}</h2>
                <span class="text-muted small mt-2 d-block"><i class="bi bi-arrow-up-short text-success"></i> Phát sinh trong hệ thống</span>
            </div>
        </div>

        <div class="col-md-4">
            <div class="admin-stat-tile" style="display: block;">
                <div class="d-flex align-items-center justify-content-between mb-3">
                    <span class="stat-label mb-0">Doanh thu thực tế (Completed)</span>
                    <div class="stat-icon stat-icon-gold" style="width: 48px; height: 48px; font-size: 1.2rem;"><i class="bi bi-currency-dollar"></i></div>
                </div>
                <h2 class="stat-value mb-0" style="color: var(--gold-600);"><fmt:formatNumber value="${totalRevenue}" type="currency" currencySymbol="đ" maxFractionDigits="0"/></h2>
                <span class="text-muted small mt-2 d-block"><i class="bi bi-shield-check text-success"></i> Đã hoàn thành đối soát</span>
            </div>
        </div>

        <div class="col-md-4">
            <div class="admin-stat-tile" style="display: block; max-height: 142px; overflow-y: auto;">
                <div class="d-flex align-items-center justify-content-between mb-2">
                    <span class="stat-label mb-0">Trạng thái đơn hàng</span>
                    <div class="stat-icon stat-icon-navy" style="width: 48px; height: 48px; font-size: 1.2rem;"><i class="bi bi-pie-chart-fill"></i></div>
                </div>
                <div class="row g-1">
                    <c:forEach var="entry" items="${ordersByStatus}">
                        <div class="col-6">
                            <div class="small text-truncate" title="${entry.key}"><span class="badge bg-light text-dark border me-1">${entry.value}</span> ${entry.key}</div>
                        </div>
                    </c:forEach>
                </div>
            </div>
        </div>
    </div>

    <div class="row g-4">
        <div class="col-lg-7">
            <div class="card-premium-surface p-4 h-100">
                <h5 class="section-title-premium"><i class="bi bi-graph-up"></i>Doanh thu gần 12 tháng</h5>

                <div class="mb-4" style="position: relative; height:240px; width:100%">
                    <canvas id="revenueChart"></canvas>
                </div>

                <div class="table-responsive" style="max-height: 200px; overflow-y: auto;">
                    <table class="table report-table align-middle mb-0">
                        <thead>
                            <tr>
                                <th class="ps-3">Tháng</th>
                                <th class="text-end pe-3">Doanh thu</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="entry" items="${monthlyRevenue}">
                                <tr>
                                    <td class="ps-3 fw-medium text-dark">Tháng ${entry.key}</td>
                                    <td class="text-end pe-3 fw-bold text-gold-premium">
                                        <fmt:formatNumber value="${entry.value}" type="currency" currencySymbol="đ" maxFractionDigits="0"/>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <div class="col-lg-5">
            <div class="card-premium-surface p-4 h-100">
                <h5 class="section-title-premium"><i class="bi bi-trophy"></i>Top sản phẩm bán chạy</h5>
                <div class="table-responsive">
                    <table class="table report-table align-middle mb-0">
                        <thead>
                            <tr>
                                <th class="ps-2">Thông tin sản phẩm</th>
                                <th class="text-end pe-2">Hình ảnh</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:if test="${not empty topProducts}">
                                <c:forEach var="p" items="${topProducts}">
                                    <tr>
                                        <td class="ps-2">
                                            <div class="fw-bold text-dark text-truncate" style="max-width: 220px;">${p.productName}</div>
                                            <small class="text-muted">Sản phẩm thịnh hành</small>
                                        </td>
                                        <td class="text-end pe-2">
                                            <img src="${pageContext.request.contextPath}/images/${p.imageUrl}" alt="${p.productName}" class="product-thumb border" onerror="this.src='https://placehold.co/48x48?text=SP'">
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:if>
                            <c:if test="${empty topProducts}">
                                <tr>
                                    <td colspan="2" class="text-center py-5 text-muted">
                                        <i class="bi bi-inbox fs-3 d-block mb-2"></i>
                                        Chưa có dữ liệu thống kê sản phẩm.
                                    </td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    document.addEventListener("DOMContentLoaded", function () {
        // Mảng chứa labels (tháng) và data (doanh thu) lấy từ JSTL động
        const labels = [];
        const dataValues = [];

        <c:forEach var="entry" items="${monthlyRevenue}">
            labels.push("Tháng ${entry.key}");
            dataValues.push(${entry.value});
        </c:forEach>

        // Đảo ngược mảng nếu dữ liệu SQL trả về từ tháng cũ đến tháng mới để biểu đồ chạy đúng dòng thời gian
        const ctx = document.getElementById('revenueChart').getContext('2d');
        
        // Tạo gradient background mượt cho biểu đồ đường (tông vàng gold đồng bộ hệ thống)
        const revenueGradient = ctx.createLinearGradient(0, 0, 0, 240);
        revenueGradient.addColorStop(0, 'rgba(212, 175, 55, 0.35)');
        revenueGradient.addColorStop(1, 'rgba(212, 175, 55, 0.0)');

        new Chart(ctx, {
            type: 'line',
            data: {
                labels: labels,
                datasets: [{
                    label: 'Doanh thu (đ)',
                    data: dataValues,
                    borderColor: '#b8952e',
                    borderWidth: 3,
                    backgroundColor: revenueGradient,
                    fill: true,
                    tension: 0.35,
                    pointBackgroundColor: '#0d1b2a',
                    pointHoverRadius: 7
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: { display: false }
                },
                scales: {
                    y: {
                        grid: { color: '#f1f3f5' },
                        ticks: {
                            callback: function(value) {
                                if (value >= 1000000) return (value / 1000000) + 'M';
                                if (value >= 1000) return (value / 1000) + 'K';
                                return value;
                            },
                            font: { size: 11 }
                        }
                    },
                    x: {
                        grid: { display: false },
                        ticks: { font: { size: 11 } }
                    }
                }
            }
        });
    });
</script>

<jsp:include page="footer.jsp" />