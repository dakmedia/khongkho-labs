# Bài: Conditional Access nâng cao: Policy matrix và thiết bị compliant
# Nguồn: https://www.khongkho.com/conditional-access-nang-cao-policy-matrix/
# Phần: Rollback
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Đưa CA002, CA004, CA005, CA008 đang On về Report-only
# Role cần: Conditional Access Administrator
Connect-MgGraph -Scopes "Policy.Read.All","Policy.ReadWrite.ConditionalAccess"

$policies = Get-MgIdentityConditionalAccessPolicy -All |
    Where-Object { $_.DisplayName -match '^CA00(2|4|5|8) ' -and $_.State -eq "enabled" }

if (-not $policies) {
    Write-Host "Không có policy nào trong bài này đang On."
} else {
    foreach ($p in $policies) {
        Update-MgIdentityConditionalAccessPolicy -ConditionalAccessPolicyId $p.Id -State "enabledForReportingButNotEnforced"
        Write-Host "Đã chuyển Report-only: $($p.DisplayName)"
    }
}
# Kết quả mong đợi: mỗi policy đang On được in ra một dòng "Đã chuyển Report-only: ..."
