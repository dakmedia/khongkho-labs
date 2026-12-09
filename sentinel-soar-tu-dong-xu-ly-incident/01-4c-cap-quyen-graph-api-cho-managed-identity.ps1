# Bài: Sentinel SOAR: Tự động chặn user, báo Teams và tạo ticket
# Nguồn: https://www.khongkho.com/sentinel-soar-tu-dong-xu-ly-incident/
# Phần: 4c. Cấp quyền Graph API cho Managed Identity
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Cấp app role Microsoft Graph (và Defender for Endpoint nếu cần) cho managed identity của playbook
# Role cần: Privileged Role Administrator (Entra ID)
# Module: Microsoft.Graph.Applications
Connect-MgGraph -Scopes "Application.Read.All", "AppRoleAssignment.ReadWrite.All"

# Tên Logic App, cũng là tên managed identity system-assigned
$playbookName = "Respond-Block-Compromised-User"
# Quyền Graph cho Playbook 2; với Enrich-Incident-With-Context dùng @("AuditLog.Read.All")
$graphRoles = @("User.Read.All", "User.EnableDisableAccount.All", "User.RevokeSessions.All")
# Quyền Defender for Endpoint; với Enrich-Incident-With-Context dùng @("Machine.Read.All")
$mdeRoles = @()

function Get-SingleServicePrincipal {
    param([string]$Filter, [string]$Label)
    $found = @(Get-MgServicePrincipal -Filter $Filter -All)
    if ($found.Count -eq 0) { throw "Không tìm thấy service principal: $Label" }
    if ($found.Count -gt 1) { throw "Có $($found.Count) service principal khớp '$Label'. Dùng Object ID thay cho tên." }
    return $found[0]
}

function Grant-AppRole {
    param($Principal, $ResourceSp, [string]$RoleValue)
    $role = $ResourceSp.AppRoles | Where-Object { $_.Value -eq $RoleValue -and $_.AllowedMemberTypes -contains "Application" }
    if (-not $role) { Write-Warning "Không có app role $RoleValue trên $($ResourceSp.DisplayName)"; return }
    $existing = Get-MgServicePrincipalAppRoleAssignment -ServicePrincipalId $Principal.Id -All |
        Where-Object { $_.AppRoleId -eq $role.Id -and $_.ResourceId -eq $ResourceSp.Id }
    if ($existing) { Write-Host "Đã có sẵn: $RoleValue"; return }
    New-MgServicePrincipalAppRoleAssignment -ServicePrincipalId $Principal.Id `
        -PrincipalId $Principal.Id -ResourceId $ResourceSp.Id -AppRoleId $role.Id | Out-Null
    Write-Host "Đã cấp: $RoleValue"
}

# Managed identity của playbook (lọc đúng loại ManagedIdentity)
$mi = @(Get-MgServicePrincipal -Filter "displayName eq '$playbookName'" -All |
    Where-Object { $_.ServicePrincipalType -eq "ManagedIdentity" })
if ($mi.Count -eq 0) { throw "Không thấy managed identity '$playbookName'. Kiểm tra Logic App > Identity > System assigned đã On." }
if ($mi.Count -gt 1) { throw "Có $($mi.Count) managed identity tên '$playbookName'. Dùng Object ID trong Logic App > Identity." }
$mi = $mi[0]

# Microsoft Graph: appId cố định của Microsoft Graph
$graphSp = Get-SingleServicePrincipal -Filter "appId eq '00000003-0000-0000-c000-000000000000'" -Label "Microsoft Graph"
foreach ($r in $graphRoles) { Grant-AppRole -Principal $mi -ResourceSp $graphSp -RoleValue $r }

# Defender for Endpoint: API hiển thị với tên WindowsDefenderATP
if ($mdeRoles.Count -gt 0) {
    $mdeSp = Get-SingleServicePrincipal -Filter "displayName eq 'WindowsDefenderATP'" -Label "WindowsDefenderATP"
    foreach ($r in $mdeRoles) { Grant-AppRole -Principal $mi -ResourceSp $mdeSp -RoleValue $r }
}

# Kết quả mong đợi: mỗi quyền in "Đã cấp" hoặc "Đã có sẵn"; Enterprise applications > managed identity > Permissions hiện đúng các quyền trên
