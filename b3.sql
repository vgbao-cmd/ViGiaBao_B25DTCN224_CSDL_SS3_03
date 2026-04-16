-- 1. Tạo bảng khách hang với hàng chục cột (mo phong bang ton)
CREATE TABLE CUSTOMERS (
CustomerID INT PRIMARY KEY IDENTITY(1,1),
FullName VARCHAR( 100),
Email VARCHAR( 100),
City VARCHAR( 50),
LastPurchaseDate DATE, -- Ngày mua hàng cuối cùng
-- Trang thai tai khoan (Active, Locked ... )
Status VARCHAR(20),
Gender VARCHAR( 10),
DateOfBirth DATE,
Points INT,
Address VARCHAR(255)
);
-- 2. Du liệu mau voi cac "Bay du liệu"
INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status)
VALUES
(N'Nguyen Văn A', 'anv@gmail.com', N'Ha Nội', '2025-05-20', 'Active'),
-- Khach tiem nang (hon 6 thang)
(N'Tran Thị B', 'btt@gmail.com', N'Ha Noi', '2026-02-10', 'Active'),
-- Moi mua (loai)
(N'Le Van C', NULL, N'Ha Noi', '2025-01-15', 'Active' ),
-- Loi: Khong co Email
(N'Phạm Minh D', 'dpm@gmail.com', N'Ha Noi', '2024-12-01', 'Locked' ), --
-- Loi: Tai khoan bi khoa
(N'Hoang An E', 'eha@gmail.com', N'TP HCM', '2025-03-01', 'Active' );
-- Loi: Sat thanh pho
/*Input: Bảng CUSTOMERS chứa hàng triệu bản ghi với nhiều cột (FullName, Email, City, LastPurchaseDate, Status, …).
Output: Chỉ cần FullName và Email của khách hàng thỏa điều kiện để nhập vào hệ thống gửi mail.
SELECT * sẽ lấy toàn bộ cột (hàng chục cột) gây nghẽn cổ chai khi xử lý dữ liệu lớn.
Hệ thống Marketing chỉ cần 2 cột (Tên, Email). Nếu lấy dư thừa, vừa tốn băng thông, vừa làm chậm tốc độ query, vừa tăng nguy cơ lỗi.
*/
