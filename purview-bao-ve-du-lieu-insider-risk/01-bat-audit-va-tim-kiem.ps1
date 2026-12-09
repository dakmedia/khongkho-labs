# Bài: Microsoft Purview: Bảo vệ dữ liệu từ phân loại đến Insider Risk
# Nguồn: https://www.khongkho.com/purview-bao-ve-du-lieu-insider-risk/
# Phần: Bật Audit và tìm kiếm
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Kiểm tra unified audit log đã bật chưa (chỉ đọc)
# Module: ExchangeOnlineManagement | Role: Audit Logs (có trong role group Compliance Management, Organization Management)
Import-Module ExchangeOnlineManagement
$adminUpn = "lab-admin01@contoso.onmicrosoft.com"   # thay bằng UPN admin của bạn
Connect-ExchangeOnline -UserPrincipalName $adminUpn

$cfg = Get-AdminAuditLogConfig
if (-not $cfg) {
    Write-Host "Không đọc được cấu hình audit, kiểm tra lại quyền."
} elseif ($cfg.UnifiedAuditLogIngestionEnabled) {
    Write-Host "Audit đang bật."
} else {
    Write-Host "Audit đang tắt. Bật trong Purview portal (thẻ Audit) hoặc chạy: Set-AdminAuditLogConfig -UnifiedAuditLogIngestionEnabled `$true"
}

Disconnect-ExchangeOnline -Confirm:$false
# Kết quả mong đợi: "Audit đang bật."
