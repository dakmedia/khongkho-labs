# Bài: Purview Information Protection - Phần 2: Label và DLP
# Nguồn: https://www.khongkho.com/trien-khai-microsoft-purview-information-protection-phan-2/
# Phần: Kiểm tra (Verify)
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Đọc lại cấu hình Purview của Phần 2 (chỉ đọc)
# Role cần: Compliance Administrator
Import-Module ExchangeOnlineManagement
Connect-IPPSSession -UserPrincipalName admin@contoso.onmicrosoft.com   # thay bằng tài khoản admin của bạn

$sit = @(Get-DlpSensitiveInformationType | Where-Object { $_.Name -eq "Employee IDs" })
if ($sit.Count -eq 1) { Write-Host "SIT Employee IDs: có" }
elseif ($sit.Count -eq 0) { Write-Warning "Chưa có SIT Employee IDs" }
else { Write-Warning ("Có {0} SIT trùng tên Employee IDs" -f $sit.Count) }

Get-Label | Format-Table Priority, DisplayName, Name, Guid, ContentType -AutoSize
Get-LabelPolicy | Format-List Name, Labels

$checks = @(
    @{ Kind = "Auto-labeling"; Items = @(Get-AutoSensitivityLabelPolicy | Where-Object { $_.Name -eq "Employee data (HR) auto-labeling policy" }) },
    @{ Kind = "DLP";           Items = @(Get-DlpCompliancePolicy | Where-Object { $_.Name -eq "Test Employee IDs" }) }
)
foreach ($c in $checks) {
    if ($c.Items.Count -eq 1) {
        Write-Host ("{0}: {1} | Mode: {2}" -f $c.Kind, $c.Items[0].Name, $c.Items[0].Mode)
    } else {
        Write-Warning ("{0}: tìm thấy {1} policy, cần đúng 1" -f $c.Kind, $c.Items.Count)
    }
}
Disconnect-ExchangeOnline -Confirm:$false
# Kết quả mong đợi: SIT có; Employee data (HR) nằm trong Labels của POC-Label-Policy; auto-labeling Mode TestWithoutNotifications (simulation) hoặc Enable; DLP Mode Enable sau Bước 10
