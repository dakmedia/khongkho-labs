# Bài: Intune cho SMB: Thiết bị compliant, BitLocker, LAPS và CA005
# Nguồn: https://www.khongkho.com/intune-cho-smb-thiet-bi-compliant/
# Phần: Kiểm tra (Verify)
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Module: Microsoft.Graph.DeviceManagement, Microsoft.Graph.Identity.SignIns
# Role: Intune Administrator (hoặc role Intune chỉ đọc thiết bị) + Cloud Device Administrator,
#       Helpdesk Administrator, Security Reader hoặc Global Reader để đọc thông tin khóa BitLocker
Connect-MgGraph -Scopes "DeviceManagementManagedDevices.Read.All","BitlockerKey.ReadBasic.All"

$devices = @(Get-MgDeviceManagementManagedDevice -All -Filter "operatingSystem eq 'Windows'")
if ($devices.Count -eq 0) {
    Write-Host "Chưa có máy Windows nào được Intune quản lý."
} else {
    $rows = foreach ($d in $devices) {
        $keys = @()
        if ($d.AzureAdDeviceId -and $d.AzureAdDeviceId -ne "00000000-0000-0000-0000-000000000000") {
            $keys = @(Get-MgInformationProtectionBitlockerRecoveryKey -All -Filter "deviceId eq '$($d.AzureAdDeviceId)'")
        }
        [PSCustomObject]@{
            May        = $d.DeviceName
            User       = $d.UserPrincipalName
            OS         = $d.OsVersion
            Compliance = $d.ComplianceState      # compliant, noncompliant, inGracePeriod, ...
            MaHoa      = $d.IsEncrypted
            SoKhoa     = $keys.Count
            SyncUtc    = $d.LastSyncDateTime
        }
    }
    $rows | Sort-Object Compliance, May | Format-Table -AutoSize
    $canXuLy = @($rows | Where-Object { $_.Compliance -ne "compliant" -or $_.SoKhoa -eq 0 })
    Write-Host "Số máy cần xử lý trước khi bật CA005: $($canXuLy.Count) (kiểm tra lúc $((Get-Date).ToUniversalTime()) UTC)"
}
# Kết quả mong đợi: mọi máy có Compliance = compliant và SoKhoa từ 1 trở lên; số máy cần xử lý = 0
