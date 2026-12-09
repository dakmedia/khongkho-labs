# Bài: Entra PIM: Kiểm soát tài khoản admin bằng just-in-time access
# Nguồn: https://www.khongkho.com/kiem-soat-tai-khoan-admin-voi-just-in-time-access/
# Phần: Rollback
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Đưa 1 admin từ Eligible về Active vĩnh viễn cho Global Administrator
# Role: Privileged Role Administrator (đăng nhập bằng MFA)
Connect-MgGraph -Scopes "RoleAssignmentSchedule.ReadWrite.Directory","RoleEligibilitySchedule.ReadWrite.Directory","User.Read.All"

$upn      = "lab-admin01@<tenant>.onmicrosoft.com"   # thay <tenant>
$gaRoleId = "62e90394-69f5-4237-9190-012177145e10"

$users = @(Get-MgUser -Filter "userPrincipalName eq '$upn'")
if ($users.Count -ne 1) {
    throw "Tìm thấy $($users.Count) user với UPN $upn, cần đúng 1."
}
$u = $users[0]

# 1. Gán lại Active, không hết hạn
New-MgRoleManagementDirectoryRoleAssignmentScheduleRequest -BodyParameter @{
    action           = "adminAssign"
    principalId      = $u.Id
    roleDefinitionId = $gaRoleId
    directoryScopeId = "/"
    justification    = "Rollback PIM: trả lại quyền Active"
    scheduleInfo     = @{
        startDateTime = (Get-Date).ToUniversalTime().ToString("o")
        expiration    = @{ type = "noExpiration" }
    }
} | Out-Null

# 2. Gỡ assignment Eligible
New-MgRoleManagementDirectoryRoleEligibilityScheduleRequest -BodyParameter @{
    action           = "adminRemove"
    principalId      = $u.Id
    roleDefinitionId = $gaRoleId
    directoryScopeId = "/"
    justification    = "Rollback PIM: gỡ Eligible"
} | Out-Null

Write-Host "Đã đưa $upn về Active vĩnh viễn cho Global Administrator"
# Kết quả mong đợi: chạy lại script liệt kê ở phần Kiểm tra, $upn hiện "Active (Assigned)" + Permanent
