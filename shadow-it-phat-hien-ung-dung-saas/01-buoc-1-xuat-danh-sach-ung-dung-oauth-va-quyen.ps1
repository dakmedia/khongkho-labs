# Bài: Shadow IT: Phát hiện ứng dụng OAuth và SaaS chưa được duyệt
# Nguồn: https://www.khongkho.com/shadow-it-phat-hien-ung-dung-saas/
# Phần: Bước 1: Xuất danh sách ứng dụng OAuth và quyền
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Xuất quyền delegated mà user hoặc admin đã cấp cho từng ứng dụng
# Role cần: Global Reader (chỉ đọc)
Connect-MgGraph -Scopes "Directory.Read.All","Application.Read.All"

$grants = @(Get-MgOauth2PermissionGrant -All)
if ($grants.Count -eq 0) {
    Write-Host "Tenant chưa có delegated permission grant nào."
    return
}

$spCache   = @{}
$userCache = @{}
$report = foreach ($g in $grants) {
    if (-not $spCache.ContainsKey($g.ClientId)) {
        $spCache[$g.ClientId] = Get-MgServicePrincipal -ServicePrincipalId $g.ClientId `
            -Property "id,appId,displayName,publisherName,verifiedPublisher" -ErrorAction SilentlyContinue
    }
    $sp = $spCache[$g.ClientId]

    $user = "Tất cả (admin consent)"
    if ($g.PrincipalId) {
        if (-not $userCache.ContainsKey($g.PrincipalId)) {
            $u = Get-MgUser -UserId $g.PrincipalId -Property "userPrincipalName" -ErrorAction SilentlyContinue
            $userCache[$g.PrincipalId] = if ($u) { $u.UserPrincipalName } else { "(user đã xóa) $($g.PrincipalId)" }
        }
        $user = $userCache[$g.PrincipalId]
    }

    [PSCustomObject]@{
        App         = $sp.DisplayName
        AppId       = $sp.AppId
        ClientId    = $g.ClientId       # Id của service principal, dùng ở Bước 3
        Publisher   = $sp.PublisherName
        Verified    = [bool]$sp.VerifiedPublisher.DisplayName
        ConsentType = $g.ConsentType    # AllPrincipals = admin consent, Principal = một user
        User        = $user
        Scopes      = "$($g.Scope)".Trim()
    }
}

$report | Export-Csv .\oauth-apps.csv -NoTypeInformation -Encoding UTF8
$report | Group-Object App | Sort-Object Count -Descending | Select-Object Count, Name -First 20
# Kết quả mong đợi: file oauth-apps.csv (mỗi dòng một grant) và bảng 20 ứng dụng có nhiều grant nhất
