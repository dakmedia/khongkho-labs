# Bài: Microsoft 365 Business Premium: 6 bước bảo mật nền tảng
# Nguồn: https://www.khongkho.com/microsoft-365-business-premium-tinh-nang-bao-mat/
# Phần: Bước 6: Bật Audit log và email thông báo incident
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Kiểm tra và bật Unified Audit Log
# Role cần: Audit Logs trong Exchange Online (có sẵn trong nhóm Organization Management)
Connect-ExchangeOnline

$cfg = Get-AdminAuditLogConfig
if ($cfg.UnifiedAuditLogIngestionEnabled) {
    Write-Host "Audit log đã bật."
} else {
    Write-Host "Audit log đang tắt, tiến hành bật."
    Set-AdminAuditLogConfig -UnifiedAuditLogIngestionEnabled $true
}
# Kết quả mong đợi: "Audit log đã bật." Nếu vừa bật, chờ tối đa 60 phút rồi chạy lại để xác nhận giá trị True
