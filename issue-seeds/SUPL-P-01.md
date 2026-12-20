## Loại SUPL
Performance (FURPS-P)

## FEAT liên quan
- FEAT-01: Đăng ký môn học trực tuyến.

## Mô tả
Hệ thống phải phản hồi trong không quá 2 giây với tối đa 5.000 người dùng đồng thời trong giờ cao điểm đăng ký.

## Acceptance Criteria
- [ ] Kiểm thử tải với 5.000 người dùng đồng thời.
- [ ] Thời gian phản hồi trung bình không quá 2 giây.
- [ ] Percentile 95 không quá 3 giây.
- [ ] Lưu lại báo cáo kiểm thử.

## Cách kiểm thử
Sử dụng Apache JMeter trên môi trường staging có cấu hình tương đương production.
