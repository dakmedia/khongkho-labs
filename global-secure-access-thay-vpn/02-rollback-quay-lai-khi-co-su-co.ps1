# Bài: Global Secure Access: Thay VPN, lọc web và bảo vệ truy cập AI
# Nguồn: https://www.khongkho.com/global-secure-access-thay-vpn/
# Phần: Rollback: quay lại khi có sự cố
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Đưa các policy CA của GSA (CA010, CA011) đang On về Report-only
# Module: Microsoft.Graph.Identity.SignIns | Role cần: Conditional Access Administrator
Connect-MgGraph -Scopes "Policy.Read.All","Policy.ReadWrite.ConditionalAccess"

$policies = Get-MgIdentityConditionalAccessPolicy -All |
    Where-Object { $_.DisplayName -like "CA01*-GSA-*" -and $_.State -eq "enabled" }

if (-not $policies) {
    Write-Host "Không có policy CA01x-GSA nào đang On."
} else {
    foreach ($p in $policies) {
        Update-MgIdentityConditionalAccessPolicy -ConditionalAccessPolicyId $p.Id -State "enabledForReportingButNotEnforced"
        Write-Host "Đã chuyển Report-only: $($p.DisplayName)"
    }
}
# Kết quả mong đợi: mỗi policy CA01x-GSA đang On được in ra một dòng "Đã chuyển Report-only: ..."
