# Bài: Endpoint DLP: Chặn upload dữ liệu lên Google Drive và Dropbox
# Nguồn: https://www.khongkho.com/chan-upload-du-lieu-nhay-cam-len-google-drive-dropbox/
# Phần: Rollback: quay lại khi có sự cố
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Đưa policy về simulation (có policy tip) khi chặn nhầm; đổi $cheDo thành "Disable" nếu muốn tắt hẳn
# Module: ExchangeOnlineManagement | Role: Compliance Administrator
$upn       = "lab-admin01@<tenant>.onmicrosoft.com"   # thay bằng tài khoản admin của bạn
$tenPolicy = "Block upload to third-party cloud"
$cheDo     = "TestWithNotifications"                   # Enable | TestWithNotifications | TestWithoutNotifications | Disable

Connect-IPPSSession -UserPrincipalName $upn
$policy = @(Get-DlpCompliancePolicy | Where-Object { $_.Name -eq $tenPolicy })

if ($policy.Count -ne 1) {
    Write-Host "Tìm thấy $($policy.Count) policy tên '$tenPolicy', cần đúng 1. Dừng lại."
} else {
    Set-DlpCompliancePolicy -Identity $policy[0].Name -Mode $cheDo
    Get-DlpCompliancePolicy -Identity $policy[0].Name | Format-List Name, Mode
}
Disconnect-ExchangeOnline -Confirm:$false
# Kết quả mong đợi: Mode = TestWithNotifications; sau khi đồng bộ (khoảng 1 giờ), upload không còn bị chặn nhưng vẫn được ghi nhận
