-- Create database
CREATE DATABASE StationerySaleDB;
GO

USE StationerySaleDB;
GO

-- 1. Accounts Table
CREATE TABLE Accounts (
    AccountID INT IDENTITY(1,1) PRIMARY KEY,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Password VARCHAR(255) NOT NULL, -- SHA-256 Hash
    Role VARCHAR(20) NOT NULL, -- 'Admin', 'User'
    Status VARCHAR(20) NOT NULL DEFAULT 'Active', -- 'Active', 'Blocked'
    CreatedDate DATETIME DEFAULT GETDATE()
);

-- 2. Users Table
CREATE TABLE Users (
    UserID INT IDENTITY(1,1) PRIMARY KEY,
    AccountID INT UNIQUE NOT NULL FOREIGN KEY REFERENCES Accounts(AccountID) ON DELETE CASCADE,
    FullName NVARCHAR(150) NOT NULL,
    Phone VARCHAR(15),
    Address NVARCHAR(255),
    Avatar VARCHAR(255) DEFAULT 'default-avatar.png'
);

-- 3. Categories Table
CREATE TABLE Categories (
    CategoryID INT IDENTITY(1,1) PRIMARY KEY,
    CategoryName NVARCHAR(100) UNIQUE NOT NULL,
    CategoryImage VARCHAR(255) DEFAULT 'default-category.jpg'
);

-- 4. Products Table
CREATE TABLE Products (
    ProductID INT IDENTITY(1,1) PRIMARY KEY,
    ProductName NVARCHAR(200) NOT NULL,
    Description NVARCHAR(MAX),
    Price DECIMAL(18,2) NOT NULL,
    Quantity INT NOT NULL DEFAULT 0,
    ImageURL VARCHAR(255),
    CategoryID INT FOREIGN KEY REFERENCES Categories(CategoryID) ON DELETE SET NULL
);

-- 5. Cart Table
CREATE TABLE Cart (
    CartID INT IDENTITY(1,1) PRIMARY KEY,
    AccountID INT UNIQUE NOT NULL FOREIGN KEY REFERENCES Accounts(AccountID) ON DELETE CASCADE
);

-- 6. CartItems Table
CREATE TABLE CartItems (
    CartItemID INT IDENTITY(1,1) PRIMARY KEY,
    CartID INT NOT NULL FOREIGN KEY REFERENCES Cart(CartID) ON DELETE CASCADE,
    ProductID INT NOT NULL FOREIGN KEY REFERENCES Products(ProductID) ON DELETE CASCADE,
    Quantity INT NOT NULL DEFAULT 1,
    CONSTRAINT UC_Cart_Product UNIQUE(CartID, ProductID)
);

-- 7. Orders Table
CREATE TABLE Orders (
    OrderID INT IDENTITY(1,1) PRIMARY KEY,
    AccountID INT NOT NULL FOREIGN KEY REFERENCES Accounts(AccountID) ON DELETE CASCADE,
    OrderDate DATETIME DEFAULT GETDATE(),
    TotalAmount DECIMAL(18,2) NOT NULL,
    Status VARCHAR(50) NOT NULL DEFAULT 'Pending' -- 'Pending', 'Confirmed', 'Shipping', 'Completed', 'Cancelled'
);

-- 8. OrderDetails Table
CREATE TABLE OrderDetails (
    OrderDetailID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT NOT NULL FOREIGN KEY REFERENCES Orders(OrderID) ON DELETE CASCADE,
    ProductID INT NOT NULL FOREIGN KEY REFERENCES Products(ProductID) ON DELETE CASCADE,
    Quantity INT NOT NULL,
    Price DECIMAL(18,2) NOT NULL
);

-- 9. Reviews Table
CREATE TABLE Reviews (
    ReviewID INT IDENTITY(1,1) PRIMARY KEY,
    AccountID INT NOT NULL FOREIGN KEY REFERENCES Accounts(AccountID) ON DELETE CASCADE,
    ProductID INT NOT NULL FOREIGN KEY REFERENCES Products(ProductID) ON DELETE CASCADE,
    Rating INT CHECK (Rating BETWEEN 1 AND 5) NOT NULL,
    Comment NVARCHAR(MAX),
    ReviewDate DATETIME DEFAULT GETDATE()
);

-- 10. Wishlist Table
CREATE TABLE Wishlist (
    WishlistID INT IDENTITY(1,1) PRIMARY KEY,
    AccountID INT NOT NULL FOREIGN KEY REFERENCES Accounts(AccountID) ON DELETE CASCADE,
    ProductID INT NOT NULL FOREIGN KEY REFERENCES Products(ProductID) ON DELETE CASCADE,
    CONSTRAINT UC_Wishlist UNIQUE(AccountID, ProductID)
);
GO

INSERT INTO Categories (CategoryName, CategoryImage) VALUES 
(N'Vở & Sổ', 'categories/notebook.jpg'), 
(N'Thước kẻ', 'categories/ruler.jpg'), 
(N'Bút dạ quang', 'categories/highlighter.jpg'), 
(N'Giấy ghi chú', 'categories/sticky-notes.jpg'), 
(N'Sách Đại học', 'categories/textbook.jpg'), 
(N'Sách Ngoại ngữ', 'categories/language-book.jpg'), 
(N'Sách Kinh doanh', 'categories/business-book.jpg');
GO

