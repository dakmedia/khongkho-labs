# Bài: Chống ransomware: ASR, Controlled folder access và OneDrive
# Nguồn: https://www.khongkho.com/chong-ransomware-asr-onedrive/
# Phần: Bước 3: Đọc audit và thêm ứng dụng được phép
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Đọc sự kiện Controlled folder access trên máy: 1124 = audit, 1123 = đã chặn
# Chạy Windows PowerShell với quyền admin cục bộ trên máy cần kiểm tra
$events = Get-WinEvent -FilterHashtable @{
    LogName = "Microsoft-Windows-Windows Defender/Operational"
    Id      = 1123, 1124
} -MaxEvents 200 -ErrorAction SilentlyContinue

if (-not $events) {
    Write-Host "Chưa có sự kiện Controlled folder access nào trên máy này."
} else {
    Write-Host "Có $(@($events).Count) sự kiện:"
    $events | Select-Object TimeCreated, Id, Message | Format-List
}
# Kết quả mong đợi: danh sách sự kiện 1124, phần Message ghi tên tiến trình và đường dẫn file bị ghi
