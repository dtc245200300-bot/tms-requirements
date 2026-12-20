$ErrorActionPreference = "Stop"

$owner = "dtc245200300-bot"
$repo = "DTC245200300"
$repoSlug = "$owner/$repo"

Write-Host "Checking GitHub CLI authentication..."
gh auth status
if ($LASTEXITCODE -ne 0) { throw "Please run: gh auth login" }

Write-Host "Creating labels..."
$labels = @(
    @("feature","0E8A16","FEAT - Tính năng"),
    @("use-case","1D76DB","UC - Ca sử dụng"),
    @("non-functional","F9D0C4","SUPL - Phi chức năng"),
    @("bug","D73A4A","Báo cáo lỗi"),
    @("change-request","B60205","Yêu cầu thay đổi"),
    @("NEED-01","0B2E59","Tự động hóa đăng ký môn"),
    @("NEED-02","0B2E59","Minh bạch thông tin đào tạo"),
    @("NEED-03","0B2E59","Cảnh báo học vụ"),
    @("P0-Critical","B60205","Ưu tiên cực cao"),
    @("P1-High","D93F0B","Ưu tiên cao"),
    @("P2-Medium","FBCA04","Ưu tiên trung bình"),
    @("P3-Low","0E8A16","Ưu tiên thấp"),
    @("needs-analysis","5319E7","Cần BA phân tích"),
    @("ready-for-dev","006B75","Sẵn sàng phát triển"),
    @("in-progress","FBCA04","Đang thực hiện"),
    @("blocked","D73A4A","Bị chặn"),
    @("FURPS-F","BFDADC","Functionality"),
    @("FURPS-U","BFDADC","Usability"),
    @("FURPS-R","BFDADC","Reliability"),
    @("FURPS-P","BFDADC","Performance"),
    @("FURPS-S","BFDADC","Supportability")
)
foreach ($label in $labels) {
    gh label create $label[0] --repo $repoSlug --color $label[1] --description $label[2] --force
    if ($LASTEXITCODE -ne 0) { throw "Could not create label $($label[0])" }
}

Write-Host "Creating milestones..."
$milestones = @(
    "Phase 1 - MVP",
    "Phase 2 - Enhanced",
    "Phase 3 - Advanced"
)
$current = gh api "repos/$repoSlug/milestones?state=all" --jq '.[].title'
foreach ($milestone in $milestones) {
    if ($current -notcontains $milestone) {
        gh api "repos/$repoSlug/milestones" -f title="$milestone" -f description="Milestone cho dự án TMS"
        if ($LASTEXITCODE -ne 0) { throw "Could not create milestone $milestone" }
    } else {
        Write-Host "Milestone already exists: $milestone"
    }
}

Write-Host "Creating sample issues (existing titles are skipped)..."
$issues = @(
    @{ Title="[FEAT] FEAT-01 - Đăng ký môn học trực tuyến"; File="issue-seeds/FEAT-01.md"; Labels="feature,needs-analysis,NEED-01,P1-High"; Milestone="Phase 1 - MVP" },
    @{ Title="[UC] UC-DK-01 - Đăng ký môn học"; File="issue-seeds/UC-DK-01.md"; Labels="use-case,needs-analysis,P1-High"; Milestone="Phase 1 - MVP" },
    @{ Title="[SUPL] SUPL-P-01 - Hiệu năng đăng ký môn học"; File="issue-seeds/SUPL-P-01.md"; Labels="non-functional,FURPS-P,P1-High"; Milestone="Phase 1 - MVP" }
)
$existingTitles = gh issue list --repo $repoSlug --state all --limit 200 --json title --jq '.[].title'
foreach ($item in $issues) {
    if ($existingTitles -contains $item.Title) {
        Write-Host "Issue already exists: $($item.Title)"
    } else {
        gh issue create --repo $repoSlug --title $item.Title --body-file $item.File --label $item.Labels --milestone $item.Milestone
        if ($LASTEXITCODE -ne 0) { throw "Could not create issue $($item.Title)" }
    }
}

Write-Host ""
Write-Host "Done. Open: https://github.com/$repoSlug/issues"
Write-Host "Create the GitHub Project board manually using docs in README.md."
