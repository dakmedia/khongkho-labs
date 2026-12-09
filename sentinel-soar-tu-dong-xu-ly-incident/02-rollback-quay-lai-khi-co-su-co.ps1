# Bài: Sentinel SOAR: Tự động chặn user, báo Teams và tạo ticket
# Nguồn: https://www.khongkho.com/sentinel-soar-tu-dong-xu-ly-incident/
# Phần: Rollback: quay lại khi có sự cố
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Bật lại tài khoản bị playbook khóa nhầm, tùy chọn thu hồi app role của managed identity
# Role cần: User Administrator (user thường) hoặc Privileged Authentication Administrator (nếu là admin);
#           Privileged Role Administrator nếu thu hồi app role
# Module: Microsoft.Graph.Users, Microsoft.Graph.Applications
Connect-MgGraph -Scopes "User.Read.All", "User.EnableDisableAccount.All", "Application.Read.All", "AppRoleAssignment.ReadWrite.All"

$upn = "lab-user01@<tenant>.onmicrosoft.com"
$playbookName = "Respond-Block-Compromised-User"
$removeRoles = $false   # đổi thành $true để thu hồi toàn bộ app role của managed identity

$user = @(Get-MgUser -Filter "userPrincipalName eq '$upn'" -Property Id, UserPrincipalName, AccountEnabled)
if ($user.Count -eq 0) { throw "Không tìm thấy user $upn" }
if ($user.Count -gt 1) { throw "Có $($user.Count) user khớp $upn, kiểm tra lại UPN" }
$user = $user[0]

if ($user.AccountEnabled) {
    Write-Host "$upn đang ở trạng thái enabled, không cần làm gì"
} else {
    Update-MgUser -UserId $user.Id -AccountEnabled:$true
    Write-Host "Đã bật lại $upn lúc $((Get-Date).ToUniversalTime().ToString('u'))"
}
$check = Get-MgUser -UserId $user.Id -Property AccountEnabled
Write-Host "AccountEnabled hiện tại: $($check.AccountEnabled)"

if ($removeRoles) {
    $mi = @(Get-MgServicePrincipal -Filter "displayName eq '$playbookName'" -All |
        Where-Object { $_.ServicePrincipalType -eq "ManagedIdentity" })
    if ($mi.Count -ne 1) { throw "Cần đúng 1 managed identity tên '$playbookName', đang thấy $($mi.Count)" }
    $assignments = @(Get-MgServicePrincipalAppRoleAssignment -ServicePrincipalId $mi[0].Id -All)
    foreach ($a in $assignments) {
        Remove-MgServicePrincipalAppRoleAssignment -ServicePrincipalId $mi[0].Id -AppRoleAssignmentId $a.Id
        Write-Host "Đã thu hồi app role $($a.AppRoleId) trên $($a.ResourceDisplayName)"
    }
}

# Kết quả mong đợi: "AccountEnabled hiện tại: True"; nếu $removeRoles = $true, mỗi app role của managed identity in một dòng "Đã thu hồi"
