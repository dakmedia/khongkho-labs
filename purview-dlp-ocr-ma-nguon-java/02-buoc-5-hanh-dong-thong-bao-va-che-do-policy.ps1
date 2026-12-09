# Bài: Purview DLP: Chặn rò rỉ mã nguồn Java bằng OCR và SIT
# Nguồn: https://www.khongkho.com/purview-dlp-ocr-ma-nguon-java/
# Phần: Bước 5: Hành động, thông báo và chế độ policy
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Kiểm tra SIT và sao lưu rule package chứa SIT tạo trên portal (chỉ đọc trên tenant, ghi file XML ra máy)
# Module: ExchangeOnlineManagement | Role: Compliance Administrator
$upn    = "lab-admin01@<tenant>.onmicrosoft.com"   # thay bằng tài khoản admin của bạn
$tenSit = "Java Source Code Detection"
$thuMuc = Join-Path $HOME "purview-backup"

Connect-IPPSSession -UserPrincipalName $upn

# Lọc theo Name: -Identity sai tên sẽ trả về TẤT CẢ SIT
$sit = @(Get-DlpSensitiveInformationType | Where-Object { $_.Name -eq $tenSit })
Write-Host "Số SIT tên '$tenSit': $($sit.Count)"
$sit | Format-List Name, Publisher

# SIT tạo trên portal nằm trong rule package Microsoft.SCCManaged.CustomRulePack
$rulePack = @(Get-DlpSensitiveInformationTypeRulePackage -Identity "Microsoft.SCCManaged.CustomRulePack")
if ($rulePack.Count -ne 1) {
    Write-Host "Tìm thấy $($rulePack.Count) rule package, cần đúng 1. Dừng lại."
} else {
    New-Item -ItemType Directory -Path $thuMuc -Force | Out-Null
    $file = Join-Path $thuMuc ("CustomRulePack-" + (Get-Date -Format "yyyyMMdd-HHmm") + ".xml")
    [System.IO.File]::WriteAllBytes($file, $rulePack[0].SerializedClassificationRuleCollection)
    Write-Host "Đã sao lưu: $file"
}
Disconnect-ExchangeOnline -Confirm:$false
# Kết quả mong đợi: 1 SIT tên Java Source Code Detection và 1 file CustomRulePack-*.xml trong thư mục purview-backup
