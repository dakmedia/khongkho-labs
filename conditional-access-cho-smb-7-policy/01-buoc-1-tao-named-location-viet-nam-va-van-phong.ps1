# Bài: Conditional Access cho SMB: 7 policy thay Security defaults
# Nguồn: https://www.khongkho.com/conditional-access-cho-smb-7-policy/
# Phần: Bước 1: Tạo named location Việt Nam và văn phòng
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Role cần: Conditional Access Administrator
Connect-MgGraph -Scopes "Policy.Read.All","Policy.ReadWrite.ConditionalAccess"

$locations = @(
    @{
        "@odata.type"                     = "#microsoft.graph.countryNamedLocation"
        displayName                       = "Viet Nam"
        countriesAndRegions               = @("VN")
        includeUnknownCountriesAndRegions = $false
        countryLookupMethod               = "clientIpAddress"
    },
    @{
        "@odata.type" = "#microsoft.graph.ipNamedLocation"
        displayName   = "Van phong Ho Chi Minh"
        isTrusted     = $true
        ipRanges      = @(@{ "@odata.type" = "#microsoft.graph.iPv4CidrRange"; cidrAddress = "203.0.113.10/32" })  # thay bằng IP thật
    }
)

foreach ($loc in $locations) {
    $existing = Get-MgIdentityConditionalAccessNamedLocation -Filter "displayName eq '$($loc.displayName)'"
    if ($existing) {
        Write-Host "Đã có, bỏ qua: $($loc.displayName)"
    } else {
        $new = New-MgIdentityConditionalAccessNamedLocation -BodyParameter $loc
        Write-Host "Đã tạo: $($new.DisplayName) ($($new.Id))"
    }
}
# Kết quả mong đợi: 2 dòng "Đã tạo: ..." ở lần chạy đầu, "Đã có, bỏ qua: ..." ở các lần sau
