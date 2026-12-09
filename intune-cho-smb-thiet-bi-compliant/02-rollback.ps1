# Bài: Intune cho SMB: Thiết bị compliant, BitLocker, LAPS và CA005
# Nguồn: https://www.khongkho.com/intune-cho-smb-thiet-bi-compliant/
# Phần: Rollback
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Đưa CA005 về Report-only khi chặn nhầm
# Role cần: Conditional Access Administrator
Connect-MgGraph -Scopes "Policy.Read.All","Policy.ReadWrite.ConditionalAccess"

$policies = @(Get-MgIdentityConditionalAccessPolicy -All | Where-Object { $_.DisplayName -like "CA005 *" })
if ($policies.Count -eq 0) {
    Write-Host "Không tìm thấy policy CA005."
} elseif ($policies.Count -gt 1) {
    throw "Có $($policies.Count) policy bắt đầu bằng CA005, kiểm tra lại tên trước khi chạy."
} else {
    $p = $policies[0]
    Update-MgIdentityConditionalAccessPolicy -ConditionalAccessPolicyId $p.Id -State "enabledForReportingButNotEnforced"
    Write-Host "Đã chuyển Report-only: $($p.DisplayName) lúc $((Get-Date).ToUniversalTime()) UTC"
}
# Kết quả mong đợi: "Đã chuyển Report-only: CA005 - Require compliant device (Windows, macOS) ..."
