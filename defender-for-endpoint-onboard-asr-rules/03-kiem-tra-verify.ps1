# Bài: Defender for Endpoint: Onboard thiết bị và bật ASR rules
# Nguồn: https://www.khongkho.com/defender-for-endpoint-onboard-asr-rules/
# Phần: Kiểm tra (Verify)
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Chạy trên LAB-WIN11-01 trong Windows PowerShell mở bằng Run as administrator (không cần Graph)
# 1. Sensor MDE (dịch vụ Sense) phải đang chạy
$sense = Get-Service -Name Sense -ErrorAction SilentlyContinue
if (-not $sense) {
    Write-Warning "Không thấy dịch vụ Sense, máy chưa có sensor MDE."
} else {
    Write-Output "Sense: $($sense.Status)"
}

# 2. Trạng thái Defender Antivirus
Get-MpComputerStatus |
    Select-Object AMRunningMode, RealTimeProtectionEnabled, BehaviorMonitorEnabled, IsTamperProtected

# 3. Liệt kê ASR rule và chế độ (0 Off, 1 Block, 2 Audit, 6 Warn)
$pref = Get-MpPreference
$ids  = @($pref.AttackSurfaceReductionRules_Ids | Where-Object { $_ })
$acts = @($pref.AttackSurfaceReductionRules_Actions)
if ($ids.Count -eq 0) {
    Write-Warning "Máy chưa nhận ASR rule nào, kiểm tra assignment của policy ASR Rules - Corp Devices."
} else {
    $n = [math]::Min($ids.Count, $acts.Count)
    0..($n - 1) | ForEach-Object {
        [pscustomobject]@{ RuleId = $ids[$_]; Action = $acts[$_] }
    } | Format-Table -AutoSize
}
# Kết quả mong đợi: Sense Running, AMRunningMode Normal, RealTimeProtectionEnabled True, mỗi GUID trong bảng ASR có Action 2 (giai đoạn 1) hoặc 1 (giai đoạn 2)
