# Bài: Chống ransomware: ASR, Controlled folder access và OneDrive
# Nguồn: https://www.khongkho.com/chong-ransomware-asr-onedrive/
# Phần: Bước 4: Chuyển Controlled folder access sang block
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Kiểm tra chế độ Controlled folder access trên máy
# 0 = Disabled, 1 = Enabled (chặn), 2 = Audit Mode, 3 = Block disk modification only, 4 = Audit disk modification only
$mode = (Get-MpPreference).EnableControlledFolderAccess
switch ($mode) {
    0 { Write-Host "Đang tắt (Disabled)" }
    1 { Write-Host "Đang chặn (Enabled)" }
    2 { Write-Host "Đang audit (Audit Mode)" }
    default { Write-Host "Chế độ khác: $mode" }
}
# Kết quả mong đợi: "Đang chặn (Enabled)" sau khi máy nhận policy mới
