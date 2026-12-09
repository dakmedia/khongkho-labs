# Bài: Chống ransomware: ASR, Controlled folder access và OneDrive
# Nguồn: https://www.khongkho.com/chong-ransomware-asr-onedrive/
# Phần: Bước 5: Xác nhận OneDrive phủ hết dữ liệu quan trọng
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Desktop, Documents, Pictures có đang trỏ vào OneDrive công ty không (chạy dưới quyền user, chỉ đọc)
$oneDrive = $env:OneDriveCommercial
if (-not $oneDrive) {
    Write-Host "Máy chưa đăng nhập OneDrive công ty (không có biến OneDriveCommercial)."
    return
}

$shell   = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\User Shell Folders"
$folders = Get-ItemProperty $shell
foreach ($name in @("Desktop", "Personal", "My Pictures")) {
    $path = [Environment]::ExpandEnvironmentVariables($folders.$name)
    if ($path -like "$oneDrive*") {
        Write-Host "OK    $name -> $path"
    } else {
        Write-Host "CHUA  $name -> $path"
    }
}
# Kết quả mong đợi: 3 dòng OK, đường dẫn nằm trong thư mục OneDrive - <tên công ty>
