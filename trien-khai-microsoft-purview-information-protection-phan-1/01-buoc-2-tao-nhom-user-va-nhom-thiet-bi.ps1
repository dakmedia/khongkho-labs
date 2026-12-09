# Bài: Purview Information Protection - Phần 1: Chuẩn bị thiết bị
# Nguồn: https://www.khongkho.com/trien-khai-microsoft-purview-information-protection-phan-1/
# Phần: Bước 2: Tạo nhóm user và nhóm thiết bị
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Tạo 3 nhóm POC (bỏ qua nếu đã có) và thêm user POC từ file CSV
# Role cần: Groups Administrator
Connect-MgGraph -Scopes "Group.ReadWrite.All","User.Read.All"

$groups = @(
    @{ Name = "POC-Users-Scope";     Rule = $null },
    @{ Name = "POC-Devices-Windows"; Rule = '(device.deviceOSType -eq "Windows")' },
    @{ Name = "POC-Devices-MacOS";   Rule = '(device.deviceOSType -eq "MacMDM")' }
)

foreach ($g in $groups) {
    $found = @(Get-MgGroup -Filter "displayName eq '$($g.Name)'" -All)
    if ($found.Count -gt 1) {
        Write-Warning ("Có {0} nhóm trùng tên {1}, kiểm tra tay trước khi chạy tiếp" -f $found.Count, $g.Name)
        continue
    }
    if ($found.Count -eq 1) {
        Write-Host ("Đã có, bỏ qua: {0}" -f $g.Name)
        continue
    }
    $params = @{
        DisplayName     = $g.Name
        MailEnabled     = $false
        MailNickname    = $g.Name.Replace("-", "").ToLower()
        SecurityEnabled = $true
        Description     = "Nhóm POC Intune, Defender và Purview"
    }
    if ($g.Rule) {
        $params.GroupTypes                    = @("DynamicMembership")
        $params.MembershipRule                = $g.Rule
        $params.MembershipRuleProcessingState = "On"
    }
    $new = New-MgGroup @params
    Write-Host ("Đã tạo: {0} ({1})" -f $new.DisplayName, $new.Id)
}

# Thêm user vào POC-Users-Scope (file poc-users.csv có cột UserPrincipalName)
$scope = @(Get-MgGroup -Filter "displayName eq 'POC-Users-Scope'" -All)
if ($scope.Count -ne 1) {
    Write-Warning ("Tìm thấy {0} nhóm POC-Users-Scope, bỏ qua bước thêm thành viên" -f $scope.Count)
} else {
    $members = @(Get-MgGroupMember -GroupId $scope[0].Id -All | Select-Object -ExpandProperty Id)
    foreach ($row in Import-Csv -Path ".\poc-users.csv") {
        $user = Get-MgUser -UserId $row.UserPrincipalName -ErrorAction SilentlyContinue
        if (-not $user) {
            Write-Warning ("Không tìm thấy user: {0}" -f $row.UserPrincipalName)
            continue
        }
        if ($members -contains $user.Id) {
            Write-Host ("Đã là thành viên: {0}" -f $row.UserPrincipalName)
            continue
        }
        New-MgGroupMember -GroupId $scope[0].Id -DirectoryObjectId $user.Id
        Write-Host ("Đã thêm: {0}" -f $row.UserPrincipalName)
    }
}
# Kết quả mong đợi: 3 dòng "Đã tạo: ..." ở lần chạy đầu, sau đó mỗi user POC một dòng "Đã thêm: ..."
