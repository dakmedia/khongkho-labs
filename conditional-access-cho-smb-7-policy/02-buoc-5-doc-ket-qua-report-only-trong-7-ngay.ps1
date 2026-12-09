# Bài: Conditional Access cho SMB: 7 policy thay Security defaults
# Nguồn: https://www.khongkho.com/conditional-access-cho-smb-7-policy/
# Phần: Bước 5: Đọc kết quả report-only trong 7 ngày
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Module: Microsoft.Graph.Reports | Role: Reports Reader | Cần Entra ID P1 để đọc sign-in log qua Graph
Connect-MgGraph -Scopes "AuditLog.Read.All"

$since   = (Get-Date).ToUniversalTime().AddDays(-7).ToString("yyyy-MM-ddTHH:mm:ssZ")
$signIns = Get-MgAuditLogSignIn -Filter "createdDateTime ge $since" -All   # tenant đông user: giảm xuống 1-2 ngày

if (-not $signIns) {
    Write-Host "Không có sign-in nào trong khoảng thời gian này."
} else {
    # Ai sẽ bị chặn bởi từng policy nếu bật
    $signIns | ForEach-Object {
        $s = $_
        $s.AppliedConditionalAccessPolicies |
            Where-Object { $_.Result -eq "reportOnlyFailure" } |
            ForEach-Object {
                [PSCustomObject]@{
                    Policy  = $_.DisplayName
                    User    = $s.UserPrincipalName
                    App     = $s.AppDisplayName
                    Country = $s.Location.CountryOrRegion
                    Client  = $s.ClientAppUsed
                }
            }
    } | Group-Object Policy, User | Sort-Object Count -Descending |
        Select-Object Count, Name -First 30
}
# Kết quả mong đợi: bảng Count | Name, mỗi dòng là "tên policy, UPN" kèm số lần sẽ bị chặn nếu bật policy
