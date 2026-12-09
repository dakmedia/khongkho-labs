# Bài: Conditional Access cho SMB: 7 policy thay Security defaults
# Nguồn: https://www.khongkho.com/conditional-access-cho-smb-7-policy/
# Phần: Rollback: quay lại khi có sự cố
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Đưa mọi policy CA00x đang On về Report-only (dùng khi bị chặn hàng loạt)
# Role cần: Conditional Access Administrator
Connect-MgGraph -Scopes "Policy.Read.All","Policy.ReadWrite.ConditionalAccess"

$policies = Get-MgIdentityConditionalAccessPolicy -All |
    Where-Object { $_.DisplayName -like "CA00*" -and $_.State -eq "enabled" }

if (-not $policies) {
    Write-Host "Không có policy CA00x nào đang On."
} else {
    foreach ($p in $policies) {
        Update-MgIdentityConditionalAccessPolicy -ConditionalAccessPolicyId $p.Id -State "enabledForReportingButNotEnforced"
        Write-Host "Đã chuyển Report-only: $($p.DisplayName)"
    }
}
# Kết quả mong đợi: mỗi policy đang On được in ra một dòng "Đã chuyển Report-only: ..."
