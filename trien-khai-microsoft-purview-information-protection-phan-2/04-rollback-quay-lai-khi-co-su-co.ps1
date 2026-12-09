# Bài: Purview Information Protection - Phần 2: Label và DLP
# Nguồn: https://www.khongkho.com/trien-khai-microsoft-purview-information-protection-phan-2/
# Phần: Rollback: quay lại khi có sự cố
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Rollback Phần 2: DLP về simulation, tắt auto-labeling, gỡ label HR khỏi label policy POC
# Role cần: Compliance Administrator
Import-Module ExchangeOnlineManagement
Connect-IPPSSession -UserPrincipalName admin@contoso.onmicrosoft.com   # thay bằng tài khoản admin của bạn

$dlp = @(Get-DlpCompliancePolicy | Where-Object { $_.Name -eq "Test Employee IDs" })
if ($dlp.Count -eq 1) {
    Set-DlpCompliancePolicy -Identity $dlp[0].Name -Mode TestWithoutNotifications
    Write-Host "DLP Test Employee IDs: đã về simulation"
} else {
    Write-Warning ("DLP: tìm thấy {0} policy Test Employee IDs, xử lý tay" -f $dlp.Count)
}

$auto = @(Get-AutoSensitivityLabelPolicy | Where-Object { $_.Name -eq "Employee data (HR) auto-labeling policy" })
if ($auto.Count -eq 1) {
    Set-AutoSensitivityLabelPolicy -Identity $auto[0].Name -Mode Disable
    Write-Host "Auto-labeling policy: đã tắt"
} else {
    Write-Warning ("Auto-labeling: tìm thấy {0} policy, xử lý tay" -f $auto.Count)
}

$lp = @(Get-LabelPolicy | Where-Object { $_.Name -eq "POC-Label-Policy" })
if ($lp.Count -eq 1) {
    Set-LabelPolicy -Identity $lp[0].Name -RemoveLabels "Employee data (HR)"
    Write-Host "Đã gỡ Employee data (HR) khỏi POC-Label-Policy"
} else {
    Write-Warning ("Label policy: tìm thấy {0} policy POC-Label-Policy, xử lý tay" -f $lp.Count)
}
Disconnect-ExchangeOnline -Confirm:$false
# Kết quả mong đợi: 3 dòng xác nhận; label biến khỏi Office của user POC trong vòng 24 giờ, nội dung đã gắn nhãn giữ nguyên
