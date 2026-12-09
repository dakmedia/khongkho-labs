# Bài: Purview Information Protection - Phần 2: Label và DLP
# Nguồn: https://www.khongkho.com/trien-khai-microsoft-purview-information-protection-phan-2/
# Phần: Bước 1: Bật Audit log
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Kiểm tra và bật Unified Audit Log (chạy trong Exchange Online PowerShell)
# Role cần: Audit Logs (role group Organization Management)
Import-Module ExchangeOnlineManagement
Connect-ExchangeOnline -UserPrincipalName admin@contoso.onmicrosoft.com   # thay bằng tài khoản admin của bạn

$cfg = Get-AdminAuditLogConfig
if ($cfg.UnifiedAuditLogIngestionEnabled) {
    Write-Host "Audit đã bật, không cần làm gì."
} else {
    Set-AdminAuditLogConfig -UnifiedAuditLogIngestionEnabled $true
    Write-Host "Đã gửi lệnh bật audit, chờ tối đa 60 phút để có hiệu lực."
}
Get-AdminAuditLogConfig | Format-List UnifiedAuditLogIngestionEnabled
Disconnect-ExchangeOnline -Confirm:$false
# Kết quả mong đợi: UnifiedAuditLogIngestionEnabled : True
