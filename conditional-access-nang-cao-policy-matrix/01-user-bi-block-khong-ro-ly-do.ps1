# Bài: Conditional Access nâng cao: Policy matrix và thiết bị compliant
# Nguồn: https://www.khongkho.com/conditional-access-nang-cao-policy-matrix/
# Phần: User bị block không rõ lý do
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Module: Microsoft.Graph.Identity.SignIns, Microsoft.Graph.Groups
# Role: Security Reader hoặc Global Reader
Connect-MgGraph -Scopes "Policy.Read.All","Group.Read.All"

$bg = @(Get-MgGroup -Filter "displayName eq 'CA-Exclude-BreakGlass'")
if ($bg.Count -ne 1) {
    Write-Warning "Tìm thấy $($bg.Count) nhóm CA-Exclude-BreakGlass, cần đúng 1 nhóm. Cột ExcludesBG sẽ để trống."
}

$policies = @(Get-MgIdentityConditionalAccessPolicy -All)
if ($policies.Count -eq 0) {
    Write-Host "Tenant chưa có Conditional Access policy nào."
} else {
    $rows = foreach ($p in ($policies | Sort-Object DisplayName)) {
        [PSCustomObject]@{
            Policy      = $p.DisplayName
            State       = $p.State
            Apps        = ($p.Conditions.Applications.IncludeApplications -join ",")
            Platforms   = ($p.Conditions.Platforms.IncludePlatforms -join ",")
            ClientApps  = ($p.Conditions.ClientAppTypes -join ",")
            Grant       = ($p.GrantControls.BuiltInControls -join ",")
            AppEnforced = $p.SessionControls.ApplicationEnforcedRestrictions.IsEnabled
            ExcludesBG  = if ($bg.Count -eq 1) { $p.Conditions.Users.ExcludeGroups -contains $bg[0].Id } else { $null }
        }
    }
    $rows | Format-Table -AutoSize
    $file = "ca-policy-matrix-{0}.csv" -f (Get-Date).ToUniversalTime().ToString("yyyyMMdd")
    $rows | Export-Csv -Path $file -NoTypeInformation -Encoding UTF8
    Write-Host "Đã xuất $($rows.Count) policy ra $file"
}
# Kết quả mong đợi: CA002, CA004, CA005, CA008 có ExcludesBG = True; CA005 có Platforms = windows,macOS; CA008 có AppEnforced = True
