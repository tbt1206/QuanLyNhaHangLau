USE QuanLyNhaHangLau;
GO

-- Chạy 1 lần trên CSDL mới tạo (mã tự tăng nên không ghi cột mã).
-- Thứ tự INSERT quyết định mã 1, 2, 3... nên đừng đổi thứ tự các dòng.

-- 1. DANHMUCMON (5)
INSERT INTO DANHMUCMON (TenDanhMuc, MoTa, TrangThai) VALUES
(N'Lẩu dê',          N'Các loại lẩu dê',            N'Hoạt động'),
(N'Món dê chế biến', N'Dê tái, dê nướng, dê xào',   N'Hoạt động'),
(N'Rau và nấm',      N'Rau, nấm nhúng lẩu',         N'Hoạt động'),
(N'Món ăn kèm',      N'Bún, mì, cơm ăn kèm lẩu',    N'Hoạt động'),
(N'Đồ uống',         N'Bia, nước ngọt, nước suối',  N'Hoạt động');

-- 2. MONAN (7)
INSERT INTO MONAN (MaDanhMuc, TenMon, DonGia, HinhAnh, MoTa, TrangThai) VALUES
(1, N'Lẩu dê nồi vừa',   399000, N'lau_de.jpg',      N'Nồi lẩu dê cho 3-4 người', N'Còn món'),
(2, N'Dê tái chanh',     180000, N'de_tai_chanh.jpg', N'Dê tái chanh ăn kèm rau thơm', N'Còn món'),
(2, N'Dê nướng lá lốt',  160000, N'de_nuong.jpg',    N'Dê cuốn lá lốt nướng',     N'Còn món'),
(3, N'Rau nhúng lẩu',     40000, N'rau.jpg',         N'Đĩa rau tươi các loại',    N'Còn món'),
(3, N'Nấm kim châm',      35000, N'nam.jpg',         N'Đĩa nấm kim châm',         N'Còn món'),
(4, N'Bún tươi',          15000, N'bun.jpg',         N'Một suất bún tươi',        N'Còn món'),
(5, N'Bia Hà Nội',        20000, N'bia.jpg',         N'Lon bia Hà Nội',           N'Còn món');

-- 3. BANAN (6)
INSERT INTO BANAN (TenBan, KhuVuc, Tang, SoCho, TrangThai) VALUES
(N'Bàn 01', N'Khu A',     1, 4,  N'Đang dùng'),
(N'Bàn 02', N'Khu A',     1, 4,  N'Đã đặt'),
(N'Bàn 03', N'Khu B',     1, 6,  N'Trống'),
(N'Bàn 04', N'Khu B',     1, 6,  N'Trống'),
(N'Bàn 05', N'Phòng VIP', 2, 10, N'Trống'),
(N'Bàn 06', N'Khu C',     2, 8,  N'Trống');

-- 4. NHANVIEN (4): mã QL00xx = quản lý, NV01xx = nhân viên; mật khẩu mẫu 123456
INSERT INTO NHANVIEN (MaNV, HoTen, SDT, Email, TenDangNhap, MatKhau, VaiTro, TrangThai) VALUES
('QL0001', N'Trần Văn Quản',  '0901000001', 'quan@delinhdan.vn', 'QL0001', '123456', N'Quản lý',   N'Đang làm'),
('NV0101', N'Nguyễn Thị Hoa', '0901000002', 'hoa@delinhdan.vn',  'NV0101', '123456', N'Nhân viên', N'Đang làm'),
('NV0102', N'Lê Văn Minh',    '0901000003', 'minh@delinhdan.vn', 'NV0102', '123456', N'Nhân viên', N'Đang làm'),
('NV0103', N'Phạm Thu Hà',    '0901000004', 'ha@delinhdan.vn',   'NV0103', '123456', N'Nhân viên', N'Nghỉ việc');

-- 5. DATBAN (4)
INSERT INTO DATBAN (MaBan, TenKhach, SDT, NgayDat, GioDat, SoNguoi, GhiChu, TrangThai) VALUES
(2, N'Nguyễn Văn An',   '0912345678', '2026-12-21', '18:30', 6, N'Sinh nhật',         N'Đã đặt'),
(5, N'Trần Thị Bình',   '0987654321', '2026-12-19', '18:00', 8, N'Liên hoan công ty', N'Đã đến'),
(3, N'Lê Hoàng Cường',  '0901122334', '2026-12-22', '19:00', 4, NULL,                 N'Đã đặt'),
(6, N'Phạm Minh Đức',   '0933445566', '2026-12-20', '12:00', 5, N'Khách báo hủy',     N'Đã hủy');

-- 6. DONHANG (4): TongTien = tổng ThanhTien của các món
--    Phải thanh toán = TongTien - GiamGia + PhuThu
INSERT INTO DONHANG (MaNV, MaBan, NgayTao, TongTien, GiamGia, PhuThu, TrangThai) VALUES
('NV0101', 4, '2026-12-19 11:45:00', 479000, 0,     0,      N'Đã thanh toán'),
('NV0102', 5, '2026-12-19 18:30:00', 519000, 50000, 100000, N'Đã thanh toán'),
('NV0101', 6, '2026-12-20 19:00:00', 355000, 0,     0,      N'Đã thanh toán'),
('NV0102', 1, '2026-12-21 12:10:00', 180000, 0,     0,      N'Đang phục vụ');

-- 7. CHITIETDONHANG (7): ThanhTien = SoLuong * DonGia
INSERT INTO CHITIETDONHANG (MaDonHang, MaMon, SoLuong, DonGia, ThanhTien, GhiChu, TrangThaiMon) VALUES
(1, 1, 1, 399000, 399000, NULL,            N'Đã phục vụ'),
(1, 4, 2,  40000,  80000, NULL,            N'Đã phục vụ'),
(2, 1, 1, 399000, 399000, NULL,            N'Đã phục vụ'),
(2, 7, 6,  20000, 120000, N'Uống lạnh',    N'Đã phục vụ'),
(3, 3, 2, 160000, 320000, N'Ít cay',       N'Đã phục vụ'),
(3, 5, 1,  35000,  35000, NULL,            N'Đã phục vụ'),
(4, 2, 1, 180000, 180000, NULL,            N'Chờ chế biến');

-- 8. THANHTOAN (3): SoTien = phải thanh toán của đơn
INSERT INTO THANHTOAN (MaDonHang, MaNV, NgayThanhToan, PhuongThuc, SoTien, TrangThai) VALUES
(1, 'NV0101', '2026-12-19 13:00:00', N'Tiền mặt',    479000, N'Đã thanh toán'),
(2, 'NV0102', '2026-12-19 20:30:00', N'Chuyển khoản', 569000, N'Đã thanh toán'),
(3, 'NV0101', '2026-12-20 20:00:00', N'Thẻ',          355000, N'Đã thanh toán');
GO
