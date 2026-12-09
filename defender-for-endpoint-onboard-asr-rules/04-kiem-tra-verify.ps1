# Bài: Defender for Endpoint: Onboard thiết bị và bật ASR rules
# Nguồn: https://www.khongkho.com/defender-for-endpoint-onboard-asr-rules/
# Phần: Kiểm tra (Verify)
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Module: Microsoft.Graph.DeviceManagement | Role: Intune Read Only Operator (Intune RBAC) hoặc Intune Administrator
Connect-MgGraph -Scopes "DeviceManagementManagedDevices.Read.All"

$deviceName = "LAB-WIN11-01"
$devices = @(Get-MgDeviceManagementManagedDevice -Filter "deviceName eq '$deviceName'" -All)

if ($devices.Count -eq 0) {
    Write-Warning "Không tìm thấy $deviceName trong Intune, máy chưa enroll hoặc sai tên."
} elseif ($devices.Count -gt 1) {
    Write-Warning "Có $($devices.Count) bản ghi trùng tên $deviceName, hãy dọn bản ghi cũ trong Intune trước khi kiểm tra."
    $devices | Select-Object Id, DeviceName, ComplianceState, LastSyncDateTime | Format-Table -AutoSize
} else {
    $d = $devices[0]
    $nowUtc = (Get-Date).ToUniversalTime()
    [pscustomobject]@{
        DeviceName      = $d.DeviceName
        ComplianceState = $d.ComplianceState
        LastSyncUtc     = $d.LastSyncDateTime.ToUniversalTime()
        HoursSinceSync  = [math]::Round(($nowUtc - $d.LastSyncDateTime.ToUniversalTime()).TotalHours, 1)
    }
}
# Kết quả mong đợi: ComplianceState là compliant khi risk score của máy là Clear hoặc Low, noncompliant khi Medium hoặc High
