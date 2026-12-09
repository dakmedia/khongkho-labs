# Bài: Defender for Endpoint: Onboard thiết bị và bật ASR rules
# Nguồn: https://www.khongkho.com/defender-for-endpoint-onboard-asr-rules/
# Phần: Rollback: quay lại khi có sự cố
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Chạy trên máy bị chặn nhầm, Windows PowerShell mở bằng Run as administrator (không cần Graph)
# Ví dụ: đưa rule "Block Office applications from creating executable content" về Audit
$ruleId = "3b576869-a4ec-4529-8536-b80a7769e899"

$pref = Get-MpPreference
$current = @($pref.AttackSurfaceReductionRules_Ids) -contains $ruleId
if (-not $current) {
    Write-Warning "Rule $ruleId chưa có trên máy, không cần đổi."
} else {
    Add-MpPreference -AttackSurfaceReductionRules_Ids $ruleId -AttackSurfaceReductionRules_Actions AuditMode
    Write-Output "Đã đưa rule $ruleId về AuditMode. Nhớ sửa policy Intune, nếu không lần sync sau sẽ ghi đè."
}
# Kết quả mong đợi: chạy lại script kiểm tra ở phần Kiểm tra, rule này hiện Action 2
