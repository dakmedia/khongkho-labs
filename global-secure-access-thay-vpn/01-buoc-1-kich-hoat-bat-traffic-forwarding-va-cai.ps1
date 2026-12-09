# Bài: Global Secure Access: Thay VPN, lọc web và bảo vệ truy cập AI
# Nguồn: https://www.khongkho.com/global-secure-access-thay-vpn/
# Phần: Bước 1: Kích hoạt, bật traffic forwarding và cài client
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Module: Microsoft.Graph.Beta.NetworkAccess (cmdlet Beta)
# Role: Global Secure Access Log Reader, Global Reader hoặc Global Secure Access Administrator
Connect-MgGraph -Scopes "NetworkAccess.Read.All"

$profiles = Get-MgBetaNetworkAccessForwardingProfile

if (-not $profiles) {
    Write-Host "Không đọc được traffic forwarding profile nào. Kiểm tra quyền và việc đã kích hoạt Global Secure Access chưa."
} else {
    $profiles | Sort-Object Priority |
        Format-Table Name, TrafficForwardingType, State, Priority -AutoSize
}
# Kết quả mong đợi: profile m365 và internet có State = enabled, profile private = disabled cho tới Bước 5
