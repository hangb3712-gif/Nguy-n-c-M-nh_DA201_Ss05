
SET SQL_SAFE_UPDATES = 0;


SET SQL_SAFE_UPDATES = 0;

--  Nếu đã có bảng cũ, xóa để tránh lỗi "table already exists"
DROP TABLE IF EXISTS SanPham;

--  Tạo lại bảng
CREATE TABLE SanPham (
    MaSP VARCHAR(10),
    TenSP VARCHAR(255),
    DanhMuc VARCHAR(100),
    SoLuongTon INT,
    NhaCungCap VARCHAR(100),
    NgayNhapKho DATE,
    TrangThai VARCHAR(50)
);

-- Chèn dữ liệu mẫu
INSERT INTO SanPham (MaSP, TenSP, DanhMuc, SoLuongTon, NhaCungCap, NgayNhapKho, TrangThai) VALUES
('DB001', 'Nồi chiên không dầu', 'Đồ bếp', 25, 'Sunhouse Group', '2023-03-15', 'Bán chạy'),
('DD002', 'Máy sấy tóc', 'Điện gia dụng', 50, 'Philips VN', '2023-09-05', 'Hàng mới'),
('DB003', 'Bộ dao làm bếp', 'Đồ bếp', 15, 'Elmich', '2023-02-20', 'Bán chạy'),
('TT004', 'Bàn ủi hơi nước', 'Thiết bị tiện ích', 30, 'Philips VN', '2023-08-10', 'Bán chạy'),
('DB005', 'Máy xay sinh tố', 'Đồ bếp', 8, 'Sunhouse Group', '2023-04-01', 'Tồn kho');

--  Sửa tên nhà cung cấp (Sunhouse Group -> Tập đoàn Sunhouse)
UPDATE SanPham
SET NhaCungCap = 'Tập đoàn Sunhouse'
WHERE NhaCungCap = 'Sunhouse Group';

--  Chọn sản phẩm "Đồ bếp" nhập trước 2023-05-01 (dùng để kiểm tra)
SELECT *
FROM SanPham
WHERE DanhMuc = 'Đồ bếp'
  AND NgayNhapKho < '2023-05-01';

--  Cập nhật trạng thái thành 'Xả hàng tồn kho' cho nhóm trên
UPDATE SanPham
SET TrangThai = 'Xả hàng tồn kho'
WHERE DanhMuc = 'Đồ bếp'
  AND NgayNhapKho < '2023-05-01';

--  Báo cáo cuối cùng: TrangThai = 'Xả hàng tồn kho' OR SoLuongTon < 10
SELECT *
FROM SanPham
WHERE TrangThai = 'Xả hàng tồn kho'
   OR SoLuongTon < 10
ORDER BY SoLuongTon ASC;


