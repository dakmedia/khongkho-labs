# Bài: Passwordless: Triển khai passkey và MFA chống phishing
# Nguồn: https://www.khongkho.com/passwordless-va-phishing-resistant-mfa/
# Phần: Bước 3: Bật và cấp Temporary Access Pass
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Module: Microsoft.Graph.Identity.SignIns
# Role: Authentication Administrator (user thường) hoặc Privileged Authentication Administrator (user là admin)
Connect-MgGraph -Scopes "UserAuthenticationMethod.ReadWrite.All"

$upn = "lab-user01@<tenant>.onmicrosoft.com"   # thay bằng UPN của người cần cấp

# Mỗi user chỉ có 1 TAP tại một thời điểm
$existing = @(Get-MgUserAuthenticationTemporaryAccessPassMethod -UserId $upn)
if ($existing.Count -gt 0) {
    throw "$upn đã có TAP. Xóa TAP cũ trên portal hoặc bằng Remove-MgUserAuthenticationTemporaryAccessPassMethod trước khi cấp mới."
}

# TAP dùng 1 lần, hiệu lực 60 phút
$tap = New-MgUserAuthenticationTemporaryAccessPassMethod -UserId $upn `
    -BodyParameter @{ lifetimeInMinutes = 60; isUsableOnce = $true }

Write-Host "TAP cho $upn : $($tap.TemporaryAccessPass)"
Write-Host "Hết hạn khoảng (UTC): $((Get-Date).ToUniversalTime().AddMinutes(60))"
# Kết quả mong đợi: in ra mã TAP và giờ hết hạn; đọc mã cho user trực tiếp, không gửi qua email
