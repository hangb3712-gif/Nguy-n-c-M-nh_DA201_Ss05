-- 1. Tạo CSDL và sử dụng
USE qlsach;

-- 2. Tạo bảng Sách
CREATE TABLE sach (
    ma_sach INT PRIMARY KEY AUTO_INCREMENT,
    ten_sach VARCHAR(255),
    Nam_xuat_ban INT
);

-- 3. Tạo bảng Độc giả
CREATE TABLE doc_gia (
    ma_doc_gia INT PRIMARY KEY AUTO_INCREMENT,
    ten_doc_gia VARCHAR(255)
);

-- 4. Tạo bảng Phiên mượn
CREATE TABLE ma_phien_muon (
    Ma_phien_muon INT PRIMARY KEY AUTO_INCREMENT,
    ngay_muon DATE,
    ngay_tra DATE NULL,
    ma_sach INT,
    FOREIGN KEY (ma_sach) REFERENCES sach(ma_sach),
    ma_doc_gia INT,
    FOREIGN KEY (ma_doc_gia) REFERENCES doc_gia(ma_doc_gia)
);

-- 5. SELECT mẫu (nếu muốn test)
SELECT * 
FROM sach
ORDER BY Nam_xuat_ban DESC;

SELECT s.ten_doc_gia
FROM doc_gia s
ORDER BY ten_doc_gia ASC;
