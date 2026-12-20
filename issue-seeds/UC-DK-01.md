## User Story
**Là một** sinh viên,
**tôi muốn** chọn môn học từ danh sách môn được mở và đăng ký,
**để** hoàn thành đăng ký học phần trực tuyến.

## FEAT liên quan
- FEAT ID: FEAT-01 (Đăng ký môn học trực tuyến)

## Acceptance Criteria
- [ ] Sinh viên đã đăng nhập xem được danh sách môn đang mở.
- [ ] Hệ thống kiểm tra điều kiện tiên quyết.
- [ ] Hệ thống kiểm tra sĩ số còn trống.
- [ ] Hệ thống kiểm tra trùng lịch.
- [ ] Hệ thống thông báo kết quả đăng ký.

## Main Flow
1. Sinh viên chọn chức năng Đăng ký môn học.
2. Hệ thống hiển thị danh sách môn được mở.
3. Sinh viên chọn môn và nhấn Đăng ký.
4. Hệ thống kiểm tra các điều kiện.
5. Hệ thống xác nhận kết quả.

## Exception Flows
1. Không đủ điều kiện tiên quyết: hiển thị lý do.
2. Trùng lịch: thông báo môn học bị trùng.
3. Hết chỗ: thông báo lớp đã đủ sĩ số.

## Pre-conditions
- Sinh viên đã đăng nhập.
- Đang trong thời gian đăng ký.

## Post-conditions
- Kết quả đăng ký được lưu và hiển thị cho sinh viên.
