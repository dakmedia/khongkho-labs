# Bài: Purview Information Protection - Phần 1: Chuẩn bị thiết bị
# Nguồn: https://www.khongkho.com/trien-khai-microsoft-purview-information-protection-phan-1/
# Phần: Bước 3: Cấu hình Apple MDM Push Certificate
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Kiểm tra hạn Apple MDM push certificate (chỉ đọc)
# Role cần: Intune Administrator
Connect-MgGraph -Scopes "DeviceManagementConfiguration.Read.All"

$cert = Get-MgDeviceManagementApplePushNotificationCertificate -ErrorAction SilentlyContinue
if (-not $cert -or -not $cert.ExpirationDateTime) {
    Write-Warning "Tenant chưa có Apple MDM push certificate."
} else {
    $nowUtc   = (Get-Date).ToUniversalTime()
    $expUtc   = $cert.ExpirationDateTime.ToUniversalTime()
    $daysLeft = [math]::Floor(($expUtc - $nowUtc).TotalDays)
    Write-Host ("Apple ID: {0} | Hết hạn (UTC): {1:yyyy-MM-dd HH:mm} | Còn {2} ngày" -f $cert.AppleIdentifier, $expUtc, $daysLeft)
    if ($daysLeft -le 30) {
        Write-Warning "Còn 30 ngày hoặc ít hơn: Renew bằng đúng Apple ID trên, không tạo certificate mới."
    }
}
# Kết quả mong đợi: một dòng Apple ID, ngày hết hạn (UTC) và số ngày còn lại (khoảng 365 ngay sau khi tạo)
