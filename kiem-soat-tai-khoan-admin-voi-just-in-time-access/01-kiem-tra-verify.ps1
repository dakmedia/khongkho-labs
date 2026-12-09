# Bài: Entra PIM: Kiểm soát tài khoản admin bằng just-in-time access
# Nguồn: https://www.khongkho.com/kiem-soat-tai-khoan-admin-voi-just-in-time-access/
# Phần: Kiểm tra (Verify)
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Module: Microsoft.Graph.Identity.Governance, Microsoft.Graph.Users
# Role: Global Reader, Security Reader hoặc Privileged Role Administrator
Connect-MgGraph -Scopes "RoleEligibilitySchedule.Read.Directory","RoleAssignmentSchedule.Read.Directory","User.Read.All"

$gaRoleId = "62e90394-69f5-4237-9190-012177145e10"   # Global Administrator, ID giống nhau trên mọi tenant

$eligible = @(Get-MgRoleManagementDirectoryRoleEligibilityScheduleInstance -All -Filter "roleDefinitionId eq '$gaRoleId'")
$active   = @(Get-MgRoleManagementDirectoryRoleAssignmentScheduleInstance -All -Filter "roleDefinitionId eq '$gaRoleId'")

function Get-TenNguoiDung($id) {
    $u = Get-MgUser -UserId $id -ErrorAction SilentlyContinue
    if ($u) { return $u.UserPrincipalName } else { return "$id (không phải user)" }
}

$rows = @()
foreach ($i in $eligible) {
    $rows += [PSCustomObject]@{
        Principal = Get-TenNguoiDung $i.PrincipalId
        Loai      = "Eligible"
        HetHanUtc = if ($i.EndDateTime) { $i.EndDateTime } else { "Permanent" }
    }
}
foreach ($i in $active) {
    $rows += [PSCustomObject]@{
        Principal = Get-TenNguoiDung $i.PrincipalId
        Loai      = "Active ($($i.AssignmentType))"   # Assigned = gán cố định, Activated = đang activate qua PIM
        HetHanUtc = if ($i.EndDateTime) { $i.EndDateTime } else { "Permanent" }
    }
}

if ($rows.Count -eq 0) {
    Write-Host "Không có ai được gán Global Administrator. Kiểm tra lại quyền đọc của tài khoản đang chạy script."
} else {
    $rows | Sort-Object Loai, Principal | Format-Table -AutoSize
    Write-Host "Giờ hiện tại (UTC): $((Get-Date).ToUniversalTime())"
}
# Kết quả mong đợi: chỉ bg-admin01, bg-admin02 là "Active (Assigned)" + Permanent; các admin khác là Eligible có ngày hết hạn
