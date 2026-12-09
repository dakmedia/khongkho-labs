# Bài: Shadow IT: Phát hiện ứng dụng OAuth và SaaS chưa được duyệt
# Nguồn: https://www.khongkho.com/shadow-it-phat-hien-ung-dung-saas/
# Phần: Rollback: quay lại khi có sự cố
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Tạo lại grant đã gỡ từ file sao lưu và bật lại đăng nhập cho ứng dụng
# Role cần: Cloud Application Administrator
Connect-MgGraph -Scopes "DelegatedPermissionGrant.ReadWrite.All","Application.ReadWrite.All"

$backup = ".\revoked-grants-00000000-0000-0000-0000-000000000000.csv"   # thay bằng file do script Bước 3 tạo
if (-not (Test-Path $backup)) {
    Write-Host "Không thấy file sao lưu: $backup"
    return
}
$rows = @(Import-Csv $backup)
if ($rows.Count -eq 0) {
    Write-Host "File sao lưu rỗng, không có grant nào để tạo lại."
    return
}

foreach ($r in $rows) {
    $body = @{
        clientId    = $r.ClientId
        consentType = $r.ConsentType
        resourceId  = $r.ResourceId
        scope       = $r.Scope
    }
    if ($r.ConsentType -eq "Principal") {
        $body.principalId = $r.PrincipalId
    }
    New-MgOauth2PermissionGrant -BodyParameter $body | Out-Null
    Write-Host "Đã tạo lại grant: $($r.ConsentType) $($r.PrincipalId) -> $($r.Scope)"
}

Update-MgServicePrincipal -ServicePrincipalId $rows[0].ClientId -AccountEnabled:$true
Write-Host "Đã bật lại đăng nhập cho service principal $($rows[0].ClientId)"
# Kết quả mong đợi: mỗi dòng trong file sao lưu in ra một dòng "Đã tạo lại grant", ứng dụng đăng nhập lại được
