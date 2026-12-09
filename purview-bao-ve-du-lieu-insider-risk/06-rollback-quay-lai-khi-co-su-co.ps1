# Bài: Microsoft Purview: Bảo vệ dữ liệu từ phân loại đến Insider Risk
# Nguồn: https://www.khongkho.com/purview-bao-ve-du-lieu-insider-risk/
# Phần: Rollback: quay lại khi có sự cố
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Đưa auto-labeling policy và các DLP policy của bài về simulation (dùng khi gán nhãn hoặc chặn nhầm hàng loạt)
# Module: ExchangeOnlineManagement | Role: Compliance Administrator
Import-Module ExchangeOnlineManagement
$adminUpn = "lab-admin01@contoso.onmicrosoft.com"   # thay bằng UPN admin của bạn
Connect-IPPSSession -UserPrincipalName $adminUpn

$autoPolicies = @(Get-AutoSensitivityLabelPolicy | Where-Object { $_.Name -eq "Auto-label Confidential Finance documents" })
$dlpPolicies  = @(Get-DlpCompliancePolicy | Where-Object { $_.Name -like "DLP - Block*" })

if ($autoPolicies.Count -eq 0 -and $dlpPolicies.Count -eq 0) {
    Write-Host "Không tìm thấy policy nào theo tên trong bài. Kiểm tra lại tên."
} else {
    Write-Host "Tìm thấy $($autoPolicies.Count) auto-labeling policy và $($dlpPolicies.Count) DLP policy."
    foreach ($p in $autoPolicies) {
        Set-AutoSensitivityLabelPolicy -Identity $p.Name -Mode TestWithoutNotifications
        Write-Host "Auto-labeling về simulation: $($p.Name)"
    }
    foreach ($p in $dlpPolicies) {
        Set-DlpCompliancePolicy -Identity $p.Name -Mode TestWithoutNotifications
        Write-Host "DLP về simulation: $($p.Name)"
    }
}

Disconnect-ExchangeOnline -Confirm:$false
# Kết quả mong đợi: mỗi policy được in ra một dòng "... về simulation: ..."
