# Bài: Purview Information Protection - Phần 2: Label và DLP
# Nguồn: https://www.khongkho.com/trien-khai-microsoft-purview-information-protection-phan-2/
# Phần: Bước 9: Tạo DLP policy ở chế độ simulation
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Tạo DLP policy Test Employee IDs ở chế độ simulation (bỏ qua nếu đã có)
# Role cần: Compliance Administrator hoặc Compliance Data Administrator
Import-Module ExchangeOnlineManagement
Connect-IPPSSession -UserPrincipalName admin@contoso.onmicrosoft.com   # thay bằng tài khoản admin của bạn

$policyName = "Test Employee IDs"
$existing = @(Get-DlpCompliancePolicy | Where-Object { $_.Name -eq $policyName })
if ($existing.Count -gt 1) {
    Write-Warning ("Có {0} policy trùng tên {1}, kiểm tra tay" -f $existing.Count, $policyName)
} elseif ($existing.Count -eq 1) {
    Write-Host ("Đã có policy {0}, bỏ qua bước tạo" -f $policyName)
} else {
    New-DlpCompliancePolicy -Name $policyName -SharePointLocation All -OneDriveLocation All -Mode TestWithNotifications -Comment "POC Purview Phần 2"
    New-DlpComplianceRule -Name "Test Employee IDs - chia se ra ngoai" -Policy $policyName `
        -ContentContainsSensitiveInformation @(@{Name = "Employee IDs"; minCount = "1"}, @{Name = "Credit Card Number"; minCount = "1"}) `
        -AccessScope NotInOrganization -BlockAccess $true -BlockAccessScope PerUser `
        -NotifyUser Owner -NotifyAllowOverride WithJustification `
        -GenerateAlert SiteAdmin -ReportSeverityLevel Medium
    Write-Host ("Đã tạo policy {0} ở chế độ simulation" -f $policyName)
}
Get-DlpCompliancePolicy -Identity $policyName | Format-List Name, Mode
Disconnect-ExchangeOnline -Confirm:$false
# Kết quả mong đợi: Name : Test Employee IDs và Mode : TestWithNotifications
