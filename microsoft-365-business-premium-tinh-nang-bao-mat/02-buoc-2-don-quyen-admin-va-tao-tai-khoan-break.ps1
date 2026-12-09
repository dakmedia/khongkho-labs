# Bài: Microsoft 365 Business Premium: 6 bước bảo mật nền tảng
# Nguồn: https://www.khongkho.com/microsoft-365-business-premium-tinh-nang-bao-mat/
# Phần: Bước 2: Dọn quyền admin và tạo tài khoản break-glass
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Tạo nhóm CA-Exclude-BreakGlass và thêm 2 tài khoản break-glass
# Role cần: Groups Administrator hoặc User Administrator
Connect-MgGraph -Scopes "Group.ReadWrite.All","GroupMember.ReadWrite.All","User.Read.All"

$groupName = "CA-Exclude-BreakGlass"
$bgUpns = @("bg-admin01@contoso.onmicrosoft.com", "bg-admin02@contoso.onmicrosoft.com")  # thay bằng tên tenant thật

$groups = @(Get-MgGroup -Filter "displayName eq '$groupName'")
if ($groups.Count -gt 1) {
    Write-Host "Có $($groups.Count) nhóm trùng tên $groupName. Dọn trùng trước khi chạy tiếp."
    return
}
if ($groups.Count -eq 1) {
    $group = $groups[0]
    Write-Host "Đã có nhóm: $groupName ($($group.Id))"
} else {
    $group = New-MgGroup -DisplayName $groupName -MailEnabled:$false -MailNickname "ca-exclude-breakglass" `
        -SecurityEnabled -Description "Chỉ chứa tài khoản break-glass, được loại trừ khỏi mọi policy Conditional Access"
    Write-Host "Đã tạo nhóm: $groupName ($($group.Id))"
}

$memberIds = @(Get-MgGroupMember -GroupId $group.Id -All | Select-Object -ExpandProperty Id)
foreach ($upn in $bgUpns) {
    $user = Get-MgUser -UserId $upn -ErrorAction SilentlyContinue
    if (-not $user) {
        Write-Host "Không tìm thấy $upn. Tạo tài khoản trước rồi chạy lại."
        continue
    }
    if ($memberIds -contains $user.Id) {
        Write-Host "Đã là thành viên: $upn"
    } else {
        New-MgGroupMember -GroupId $group.Id -DirectoryObjectId $user.Id
        Write-Host "Đã thêm: $upn"
    }
}
# Kết quả mong đợi: nhóm CA-Exclude-BreakGlass có đúng 2 thành viên bg-admin01 và bg-admin02
