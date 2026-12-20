# TMS - Hệ thống Quản lý Đào tạo (ICTU)

Bộ khung thực hành quản lý yêu cầu cho repository `dtc245200300-bot/tms-requirements`.

## 1. Thông tin dự án
- Môn học: Phân tích và Quản lý Yêu cầu (AMS331)
- Thời gian giả định: 12 tháng
- Mô hình: Hybrid (Upfront Planning + Agile/Scrum)
- Nhóm: 3 BA, 5 Dev, 2 QA, 1 PO, 1 RE Lead

## 2. Phân cấp yêu cầu
- **NEED**: Nhu cầu nghiệp vụ, theo dõi bằng Milestone/nhãn NEED.
- **FEAT**: Tính năng, tạo bằng Feature Request.
- **UC**: Ca sử dụng, tạo bằng User Story.
- **SUPL**: Yêu cầu bổ sung/phi chức năng, gắn nhãn non-functional và FURPS.

## 3. Trạng thái trên GitHub Projects
Backlog → In Analysis → Specified → In Development → In Review → Done.

## 4. Cấu trúc thư mục
```text
.github/
  ISSUE_TEMPLATE/
    feature-request.md
    user-story.md
    bug-report.md
    change-request.md
    config.yml
  workflows/
    auto-label-issues.yml
    check-traceability.yml
docs/
  TRACEABILITY.md
  LABELS_AND_MILESTONES.md
issue-seeds/
  FEAT-01.md
  UC-DK-01.md
  SUPL-P-01.md
scripts/
  setup-github.ps1
```

## 5. Cài đặt nhanh trên Windows + VS Code

### Yêu cầu
1. Cài Git: https://git-scm.com/downloads
2. Cài GitHub CLI: https://cli.github.com/
3. Mở PowerShell và đăng nhập GitHub CLI:
   ```powershell
   gh auth login
   gh auth status
   ```

### Đưa bộ khung vào repository hiện tại
Giải nén ZIP. Mở thư mục `TMS_GitHub_Requirements` bằng VS Code, mở Terminal → PowerShell và chạy:

```powershell
git clone https://github.com/dtc245200300-bot/tms-requirements.git
Copy-Item -Path ".\*" -Destination ".\DTC245200300\" -Recurse -Force
cd .\DTC245200300
git status
git add .
git commit -m "Configure GitHub requirements management for TMS"
git push origin HEAD
```

Nếu thư mục `DTC245200300` đã tồn tại, hãy mở thư mục repository đó và chép các thư mục/tệp trong ZIP vào đó; không clone đè lên thư mục hiện có.

### Tạo Labels, Milestones và Issues mẫu
Sau khi đã push các file lên GitHub, mở PowerShell tại thư mục repository và chạy:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\scripts\setup-github.ps1
```

Script sử dụng GitHub CLI đã đăng nhập để tạo labels, milestones và 3 Issues mẫu. Nó bỏ qua Issue có cùng tiêu đề nếu đã tồn tại. Kiểm tra repository đích trước khi chạy.

## 6. Cấu hình GitHub Projects thủ công
GitHub Projects là bảng quản lý trực tuyến, không phải ứng dụng chạy local:
1. Mở tab Projects → New project → Board.
2. Đặt tên `TMS - Requirement Tracker`.
3. Tạo field Status với các giá trị: Backlog, In Analysis, Specified, In Development, In Review, Done.
4. Thêm các Issues vào Project.
5. Trong tab Workflows, bật Auto-add to project nếu có; cấu hình Item closed → Done và Item reopened → In Analysis.

## 7. Traceability
Xem `docs/TRACEABILITY.md`. Trong nội dung Issue/PR, dùng tham chiếu Issue `#number`. Khi PR hoàn thành, dùng từ khóa `Closes #123` để GitHub tự đóng Issue được liên kết.

## 8. GitHub Actions
Các workflow nằm trong `.github/workflows/` và tự chạy sau khi push lên nhánh mặc định. Xem tab Actions để kiểm tra kết quả.

> Lưu ý: GitHub Issues, Milestones, Projects và Actions là tính năng trên GitHub.com. ZIP này chứa cấu hình và script khởi tạo; không có máy chủ web riêng để chạy bằng nút Run.
