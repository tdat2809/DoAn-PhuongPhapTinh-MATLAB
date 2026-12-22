# Đồ án thực hành Phương pháp tính và MATLAB

Ứng dụng MATLAB App Designer R2026a gồm sáu tab. Giao diện và các hàm dùng chung được quản lý riêng với các hàm số học. Mỗi nhóm chức năng có thể được tích hợp và kiểm tra độc lập.

## Phân công

| Thành viên | MSSV | Công việc | Tỷ lệ |
|---|---|---|---:|
| Trần Tấn Đạt | 24207008 | Trưởng nhóm, giao diện App Designer, xử lý đầu vào, đồ thị và tích hợp | 33⅓% |
| Hồ Trí Anh | 24207056 | Nội suy Newton và Lagrange, hồi quy, kiểm thử mô hình | 33⅓% |
| Phạm Sĩ Bình | 24207069 | Tìm nghiệm, sai phân, tích phân và kiểm thử các phương pháp | 33⅓% |
| **Tổng** | | | **100%** |

## Chạy ứng dụng

Tải cả kho hoặc clone về máy. Trong MATLAB, đặt Current Folder tại thư mục chứa `PhuongPhapTinh.mlapp`, `+ppt` và `run_tests.m`. Chạy từng lệnh sau.

```matlab
run_tests
PhuongPhapTinh
```

Để sửa giao diện, mở `PhuongPhapTinh.mlapp` trong App Designer rồi bấm Run. Khi đổi nhánh hoặc vừa nhận thêm mã, đóng cửa sổ ứng dụng và mở lại từ thư mục kho.

- Trước khi tích hợp, các tab cho phép nhập dữ liệu và chọn phương pháp. Thông báo **Chưa có hàm tính** cho biết tên tệp còn thiếu. Ứng dụng không tự thay bằng kết quả mẫu.
- Khi có mã của một nhóm chức năng, các tab tương ứng sẽ tính và vẽ ngay. Nhấn **Ví dụ mẫu** để thử, **Bảng số liệu** để kiểm tra và **Xuất CSV** để lưu.
- `run_tests` báo `PENDING` cho phần chưa có. Sau khi tích hợp đủ hai gói, bộ kiểm thử có 99 ca gồm 64 ca thuật toán và 35 ca giao diện.

## Cách làm việc cùng nhóm

1. Cập nhật `main` và tạo nhánh riêng cho từng thay đổi.
2. Giữ nguyên hai thư mục `+ppt` và `tests`. Chỉ thêm các tệp thuộc phần phụ trách. Đạt quản lý tệp nhị phân `.mlapp`.
3. Chạy `run_tests`, kiểm tra kết quả tab liên quan và ghi rõ thay đổi trong commit.
4. Đẩy nhánh, mở pull request vào `main` và nhờ thành viên khác kiểm tra trước khi gộp.
