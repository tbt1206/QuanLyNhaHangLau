USE QuanLyNhaHangLau;
GO

-- 1. Xem toàn bộ thực đơn kèm tên danh mục
SELECT m.MaMon, m.TenMon, d.TenDanhMuc, m.DonGia, m.TrangThai
FROM MONAN m
JOIN DANHMUCMON d ON m.MaDanhMuc = d.MaDanhMuc;

-- 2. Các món có giá trên 100.000
SELECT TenMon, DonGia
FROM MONAN
WHERE DonGia > 100000
ORDER BY DonGia DESC;

-- 3. Danh sách bàn đang trống
SELECT MaBan, TenBan, KhuVuc, Tang, SoCho
FROM BANAN
WHERE TrangThai = N'Trống';

-- 4. Danh sách đặt bàn theo một ngày (đổi ngày ở đây)
SELECT d.MaDatBan, b.TenBan, d.TenKhach, d.SDT, d.GioDat, d.SoNguoi, d.TrangThai
FROM DATBAN d
JOIN BANAN b ON d.MaBan = b.MaBan
WHERE d.NgayDat = '2026-12-21';

-- 5. Chi tiết các món của một đơn hàng (đổi mã đơn ở đây)
SELECT ct.MaDonHang, m.TenMon, ct.SoLuong, ct.DonGia, ct.ThanhTien, ct.TrangThaiMon
FROM CHITIETDONHANG ct
JOIN MONAN m ON ct.MaMon = m.MaMon
WHERE ct.MaDonHang = 1;

-- 6. Số tiền phải thanh toán của từng đơn hàng
SELECT MaDonHang, TongTien, GiamGia, PhuThu,
       TongTien - GiamGia + PhuThu AS PhaiThanhToan
FROM DONHANG;

-- 7. Các đơn đang phục vụ kèm tên bàn và nhân viên
SELECT dh.MaDonHang, b.TenBan, nv.HoTen, dh.NgayTao
FROM DONHANG dh
JOIN BANAN b     ON dh.MaBan = b.MaBan
JOIN NHANVIEN nv ON dh.MaNV  = nv.MaNV
WHERE dh.TrangThai = N'Đang phục vụ';

-- 8. Doanh thu theo ngày
SELECT CAST(NgayThanhToan AS DATE) AS Ngay, SUM(SoTien) AS DoanhThu
FROM THANHTOAN
WHERE TrangThai = N'Đã thanh toán'
GROUP BY CAST(NgayThanhToan AS DATE);

-- 9. Doanh thu theo phương thức thanh toán
SELECT PhuongThuc, COUNT(*) AS SoLan, SUM(SoTien) AS TongTien
FROM THANHTOAN
GROUP BY PhuongThuc;

-- 10. Tổng số lượng bán của từng món
SELECT m.TenMon, SUM(ct.SoLuong) AS TongSoLuong
FROM CHITIETDONHANG ct
JOIN MONAN m ON ct.MaMon = m.MaMon
GROUP BY m.TenMon
ORDER BY TongSoLuong DESC;

-- 11. Số đơn hàng của từng nhân viên
SELECT nv.HoTen, COUNT(dh.MaDonHang) AS SoDon
FROM NHANVIEN nv
LEFT JOIN DONHANG dh ON nv.MaNV = dh.MaNV
GROUP BY nv.HoTen;

-- 12. Cập nhật trạng thái bàn (ví dụ)
UPDATE BANAN SET TrangThai = N'Trống' WHERE MaBan = 1;

-- 13. Thêm một món mới (ví dụ)
INSERT INTO MONAN (MaDanhMuc, TenMon, DonGia, TrangThai)
VALUES (5, N'Nước suối', 10000, N'Còn món');
GO
