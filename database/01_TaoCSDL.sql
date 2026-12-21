IF DB_ID(N'QuanLyNhaHangLau') IS NULL
    CREATE DATABASE QuanLyNhaHangLau;
GO

USE QuanLyNhaHangLau;
GO

-- 1. DANHMUCMON
CREATE TABLE DANHMUCMON (
    MaDanhMuc  INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    TenDanhMuc NVARCHAR(100) NOT NULL,
    MoTa       NVARCHAR(500) NULL,
    TrangThai  NVARCHAR(30)  NULL
);
GO

-- 2. MONAN
CREATE TABLE MONAN (
    MaMon     INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    MaDanhMuc INT NOT NULL,
    TenMon    NVARCHAR(100) NOT NULL,
    DonGia    DECIMAL(12,2) NOT NULL,
    HinhAnh   NVARCHAR(255) NULL,
    MoTa      NVARCHAR(500) NULL,
    TrangThai NVARCHAR(30)  NULL,
    FOREIGN KEY (MaDanhMuc) REFERENCES DANHMUCMON(MaDanhMuc)
);
GO

-- 3. BANAN
CREATE TABLE BANAN (
    MaBan     INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    TenBan    NVARCHAR(50) NOT NULL,
    KhuVuc    NVARCHAR(50) NULL,
    Tang      INT NULL,
    SoCho     INT NULL,
    TrangThai NVARCHAR(30) NULL
);
GO

-- 4. DATBAN (SDT, NgayDat, GioDat, SoNguoi bắt buộc)
CREATE TABLE DATBAN (
    MaDatBan  INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    MaBan     INT NOT NULL,
    TenKhach  NVARCHAR(100) NOT NULL,
    SDT       NVARCHAR(15)  NOT NULL,
    NgayDat   DATE NOT NULL,
    GioDat    TIME NOT NULL,
    SoNguoi   INT  NOT NULL,
    GhiChu    NVARCHAR(500) NULL,
    TrangThai NVARCHAR(30)  NULL,
    FOREIGN KEY (MaBan) REFERENCES BANAN(MaBan)
);
GO

-- 5. NHANVIEN
-- MaNV: quản lý = QL00 + số thứ tự (QL0001, QL0002...), nhân viên = NV01 + số thứ tự (NV0101, NV0102...)
CREATE TABLE NHANVIEN (
    MaNV        VARCHAR(6)    NOT NULL PRIMARY KEY,
    HoTen       NVARCHAR(100) NOT NULL,
    SDT         NVARCHAR(15)  NULL,
    Email       NVARCHAR(100) NULL,
    TenDangNhap NVARCHAR(50)  NULL,
    MatKhau     NVARCHAR(255) NULL,
    VaiTro      NVARCHAR(50)  NOT NULL,
    TrangThai   NVARCHAR(30)  NULL,
    CONSTRAINT CK_NHANVIEN_MaNV CHECK (
        (VaiTro = N'Quản lý'   AND MaNV LIKE 'QL00[0-9][0-9]') OR
        (VaiTro = N'Nhân viên' AND MaNV LIKE 'NV01[0-9][0-9]'))
);
GO

-- 6. DONHANG (thêm GiamGia, PhuThu)
CREATE TABLE DONHANG (
    MaDonHang INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    MaNV      VARCHAR(6) NOT NULL,
    MaBan     INT NOT NULL,
    NgayTao   DATETIME NULL,
    TongTien  DECIMAL(12,2) NULL,
    GiamGia   DECIMAL(12,2) NOT NULL DEFAULT 0,
    PhuThu    DECIMAL(12,2) NOT NULL DEFAULT 0,
    TrangThai NVARCHAR(30)  NULL,
    FOREIGN KEY (MaNV)  REFERENCES NHANVIEN(MaNV),
    FOREIGN KEY (MaBan) REFERENCES BANAN(MaBan)
);
GO

-- 7. CHITIETDONHANG
CREATE TABLE CHITIETDONHANG (
    MaChiTiet    INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    MaDonHang    INT NOT NULL,
    MaMon        INT NOT NULL,
    SoLuong      INT NULL,
    DonGia       DECIMAL(12,2) NULL,
    ThanhTien    DECIMAL(12,2) NULL,
    GhiChu       NVARCHAR(500) NULL,
    TrangThaiMon NVARCHAR(30)  NULL,
    FOREIGN KEY (MaDonHang) REFERENCES DONHANG(MaDonHang),
    FOREIGN KEY (MaMon)     REFERENCES MONAN(MaMon)
);
GO

-- 8. THANHTOAN (thêm MaNV)
CREATE TABLE THANHTOAN (
    MaThanhToan   INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    MaDonHang     INT NOT NULL,
    MaNV          VARCHAR(6) NOT NULL,
    NgayThanhToan DATETIME NULL,
    PhuongThuc    NVARCHAR(50) NULL,
    SoTien        DECIMAL(12,2) NULL,
    TrangThai     NVARCHAR(30) NULL,
    FOREIGN KEY (MaDonHang) REFERENCES DONHANG(MaDonHang),
    FOREIGN KEY (MaNV)      REFERENCES NHANVIEN(MaNV)
);
GO

-- 9. Thêm nhân viên mới: tự sinh mã theo thứ tự
--    Ví dụ: EXEC sp_ThemNhanVien N'Nguyễn Văn A', '0905000000', 'a@delinhdan.vn', '123456', N'Nhân viên';
--    -> mã NV0104 (nếu đã có NV0101..NV0103).  Quản lý -> QL0002...
CREATE PROCEDURE sp_ThemNhanVien
    @HoTen   NVARCHAR(100),
    @SDT     NVARCHAR(15) = NULL,
    @Email   NVARCHAR(100) = NULL,
    @MatKhau NVARCHAR(255),
    @VaiTro  NVARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @tienTo VARCHAR(4), @so INT, @ma VARCHAR(6);

    IF @VaiTro = N'Quản lý'        SET @tienTo = 'QL00';
    ELSE IF @VaiTro = N'Nhân viên' SET @tienTo = 'NV01';
    ELSE
    BEGIN
        RAISERROR(N'Vai trò phải là Quản lý hoặc Nhân viên.', 16, 1);
        RETURN;
    END

    BEGIN TRAN;
    SELECT @so = ISNULL(MAX(CAST(RIGHT(MaNV, 2) AS INT)), 0) + 1
    FROM NHANVIEN WITH (UPDLOCK, HOLDLOCK)
    WHERE MaNV LIKE @tienTo + '[0-9][0-9]';

    IF @so > 99
    BEGIN
        ROLLBACK;
        RAISERROR(N'Đã hết mã cho vai trò này (tối đa 99).', 16, 1);
        RETURN;
    END

    SET @ma = @tienTo + RIGHT('0' + CAST(@so AS VARCHAR(2)), 2);
    INSERT INTO NHANVIEN (MaNV, HoTen, SDT, Email, TenDangNhap, MatKhau, VaiTro, TrangThai)
    VALUES (@ma, @HoTen, @SDT, @Email, @ma, @MatKhau, @VaiTro, N'Đang làm');
    COMMIT;

    SELECT @ma AS MaNV;
END
GO
