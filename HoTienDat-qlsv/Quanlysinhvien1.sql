-- Tạo database
CREATE DATABASE QuanLyThuVien1;
GO

USE QuanLyThuVien1;
GO

-- Bảng Tài Khoản để đăng nhập
CREATE TABLE TaiKhoan (
    TenDangNhap NVARCHAR(50) PRIMARY KEY,
    MatKhau NVARCHAR(50) NOT NULL
);

-- Thêm tài khoản mẫu
INSERT INTO TaiKhoan VALUES ('admin', '123456');

-- Bảng Sách
CREATE TABLE Sach (
    MaSach NVARCHAR(20) PRIMARY KEY,
    TenSach NVARCHAR(100) NOT NULL,
    TheLoai NVARCHAR(50),
    NhaXuatBan NVARCHAR(100),
    NgayXuatBan DATE,
    MaTacGia NVARCHAR(50),
    SoLuong INT,
    GiaTien DECIMAL(18,2)
);
SELECT *
FROM TaiKhoan
WHERE TenDangNhap = 'admin' AND MatKhau = '123456';

-- Thêm dữ liệu mẫu
INSERT INTO Sach VALUES 
('S001', N'Lập trình VB.NET', N'Giáo trình', N'NXB Giáo Dục', '2023-09-01', 'TG01', 10, 120000),
('S002', N'Cơ sở dữ liệu', N'Học thuật', N'NXB Khoa Học', '2022-05-15', 'TG02', 5, 95000);
