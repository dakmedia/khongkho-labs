# Bài: Microsoft Entra ID: Xây dựng nền tảng Zero Trust từ đầu
# Nguồn: https://www.khongkho.com/xay-dung-zero-trust-tu-dau-voi-microsoft-entra-id/
# Phần: Bước 1: Tạo tài khoản break-glass trước khi làm bất cứ thứ gì
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Module: Microsoft.Graph.Groups, Microsoft.Graph.Users | Role: Groups Administrator hoặc User Administrator
Connect-MgGraph -Scopes "Group.ReadWrite.All","User.Read.All"

$groupName = "CA-Exclude-BreakGlass"
$bgUpns    = @("bg-admin01@<tenant>.onmicrosoft.com", "bg-admin02@<tenant>.onmicrosoft.com")  # thay <tenant>

$groups = @(Get-MgGroup -Filter "displayName eq '$groupName'")
if ($groups.Count -gt 1) {
    throw "Có $($groups.Count) nhóm trùng tên $groupName. Xóa hoặc đổi tên nhóm thừa trước khi chạy lại."
} elseif ($groups.Count -eq 1) {
    $group = $groups[0]
    Write-Host "Đã có nhóm: $groupName"
} else {
    $group = New-MgGroup -DisplayName $groupName -MailEnabled:$false -MailNickname "ca-exclude-breakglass" -SecurityEnabled
    Write-Host "Đã tạo nhóm: $groupName ($($group.Id))"
}

$memberIds = @(Get-MgGroupMember -GroupId $group.Id -All | Select-Object -ExpandProperty Id)
foreach ($upn in $bgUpns) {
    $user = Get-MgUser -UserId $upn -ErrorAction SilentlyContinue
    if (-not $user) {
        Write-Warning "Không tìm thấy $upn, kiểm tra lại tên tài khoản"
        continue
    }
    if ($memberIds -contains $user.Id) {
        Write-Host "Đã là thành viên: $upn"
    } else {
        New-MgGroupMember -GroupId $group.Id -DirectoryObjectId $user.Id
        Write-Host "Đã thêm: $upn"
    }
}
# Kết quả mong đợi: nhóm CA-Exclude-BreakGlass có đúng 2 thành viên là bg-admin01 và bg-admin02
