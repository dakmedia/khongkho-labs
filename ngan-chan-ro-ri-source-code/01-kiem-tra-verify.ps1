# Bài: Microsoft Purview DLP: Ngăn chặn rò rỉ source code
# Nguồn: https://www.khongkho.com/ngan-chan-ro-ri-source-code/
# Phần: Kiểm tra (Verify)
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Kiểm tra trạng thái 2 policy chặn source code và các rule bên trong
# Module: ExchangeOnlineManagement | Role: Compliance Administrator hoặc Compliance Data Administrator
# DLP chưa có cmdlet trong Microsoft Graph PowerShell SDK, nên dùng Security & Compliance PowerShell
Import-Module ExchangeOnlineManagement
$adminUpn = "lab-admin01@contoso.onmicrosoft.com"   # thay bằng UPN admin của bạn
Connect-IPPSSession -UserPrincipalName $adminUpn

$policies = @(Get-DlpCompliancePolicy | Where-Object { $_.Name -like "Block Source Code*" })

if ($policies.Count -eq 0) {
    Write-Host "Chưa có policy nào có tên bắt đầu bằng 'Block Source Code'."
} else {
    Write-Host "Tìm thấy $($policies.Count) policy."
    foreach ($p in $policies) {
        $detail = Get-DlpCompliancePolicy -Identity $p.Name -DistributionDetail
        Write-Host "Policy: $($p.Name) | Mode: $($p.Mode) | Phân phối: $($detail.DistributionStatus)"
        $rules = @(Get-DlpComplianceRule -Policy $p.Name)
        if ($rules.Count -eq 0) {
            Write-Host "  Policy này chưa có rule nào."
        } else {
            $rules | ForEach-Object { Write-Host "  Rule: $($_.Name) | Disabled: $($_.Disabled)" }
        }
    }
}

Disconnect-ExchangeOnline -Confirm:$false
# Kết quả mong đợi: 2 policy, Mode = TestWithNotifications khi đang simulation có policy tip (Enable sau khi bật),
# Phân phối = Success, mỗi policy có 1 rule với Disabled = False
