# Bài: Microsoft Entra ID: Xây dựng nền tảng Zero Trust từ đầu
# Nguồn: https://www.khongkho.com/xay-dung-zero-trust-tu-dau-voi-microsoft-entra-id/
# Phần: Kiểm tra (Verify)
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Module: Microsoft.Graph.Reports | Role: Reports Reader | Cần Entra ID P1 để đọc sign-in log qua Graph
Connect-MgGraph -Scopes "AuditLog.Read.All"

$upn     = "lab-user01@<tenant>.onmicrosoft.com"   # thay <tenant>
$since   = (Get-Date).ToUniversalTime().AddHours(-24).ToString("yyyy-MM-ddTHH:mm:ssZ")
$signIns = Get-MgAuditLogSignIn -Filter "userPrincipalName eq '$upn' and createdDateTime ge $since" -All

if (-not $signIns) {
    Write-Host "Không có sign-in nào của $upn trong 24 giờ qua (giờ UTC)."
} else {
    $signIns | ForEach-Object {
        $s = $_
        $s.AppliedConditionalAccessPolicies |
            Where-Object { $_.DisplayName -like "CA0*" } |
            ForEach-Object {
                [PSCustomObject]@{
                    TimeUtc = $s.CreatedDateTime
                    App     = $s.AppDisplayName
                    Policy  = $_.DisplayName
                    Result  = $_.Result
                }
            }
    } | Format-Table -AutoSize
}
# Kết quả mong đợi: các dòng CA001 có Result = success (hoặc reportOnlySuccess khi policy còn Report-only)
