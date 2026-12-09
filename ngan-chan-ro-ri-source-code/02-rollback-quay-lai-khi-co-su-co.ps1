# Bài: Microsoft Purview DLP: Ngăn chặn rò rỉ source code
# Nguồn: https://www.khongkho.com/ngan-chan-ro-ri-source-code/
# Phần: Rollback: quay lại khi có sự cố
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Đưa các policy "Block Source Code..." về simulation không hiện policy tip (dùng khi chặn nhầm hàng loạt)
# Module: ExchangeOnlineManagement | Role: Compliance Administrator hoặc Compliance Data Administrator
Import-Module ExchangeOnlineManagement
$adminUpn = "lab-admin01@contoso.onmicrosoft.com"   # thay bằng UPN admin của bạn
Connect-IPPSSession -UserPrincipalName $adminUpn

$policies = @(Get-DlpCompliancePolicy | Where-Object { $_.Name -like "Block Source Code*" })

if ($policies.Count -eq 0) {
    Write-Host "Không tìm thấy policy nào có tên bắt đầu bằng 'Block Source Code'. Kiểm tra lại tên."
} else {
    if ($policies.Count -gt 1) {
        Write-Host "Tìm thấy $($policies.Count) policy, sẽ chuyển tất cả về simulation."
    }
    foreach ($p in $policies) {
        $oldMode = $p.Mode
        Set-DlpCompliancePolicy -Identity $p.Name -Mode TestWithoutNotifications
        Write-Host "Đã chuyển về simulation: $($p.Name) (mode cũ: $oldMode)"
    }
}

Disconnect-ExchangeOnline -Confirm:$false
# Kết quả mong đợi: mỗi policy "Block Source Code..." in ra một dòng "Đã chuyển về simulation: ..."
