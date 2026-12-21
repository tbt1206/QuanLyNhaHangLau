# Quản lý nhà hàng lẩu dê Dê Linh Đan

Bài tập môn **Xây dựng phần mềm quản lý**: website quản lý nhà hàng lẩu dê Dê Linh Đan.
Hệ thống có 2 vai trò (**Quản lý**, **Nhân viên**) và cơ sở dữ liệu gồm **8 bảng**.

Tác giả: Trần Trọng (GitHub: `tbt1206`)

## Nội dung bài làm

| Buổi | Nội dung |
|---|---|
| Buổi 1 | Phát biểu bài toán: bối cảnh, hiện trạng, danh mục nghiệp vụ, thuật ngữ, tác nhân, quy trình, quy tắc nghiệp vụ, dữ liệu, biểu mẫu Master–Detail |
| Buổi 2 | Phân tích và thiết kế UML: Use Case, biểu đồ lớp, ERD, biểu đồ hoạt động, biểu đồ tuần tự |
| Buổi 3 | Thiết kế cơ sở dữ liệu: từ điển dữ liệu, ràng buộc, form Master–Detail, phân quyền, danh mục biểu mẫu |
| Buổi 4 | Nhập liệu và thiết kế giao diện bằng Figma |

## Cấu trúc thư mục

```
QuanLyNhaHangLau/
├─ README.md
├─ docs/        Tài liệu đề tài (Word, Buổi 1 đến Buổi 4)
├─ diagrams/    Sơ đồ UML và ERD (vẽ bằng draw.io)
├─ database/    Script tạo cơ sở dữ liệu
└─ design/      Giao diện Figma (ảnh PNG và file .fig)
```

## Cơ sở dữ liệu

Tám bảng: `NhanVien`, `BanAn`, `DatBan`, `DanhMucMon`, `MonAn`, `DonHang`, `ChiTietDonHang`, `ThanhToan`.

- Thiết kế chọn **SQL Server** (kiểu `nvarchar`, `datetime`).
- Script hiện có trong `database/` viết cho MySQL/MariaDB và đang được chuyển sang SQL Server, nên cần kiểm tra cú pháp trước khi chạy.

## Giao diện (Figma)

Ba form được nối thành một luồng: **Đặt bàn → Gọi món → Thanh toán → quay về Đặt bàn**.

| Form | Biểu mẫu | Bảng dữ liệu |
|---|---|---|
| Đặt bàn | BM03 | DatBan, BanAn |
| Gọi món (Master–Detail) | BM01 | DonHang, ChiTietDonHang, MonAn |
| Thanh toán | BM02 | ThanhToan, DonHang |

Quy ước: ô trắng là ô nhập, ô xám là ô tự điền, dấu `*` là trường bắt buộc.

Prototype Figma: https://www.figma.com/proto/UvluSibXq7cHekz8OWFU66/Form_DatBan?node-id=8-2&p=f&t=1UlA7Cqi5kLKuvEg-1&scaling=min-zoom&content-scaling=fixed&page-id=0%3A1&starting-point-node-id=8%3A2

![Form Đặt bàn](design/frm_DatBan.png)
![Form Gọi món](design/frm_GoiMon(1).png)
![Form Thanh toán](design/frm_ThanhToan.png)

## Sơ đồ

- Use Case: `diagrams/Quanlynhahanglaude_UC.drawio.png`
- Biểu đồ lớp: `diagrams/Quanlynhahanglaude_CD.drawio.png`
- ERD 8 bảng: `diagrams/ERD_8_bang.drawio.png`
- Biểu đồ hoạt động: `diagrams/hoat-dong-quy-trinh-phuc-vu.drawio.png`
- Biểu đồ tuần tự: `diagrams/tuan-tu-goi-mon-chuyen-bep.drawio.png`
