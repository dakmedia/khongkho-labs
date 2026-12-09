# Bài: Microsoft Purview: Bảo vệ dữ liệu từ phân loại đến Insider Risk
# Nguồn: https://www.khongkho.com/purview-bao-ve-du-lieu-insider-risk/
# Phần: Kiểm tra (Verify)
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Kiểm tra label, auto-labeling policy và DLP policy của bài (chỉ đọc)
# Module: ExchangeOnlineManagement | Role: Compliance Administrator hoặc Compliance Data Administrator
Import-Module ExchangeOnlineManagement
$adminUpn = "lab-admin01@contoso.onmicrosoft.com"   # thay bằng UPN admin của bạn
Connect-IPPSSession -UserPrincipalName $adminUpn

$labelNames = @("Confidential", "Finance", "Highly Confidential")
$labels = @(Get-Label | Where-Object { $_.DisplayName -in $labelNames })
Write-Host "Số label tìm thấy: $($labels.Count) (mong đợi ít nhất 3)"

$checks = @(
    @{ Type = "Auto-labeling"; Items = @(Get-AutoSensitivityLabelPolicy | Where-Object { $_.Name -eq "Auto-label Confidential Finance documents" }) },
    @{ Type = "DLP"; Items = @(Get-DlpCompliancePolicy | Where-Object { $_.Name -like "DLP - Block*" }) }
)

foreach ($c in $checks) {
    if ($c.Items.Count -eq 0) {
        Write-Host "$($c.Type): chưa có policy nào khớp tên trong bài."
    } else {
        Write-Host "$($c.Type): tìm thấy $($c.Items.Count) policy."
        foreach ($i in $c.Items) { Write-Host "  $($i.Name) | Mode: $($i.Mode)" }
    }
}

Disconnect-ExchangeOnline -Confirm:$false
# Kết quả mong đợi: ít nhất 3 label; 1 auto-labeling policy (Mode = TestWithoutNotifications khi đang simulation, Enable khi đã bật);
# 2 DLP policy với Mode tương ứng
