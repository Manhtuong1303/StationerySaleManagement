![alt text](image.png)# 📸 Hướng Dẫn Thêm Ảnh Cho Dự Án

## 1. Cấu Trúc Thư Mục Ảnh

```
src/main/webapp/images/
├── products/          # Ảnh sản phẩm (tối đa 5MB/ảnh)
│   ├── pen_tl.jpg
│   ├── notebook_haitien.jpg
│   ├── notebook_campus.jpg
│   ├── ruler_deli.jpg
│   ├── highlighter_stabilo.jpg
│   ├── note_3m.jpg
│   ├── book_sgk12.jpg
│   ├── book_macro.jpg
│   ├── book_java.jpg
│   ├── book_dsa.jpg
│   ├── book_chinese1.jpg
│   ├── book_sodo.jpg
│   ├── book_alchemist.jpg
│   └── book_dacnhantam.jpg
│
└── categories/        # Ảnh loại sản phẩm
    ├── notebook.jpg
    ├── ruler.jpg
    ├── highlighter.jpg
    ├── sticky-notes.jpg
    ├── textbook.jpg
    ├── language-book.jpg
    └── business-book.jpg
```

## 2. Cách Thêm Ảnh Sản Phẩm

### Phương Pháp 1: Upload Qua Admin Dashboard (Khuyến nghị)
1. Đăng nhập với tài khoản Admin
2. Vào **Admin Dashboard** → **Quản lý sản phẩm**
3. Nhấn **"Thêm sản phẩm mới"**
4. Điền đầy đủ thông tin: tên, giá, số lượng, mô tả
5. **Kéo thả ảnh** vào vùng upload (hoặc click chọn file)
6. Xem preview ảnh
7. Nhấn **"Thêm mới sản phẩm"**
8. Ảnh tự động lưu vào `images/products/` với tên duy nhất

### Phương Pháp 2: Tải Ảnh Thủ Công
1. Tìm ảnh sản phẩm (JPG, PNG, GIF, WebP)
2. Copy file vào: `src/main/webapp/images/products/`
3. Cập nhật tên ảnh trong cơ sở dữ liệu (nếu cần)

## 3. Thêm Ảnh Loại Sản Phẩm

1. Tìm ảnh loại sản phẩm (category)
2. Tên ảnh phải khớp với dữ liệu trong database:
   - `notebook.jpg` → Vở & Sổ
   - `ruler.jpg` → Thước kẻ
   - `highlighter.jpg` → Bút dạ quang
   - `sticky-notes.jpg` → Giấy ghi chú
   - `textbook.jpg` → Sách Đại học
   - `language-book.jpg` → Sách Ngoại ngữ
   - `business-book.jpg` → Sách Kinh doanh
3. Copy vào: `src/main/webapp/images/categories/`

## 4. Yêu Cầu Kỹ Thuật

- **Định dạng**: JPG, PNG, GIF, WebP
- **Kích thước**:
  - Ảnh sản phẩm: tối thiểu 240x240px
  - Ảnh loại: tối thiểu 180x180px
- **Kích thước file**: Tối đa 5MB/ảnh
- **Encoding**: UTF-8 (nếu tên chứa tiếng Việt)

## 5. Kiểm Tra Ảnh Hiển Thị

### Trang Chủ
- Truy cập `http://localhost:8080/StationerySaleManagement/`
- Xem danh sách sản phẩm với ảnh

### Trang Chi Tiết Sản Phẩm
- Click vào sản phẩm bất kỳ
- Xem ảnh lớn ở cột trái

### Admin Dashboard
- Vào quản lý sản phẩm
- Xem ảnh thumbnail 54x54px

## 6. Xử Lý Lỗi Ảnh Không Hiển Thị

Nếu ảnh không hiển thị:
1. **Kiểm tra đường dẫn**: 
   - Phải là `/images/products/filename.jpg`
   - Không phải `/web/images/products/`

2. **Kiểm tra tên file**:
   - Phải khớp chính xác (case-sensitive trên Linux)
   - Ví dụ: `Notebook.jpg` ≠ `notebook.jpg`

3. **Kiểm tra quyền file**:
   - File phải có quyền đọc

4. **Xem nguồn**:
   - Right-click → Inspect Element
   - Kiểm tra tag `<img src="...">`
   - Thử mở URL trực tiếp trong trình duyệt

5. **Sử dụng placeholder**:
   - Nếu ảnh không tìm thấy, hệ thống sẽ hiển thị:
   - `https://via.placeholder.com/240x240?text=TenSanPham`

## 7. Cập Nhật Ảnh Sản Phẩm

1. Vào Admin Dashboard
2. Tìm sản phẩm muốn sửa
3. Nhấn nút **Sửa** (biểu tượng bút chì)
4. Ảnh hiện tại sẽ hiển thị
5. Có thể giữ ảnh cũ hoặc upload ảnh mới
6. Nhấn **"Lưu thay đổi"**

## 8. Xóa Ảnh Sản Phẩm

Khi xóa sản phẩm:
- Ảnh sản phẩm **vẫn còn** trong thư mục `images/products/`
- Bạn có thể xóa file thủ công nếu không cần

---

## 📝 Ghi Chú

- **Placeholder hình ảnh**: Tất cả các file ảnh hiện tại là placeholder (trống)
- **Thay thế ảnh**: Chỉ cần copy file mới cùng tên vào thư mục
- **Tự động làm mới**: Thay đổi ảnh sẽ có hiệu lực ngay (có thể cần clear cache browser)

---

**Được tạo:** July 2, 2026
**Phiên bản:** 1.0
