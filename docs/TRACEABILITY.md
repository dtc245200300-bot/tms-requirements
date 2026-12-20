# Traceability Matrix - TMS

> Các số Issue dưới đây sẽ được cập nhật theo số thực tế GitHub cấp sau khi chạy script.

| Requirement ID | NEED | FEAT | UC | SUPL | Ý nghĩa |
|---|---|---|---|---|---|
| R-001 | NEED-01 | FEAT-01 | UC-DK-01 | SUPL-P-01 | Đăng ký môn học trực tuyến |
| R-002 | NEED-01 | FEAT-01 | UC-DK-02 | — | Hủy đăng ký môn học |
| R-003 | NEED-01 | FEAT-01 | UC-DK-03 | — | Xem lịch sử đăng ký |

## Quy tắc liên kết
- NEED mô tả nhu cầu nghiệp vụ cấp cao.
- FEAT phải ghi NEED liên quan.
- UC phải ghi FEAT ID liên quan.
- SUPL phải ghi FEAT chịu ảnh hưởng.
- Pull Request cần ghi `Closes #<issue-number>` hoặc `Refs #<issue-number>`.

## Sơ đồ phân cấp
```text
NEED-01: Tự động hóa đăng ký môn học
└── FEAT-01: Đăng ký môn học trực tuyến
    ├── UC-DK-01: Đăng ký môn học
    ├── UC-DK-02: Hủy đăng ký môn học
    ├── UC-DK-03: Xem lịch sử đăng ký
    └── SUPL-P-01: Hiệu năng phản hồi
```
