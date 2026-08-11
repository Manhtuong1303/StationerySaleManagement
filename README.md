# StationerySaleManagement

Java Jakarta EE web application for stationery and book sales.

## Tính năng chính
- Đăng ký / đăng nhập người dùng
- Quản lý giỏ hàng và thanh toán
- Quản lý đơn hàng và lịch sử mua hàng
- Trang quản trị: sản phẩm, danh mục, đơn hàng
- Hệ thống đánh giá sản phẩm
- Danh sách yêu thích (wishlist) mới được bổ sung

## Cấu trúc dữ liệu
- Tệp dữ liệu SQL: `database/db.sql`
- Sử dụng SQL Server với JDBC

## Thiết lập nhanh
1. Tạo cơ sở dữ liệu bằng `database/db.sql`.
2. Cập nhật cấu hình kết nối trong `src/main/java/dao/DBContext.java`:
   - HOSTNAME
   - PORT
   - DBNAME
   - USERNAME
   - PASSWORD
3. Biên dịch và đóng gói WAR bằng Maven:

```powershell
cd c:\StationerySaleManagement
mvn clean package
```

4. Triển khai file WAR từ `target/StationerySaleManagement-1.0-SNAPSHOT.war` vào Apache Tomcat hoặc máy chủ Jakarta EE.

## URLs chính
- `home` - Trang chủ
- `products` - Danh sách sản phẩm
- `product-detail?id={id}` - Chi tiết sản phẩm
- `cart` - Giỏ hàng
- `checkout` - Thanh toán
- `orders` - Lịch sử đơn hàng
- `wishlist` - Danh sách yêu thích
- `profile` - Hồ sơ cá nhân
- `admin-dashboard` - Bảng điều khiển admin
- `admin-product` - Quản lý sản phẩm
- `admin-category` - Quản lý danh mục
- `admin-order` - Quản lý đơn hàng

## Ghi chú
- Cần cài đặt `mvn` và `Java 11`.
- Đảm bảo Tomcat hỗ trợ Jakarta EE 10 hoặc tương thích.
