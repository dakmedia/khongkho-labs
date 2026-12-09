# Bài: Passwordless: Triển khai passkey và MFA chống phishing
# Nguồn: https://www.khongkho.com/passwordless-va-phishing-resistant-mfa/
# Phần: Rollback
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Đưa CA010 về Report-only khi nhiều người bị chặn
# Role cần: Conditional Access Administrator
Connect-MgGraph -Scopes "Policy.Read.All","Policy.ReadWrite.ConditionalAccess"

$policies = @(Get-MgIdentityConditionalAccessPolicy -All | Where-Object { $_.DisplayName -like "CA010 *" })
if ($policies.Count -eq 0) {
    Write-Host "Không tìm thấy policy CA010."
} elseif ($policies.Count -gt 1) {
    throw "Có $($policies.Count) policy bắt đầu bằng CA010, kiểm tra lại tên trước khi chạy."
} else {
    $p = $policies[0]
    Update-MgIdentityConditionalAccessPolicy -ConditionalAccessPolicyId $p.Id -State "enabledForReportingButNotEnforced"
    Write-Host "Đã chuyển Report-only: $($p.DisplayName) lúc $((Get-Date).ToUniversalTime()) UTC"
}
# Kết quả mong đợi: "Đã chuyển Report-only: CA010 - Phishing-resistant MFA for high-risk users ..."
