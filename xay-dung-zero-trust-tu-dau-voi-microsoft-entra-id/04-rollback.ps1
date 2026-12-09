# Bài: Microsoft Entra ID: Xây dựng nền tảng Zero Trust từ đầu
# Nguồn: https://www.khongkho.com/xay-dung-zero-trust-tu-dau-voi-microsoft-entra-id/
# Phần: Rollback
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Đưa CA001, CA003, CA011, CA012 đang On về Report-only (dùng khi bị chặn hàng loạt)
# Role cần: Conditional Access Administrator
Connect-MgGraph -Scopes "Policy.Read.All","Policy.ReadWrite.ConditionalAccess"

$policies = Get-MgIdentityConditionalAccessPolicy -All |
    Where-Object { $_.DisplayName -match '^CA0(01|03|11|12) ' -and $_.State -eq "enabled" }

if (-not $policies) {
    Write-Host "Không có policy nào trong bài này đang On."
} else {
    foreach ($p in $policies) {
        Update-MgIdentityConditionalAccessPolicy -ConditionalAccessPolicyId $p.Id -State "enabledForReportingButNotEnforced"
        Write-Host "Đã chuyển Report-only: $($p.DisplayName)"
    }
}
# Kết quả mong đợi: mỗi policy đang On được in ra một dòng "Đã chuyển Report-only: ..."
