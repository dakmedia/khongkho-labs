# Bài: Shadow IT: Phát hiện ứng dụng OAuth và SaaS chưa được duyệt
# Nguồn: https://www.khongkho.com/shadow-it-phat-hien-ung-dung-saas/
# Phần: Bước 3: Thu hồi ứng dụng nguy hiểm
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Gỡ toàn bộ delegated permission grant của một ứng dụng và tắt đăng nhập, có sao lưu để rollback
# Role cần: Cloud Application Administrator
Connect-MgGraph -Scopes "DelegatedPermissionGrant.ReadWrite.All","Application.ReadWrite.All"

$appName = "Tên ứng dụng cần thu hồi"   # lấy từ cột App trong oauth-apps.csv
$sps = @(Get-MgServicePrincipal -Filter "displayName eq '$appName'")
if ($sps.Count -eq 0) {
    Write-Host "Không tìm thấy ứng dụng: $appName"
    return
}
if ($sps.Count -gt 1) {
    Write-Host "Có $($sps.Count) ứng dụng trùng tên. Chọn đúng ClientId trong oauth-apps.csv:"
    $sps | Select-Object Id, AppId, DisplayName | Format-Table -AutoSize
    return
}
$sp = $sps[0]

$grants = @(Get-MgOauth2PermissionGrant -Filter "clientId eq '$($sp.Id)'" -All)
if ($grants.Count -eq 0) {
    Write-Host "Ứng dụng không còn delegated grant nào."
} else {
    $backup = ".\revoked-grants-$($sp.AppId).csv"
    $grants | Select-Object Id, ClientId, ConsentType, PrincipalId, ResourceId, Scope |
        Export-Csv $backup -NoTypeInformation -Encoding UTF8
    foreach ($g in $grants) {
        Remove-MgOauth2PermissionGrant -OAuth2PermissionGrantId $g.Id
    }
    Write-Host "Đã gỡ $($grants.Count) grant. File sao lưu: $backup"
}

Update-MgServicePrincipal -ServicePrincipalId $sp.Id -AccountEnabled:$false
Write-Host "Đã tắt đăng nhập cho: $($sp.DisplayName)"
# Kết quả mong đợi: "Đã gỡ N grant", file revoked-grants-<AppId>.csv được tạo, ứng dụng ở trạng thái tắt đăng nhập
