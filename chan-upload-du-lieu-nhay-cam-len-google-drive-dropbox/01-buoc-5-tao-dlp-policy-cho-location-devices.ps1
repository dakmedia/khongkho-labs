# Bài: Endpoint DLP: Chặn upload dữ liệu lên Google Drive và Dropbox
# Nguồn: https://www.khongkho.com/chan-upload-du-lieu-nhay-cam-len-google-drive-dropbox/
# Phần: Bước 5: Tạo DLP policy cho location Devices
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Kiểm tra policy và rule vừa tạo (chỉ đọc, không thay đổi gì)
# Module: ExchangeOnlineManagement | Role: Compliance Administrator hoặc Compliance Data Administrator
$upn       = "lab-admin01@<tenant>.onmicrosoft.com"   # thay bằng tài khoản admin của bạn
$tenPolicy = "Block upload to third-party cloud"

Connect-IPPSSession -UserPrincipalName $upn

# Lọc theo Name: với Get-DlpCompliancePolicy, -Identity sai tên sẽ trả về TẤT CẢ policy
$policy = @(Get-DlpCompliancePolicy | Where-Object { $_.Name -eq $tenPolicy })

if ($policy.Count -eq 0) {
    Write-Host "Không tìm thấy policy '$tenPolicy'."
} elseif ($policy.Count -gt 1) {
    Write-Host "Có $($policy.Count) policy trùng tên, kiểm tra lại trên portal."
} else {
    Get-DlpCompliancePolicy -Identity $policy[0].Name -DistributionDetail |
        Format-List Name, Mode, EndpointDlpLocation, DistributionStatus
    Get-DlpComplianceRule -Policy $policy[0].Name |
        Format-List Name, Disabled, ContentContainsSensitiveInformation, EndpointDlpRestrictions
}
Disconnect-ExchangeOnline -Confirm:$false
# Kết quả mong đợi: Mode = TestWithNotifications khi đang simulation có policy tip (Enable sau khi bật thật), rule Credit Card Number có Disabled = False
