USE sakila;

-- 1. Kiểm tra nhanh xem các bảng cần thiết có tồn tại không
SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = DATABASE()
  AND TABLE_NAME IN ('ma_phien_muon','sach','doc_gia');

-- 2. Nếu bảng sach hoặc doc_gia không có, tạo bảng mẫu nhỏ (chỉ dùng để test/insert)
--    (Nếu trong hệ thật của anh đã có sach/doc_gia thì những CREATE IF NOT EXISTS này sẽ bỏ qua)
CREATE TABLE IF NOT EXISTS sach (
  ma_sach INT PRIMARY KEY AUTO_INCREMENT,
  ten_sach VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS doc_gia (
  ma_doc_gia INT PRIMARY KEY AUTO_INCREMENT,
  ten_doc_gia VARCHAR(255)
) ENGINE=InnoDB;

-- 3. Tạo bảng ma_phien_muon nếu chưa có
--    LƯU Ý: để tránh lỗi FOREIGN KEY khi DB thực tế khác, em tạo bảng kèm FK (nếu cha tồn tại)
CREATE TABLE IF NOT EXISTS ma_phien_muon (
  ma_phien_muon INT PRIMARY KEY AUTO_INCREMENT,
  ma_sach INT,
  ma_doc_gia INT,
  ngay_muon DATE,
  ngay_tra DATE NULL,
  CONSTRAINT fk_mp_sach FOREIGN KEY (ma_sach) REFERENCES sach(ma_sach),
  CONSTRAINT fk_mp_docgia FOREIGN KEY (ma_doc_gia) REFERENCES doc_gia(ma_doc_gia)
) ENGINE=InnoDB;

-- 4. (Tùy) Thêm dữ liệu mẫu vào sach và doc_gia nếu đang rỗng - để FK không bị violate
INSERT INTO sach (ten_sach)
SELECT * FROM (SELECT 'Sách mẫu 1' UNION ALL SELECT 'Sách mẫu 2' UNION ALL SELECT 'Sách mẫu 3' UNION ALL SELECT 'Sách mẫu 4' UNION ALL SELECT 'Sách mẫu 5') AS tmp
WHERE (SELECT COUNT(*) FROM sach) < 5;

INSERT INTO doc_gia (ten_doc_gia)
SELECT * FROM (SELECT 'Người A' UNION ALL SELECT 'Người B' UNION ALL SELECT 'Người C' UNION ALL SELECT 'Người D' UNION ALL SELECT 'Người E') AS tmp
WHERE (SELECT COUNT(*) FROM doc_gia) < 5;

-- 5. Chèn các bản ghi "phiên mượn" — CHÚ Ý: chèn cả ma_sach và ma_doc_gia cho mỗi hàng
INSERT INTO ma_phien_muon (ma_sach, ngay_muon, ngay_tra, ma_doc_gia)
VALUES
(1, '2024-01-10', '2024-01-25', 1),
(3, '2024-02-15', NULL,        2),
(2, '2024-03-01', '2024-03-15', 1),
(4, '2024-03-05', NULL,        3),
(5, '2024-04-20', '2024-05-01', 5);

-- 6. Kiểm tra lại dữ liệu
SELECT * FROM ma_phien_muon;
SELECT * FROM ma_phien_muon WHERE ngay_tra IS NOT NULL;
SELECT * FROM doc_gia WHERE ma_doc_gia = 1;
