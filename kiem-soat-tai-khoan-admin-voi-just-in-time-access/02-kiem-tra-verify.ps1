# Bài: Entra PIM: Kiểm soát tài khoản admin bằng just-in-time access
# Nguồn: https://www.khongkho.com/kiem-soat-tai-khoan-admin-voi-just-in-time-access/
# Phần: Kiểm tra (Verify)
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Module: Microsoft.Graph.Identity.Governance, Microsoft.Graph.Users
# Role: chính user đang được gán Eligible cho Global Administrator (đăng nhập bằng MFA)
Connect-MgGraph -Scopes "RoleAssignmentSchedule.ReadWrite.Directory","RoleEligibilitySchedule.Read.Directory","User.Read"

$gaRoleId = "62e90394-69f5-4237-9190-012177145e10"
$me = Get-MgUser -UserId (Get-MgContext).Account

$elig = @(Get-MgRoleManagementDirectoryRoleEligibilityScheduleInstance -All -Filter "principalId eq '$($me.Id)' and roleDefinitionId eq '$gaRoleId'")
if ($elig.Count -eq 0) {
    throw "$($me.UserPrincipalName) không có assignment Eligible cho Global Administrator."
}
if ($elig.Count -gt 1) {
    Write-Warning "Có $($elig.Count) assignment Eligible, dùng phạm vi '/' (toàn tenant)."
}

$params = @{
    action           = "selfActivate"
    principalId      = $me.Id
    roleDefinitionId = $gaRoleId
    directoryScopeId = "/"
    justification    = "Tạo user mới cho phòng kế toán theo ticket #1234"
    ticketInfo       = @{ ticketNumber = "1234"; ticketSystem = "Jira" }
    scheduleInfo     = @{
        startDateTime = (Get-Date).ToUniversalTime().ToString("o")
        expiration    = @{ type = "afterDuration"; duration = "PT4H" }
    }
}
$req = New-MgRoleManagementDirectoryRoleAssignmentScheduleRequest -BodyParameter $params
Write-Host "Trạng thái request: $($req.Status)"
# Kết quả mong đợi: Trạng thái request: PendingApproval (Global Administrator cần phê duyệt)
