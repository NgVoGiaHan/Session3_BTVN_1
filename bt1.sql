/*   1. PHÂN TÍCH LOGIC (NGUYÊN NHÂN GÂY LỖI):
      - Câu lệnh cũ của thực tập sinh: UPDATE PRODUCTS SET OriginalPrice = OriginalPrice * 0.9;
      - Thiếu sót chí mạng: Hoàn toàn thiếu mệnh đề WHERE để lọc dữ liệu.
      - Hệ quả kỹ thuật: Trong SQL, lệnh UPDATE nếu không có WHERE sẽ mặc định áp 
        dụng cho TOÀN BỘ các dòng trong bảng. Điều này khiến máy không phân biệt 
        được nhóm hàng 'Điện tử' hay 'Thực phẩm', gây thất thoát trên diện rộng.

   2. GIẢI PHÁP THỰC THI (ĐÚNG NGHIỆP VỤ):
      - Thêm mệnh đề WHERE Category = 'Electronics' để cô lập đối tượng cần xử lý.
   =============================================================================
*/

-- BƯỚC 1: KHỞI TẠO MÔI TRƯỜNG (Để máy có dữ liệu chạy thử)
CREATE DATABASE IF NOT EXISTS supermarket_db;
USE supermarket_db;

CREATE TABLE IF NOT EXISTS PRODUCTS (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    OriginalPrice DECIMAL(18, 2)
);

INSERT IGNORE INTO PRODUCTS (ProductID, ProductName, Category, OriginalPrice)
VALUES 
(1, 'iPhone 15', 'Electronics', 20000000),
(2, 'Tivi Sony', 'Electronics', 15000000),
(3, 'Rau Muống', 'Food', 10000),
(4, 'Sữa Tươi', 'Food', 28000);


-- BƯỚC 2: VIẾT LẠI ĐOẠN MÃ LỆNH CHUẨN 
-- Chỉ giảm 10% cho các sản phẩm thuộc ngành hàng Electronics
UPDATE PRODUCTS 
SET OriginalPrice = OriginalPrice * 0.9
WHERE Category = 'Electronics';


-- BƯỚC 3: KIỂM TRA KẾT QUẢ
-- Lệnh hiển thị bảng sau khi sửa để kiểm chứng dữ liệu
SELECT * FROM PRODUCTS;

/* KẾT LUẬN: 
   Nguyên tắc "sống còn" khi dùng UPDATE là luôn phải kiểm tra điều kiện WHERE. 
   Việc thực thi lệnh này giúp bảo đảm chỉ "đúng người, đúng tội", giữ nguyên 
   giá trị cho các ngành hàng không liên quan.
*/