# Bài: Shadow IT: Phát hiện ứng dụng OAuth và SaaS chưa được duyệt
# Nguồn: https://www.khongkho.com/shadow-it-phat-hien-ung-dung-saas/
# Phần: Bước 2: Xếp hạng rủi ro
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Lần đăng nhập gần nhất của từng service principal (API beta)
# Role cần: Reports Reader hoặc Security Reader. Module: Microsoft.Graph.Beta.Reports
Connect-MgGraph -Scopes "AuditLog.Read.All"

$activity = @(Get-MgBetaReportServicePrincipalSignInActivity -All)
if ($activity.Count -eq 0) {
    Write-Host "Không có dữ liệu sign-in activity cho service principal nào."
    return
}

$cutoff = (Get-Date).ToUniversalTime().AddDays(-90)
$rows = $activity | Select-Object AppId,
    @{ n = "LastSignInUtc";  e = { $_.LastSignInActivity.LastSignInDateTime } },
    @{ n = "KhongDung90Ngay"; e = { (-not $_.LastSignInActivity.LastSignInDateTime) -or ($_.LastSignInActivity.LastSignInDateTime -lt $cutoff) } }

$rows | Export-Csv .\app-last-signin.csv -NoTypeInformation -Encoding UTF8
$idle = @($rows | Where-Object { $_.KhongDung90Ngay })
Write-Host "Số ứng dụng không đăng nhập trong 90 ngày: $($idle.Count)"
# Kết quả mong đợi: file app-last-signin.csv; ghép với oauth-apps.csv theo cột AppId để thấy app còn quyền nhưng không còn dùng