INSERT INTO Accounts (Email, Password, Role, Status) VALUES 
('admin@stationery.com', '24078914ba08bd23d8819ee17203e4ee7a5a87ef8740c00a0d4b967117865c40', 'Admin', 'Active'),
('user@stationery.com', 'a665a45920422f9d417e4867efdc4fb8a04a1f3fff1fa07e998e86f7f7a27ae3', 'User', 'Active');
GO

INSERT INTO Users (AccountID, FullName, Phone, Address) VALUES
(1, N'Quản trị viên', '0987654321', N'123 Đường Láng, Hà Nội'),
(2, N'Nguyễn Văn A', '0912345678', N'456 Nguyễn Trãi, TP. Hồ Chí Minh');
GO

INSERT INTO Cart (AccountID) VALUES (1), (2);
GO

INSERT INTO Products (ProductName, Description, Price, Quantity, ImageUrl, CategoryID) VALUES
(N'Bút bi Thiên Long 0.5mm', N'Bút bi viết trơn, mực đậm, phù hợp cho học sinh và văn phòng.', 5000, 200, 'products/pen_tl.jpg', 1),
(N'Sổ tay lò xo Hải Tiến A5', N'Sổ ghi chép 200 trang, giấy chất lượng cao chống nhòe.', 18000, 120, 'products/notebook_haitien.jpg', 1),
(N'Vở kẻ ngang Campus 80 trang', N'Vở Campus giấy trắng tự nhiên, dòng kẻ rõ nét.', 10000, 300, 'products/notebook_campus.jpg', 1),
(N'Thước sắt Deli 30cm', N'Thước đo độ bền cao, số vạch khắc laser không mờ.', 15000, 80, 'products/ruler_deli.jpg', 2),
(N'Bút dạ quang Pastel Stabilo Swing Cool', N'Thiết kế dẹt, màu pastel dịu mắt không làm lóa chữ.', 22000, 100, 'products/highlighter_stabilo.jpg', 3),
(N'Giấy Note 3M Post-it 3x3', N'Giấy ghi chú độ bám dính tốt, tháo dán dễ dàng.', 15000, 180, 'products/note_3m.jpg', 4),
(N'Bộ Sách Giáo Khoa Lớp 12', N'Trọn bộ sách giáo khoa chuẩn chương trình GDPT mới.', 180000, 40, 'products/book_sgk12.jpg', 5),
(N'Giáo trình Kinh tế Vĩ mô', N'Giáo trình giảng dạy tại các trường Đại học khối ngành Kinh tế.', 75000, 60, 'products/book_macro.jpg', 5),
(N'Lập trình hướng đối tượng với Java', N'Sách hướng dẫn lập trình OOP căn bản đến nâng cao bằng ngôn ngữ Java.', 120000, 45, 'products/book_java.jpg', 5),
(N'Cấu trúc dữ liệu và Giải thuật', N'Kiến thức nền tảng vững chắc dành cho kỹ sư phần mềm.', 145000, 35, 'products/book_dsa.jpg', 5),
(N'Giáo trình Hán ngữ Tập 1', N'Giáo trình nhập môn tiếng Trung cho người mới bắt đầu.', 89000, 70, 'products/book_chinese1.jpg', 6),
(N'Số Đỏ - Vũ Trọng Phụng', N'Tiểu thuyết trào phúng kinh điển của văn học Việt Nam.', 68000, 55, 'products/book_sodo.jpg', 6),
(N'Nhà Giả Kim - Paulo Coelho', N'Cuốn sách bán chạy nhất thế giới về hành trình đi tìm giấc mơ.', 79000, 90, 'products/book_alchemist.jpg', 6),
(N'Đắc Nhân Tâm', N'Nghệ thuật giao tiếp ứng xử đỉnh cao thu phục lòng người.', 86000, 110, 'products/book_dacnhantam.jpg', 7);
GO

INSERT INTO Wishlist (AccountID, ProductID) VALUES
(2, 1),
(2, 4);
GO

-- 11. Vouchers Table (mã giảm giá)
CREATE TABLE Vouchers (
    VoucherID INT IDENTITY(1,1) PRIMARY KEY,
    Code VARCHAR(50) UNIQUE NOT NULL,
    DiscountType VARCHAR(20) NOT NULL, -- 'Percent' or 'Fixed'
    DiscountValue DECIMAL(18,2) NOT NULL,
    MinOrderAmount DECIMAL(18,2) NOT NULL DEFAULT 0,
    MaxDiscountAmount DECIMAL(18,2) NULL, -- cap applied when DiscountType = 'Percent'; NULL = no cap
    ExpiryDate DATETIME NULL, -- NULL = never expires
    IsActive BIT NOT NULL DEFAULT 1
);
GO

-- Track which voucher (if any) was applied to an order, and how much it saved
ALTER TABLE Orders ADD VoucherCode VARCHAR(50) NULL;
ALTER TABLE Orders ADD DiscountAmount DECIMAL(18,2) NOT NULL DEFAULT 0;
GO

INSERT INTO Vouchers (Code, DiscountType, DiscountValue, MinOrderAmount, MaxDiscountAmount, ExpiryDate, IsActive) VALUES
('WELCOME10', 'Percent', 10, 200000, 50000, NULL, 1),
('SALE50K', 'Fixed', 50000, 300000, NULL, NULL, 1),
('SACH20', 'Percent', 20, 500000, 100000, NULL, 1);
GO
