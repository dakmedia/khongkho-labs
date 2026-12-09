# Bài: Purview DLP: Chặn rò rỉ mã nguồn Java bằng OCR và SIT
# Nguồn: https://www.khongkho.com/purview-dlp-ocr-ma-nguon-java/
# Phần: Rollback: quay lại khi có sự cố
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Đưa policy về simulation (có policy tip); tùy chọn khôi phục rule package SIT từ file sao lưu
# Module: ExchangeOnlineManagement | Role: Compliance Administrator
$upn        = "lab-admin01@<tenant>.onmicrosoft.com"   # thay bằng tài khoản admin của bạn
$tenPolicy  = "Block Java Source Code"
$cheDo      = "TestWithNotifications"                   # Enable | TestWithNotifications | TestWithoutNotifications | Disable
$fileSaoLuu = ""                                        # để trống nếu không khôi phục SIT, ví dụ: "$HOME\purview-backup\CustomRulePack-20261210-0900.xml"

Connect-IPPSSession -UserPrincipalName $upn

$policy = @(Get-DlpCompliancePolicy | Where-Object { $_.Name -eq $tenPolicy })
if ($policy.Count -ne 1) {
    Write-Host "Tìm thấy $($policy.Count) policy tên '$tenPolicy', cần đúng 1. Bỏ qua bước đổi chế độ."
} else {
    Set-DlpCompliancePolicy -Identity $policy[0].Name -Mode $cheDo
    Get-DlpCompliancePolicy -Identity $policy[0].Name | Format-List Name, Mode
}

if ($fileSaoLuu -and (Test-Path $fileSaoLuu)) {
    # Ghi đè rule package Microsoft.SCCManaged.CustomRulePack bằng bản sao lưu (lệnh sẽ hỏi xác nhận)
    Set-DlpSensitiveInformationTypeRulePackage -FileData ([System.IO.File]::ReadAllBytes($fileSaoLuu))
}
Disconnect-ExchangeOnline -Confirm:$false
# Kết quả mong đợi: Mode = TestWithNotifications; sau khi đồng bộ (khoảng 1 giờ), email và upload không còn bị chặn nhưng vẫn được ghi nhận
