# Bài: Chống ransomware: ASR, Controlled folder access và OneDrive
# Nguồn: https://www.khongkho.com/chong-ransomware-asr-onedrive/
# Phần: Bước 6: Diễn tập khôi phục OneDrive trong 60 phút
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# CHỈ chạy dưới tài khoản lab-user01, trên thư mục thử nghiệm. Mô phỏng ransomware bằng cách đổi tên file.
$root = $env:OneDriveCommercial
if (-not $root) {
    Write-Host "Không tìm thấy OneDrive công ty trên máy này."
    return
}
$target = Join-Path $root "DienTap"
if (-not (Test-Path $target)) {
    Write-Host "Chưa có thư mục $target. Tạo thư mục và chép 200-500 file thử vào trước."
    return
}

$files = @(Get-ChildItem $target -File -Recurse | Where-Object { $_.Extension -ne ".locked" })
if ($files.Count -eq 0) {
    Write-Host "Thư mục thử nghiệm không có file nào để đổi tên."
    return
}

$startUtc = (Get-Date).ToUniversalTime()
foreach ($f in $files) {
    Rename-Item -LiteralPath $f.FullName -NewName ($f.Name + ".locked")
}
Set-Content -Path (Join-Path $target "DOC_TOI_DE_KHOI_PHUC.txt") -Value "Đây là bài diễn tập khôi phục." -Encoding UTF8
Write-Host "Đã đổi tên $($files.Count) file. Giờ bắt đầu (UTC): $($startUtc.ToString('yyyy-MM-dd HH:mm'))"
# Kết quả mong đợi: mọi file trong DienTap có đuôi .locked, kèm file DOC_TOI_DE_KHOI_PHUC.txt; ghi lại giờ UTC (cộng 7 giờ ra giờ Việt Nam) để chọn mốc khôi phục
