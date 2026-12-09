# Bài: Microsoft Entra ID: Xây dựng nền tảng Zero Trust từ đầu
# Nguồn: https://www.khongkho.com/xay-dung-zero-trust-tu-dau-voi-microsoft-entra-id/
# Phần: Bước 5: Tắt Security defaults, bật Conditional Access
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Module: Microsoft.Graph.Identity.SignIns | Role: Security Reader hoặc Global Reader trở lên
Connect-MgGraph -Scopes "Policy.Read.All"

$policies = Get-MgIdentityConditionalAccessPolicy -All | Where-Object { $_.DisplayName -like "CA0*" }
if (-not $policies) {
    Write-Host "Chưa có policy nào bắt đầu bằng CA0."
} else {
    $policies | Sort-Object DisplayName | Format-Table DisplayName, State -AutoSize
}
# Kết quả mong đợi: CA001 = enabled; CA003 = enabled (khi admin đã có passkey) hoặc enabledForReportingButNotEnforced
