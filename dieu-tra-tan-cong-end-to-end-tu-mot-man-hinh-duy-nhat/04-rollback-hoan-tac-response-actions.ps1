# Bài: Defender XDR: Điều tra tấn công end-to-end trên một màn hình
# Nguồn: https://www.khongkho.com/dieu-tra-tan-cong-end-to-end-tu-mot-man-hinh-duy-nhat/
# Phần: Rollback: hoàn tác response actions
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Bật lại tài khoản đã disable khi xử lý incident
# Module: Microsoft.Graph.Users | Role: User Administrator
Connect-MgGraph -Scopes "User.Read.All","User.EnableDisableAccount.All"

# Đổi domain cho đúng tenant của bạn
$upn = "lab-user01@contoso.onmicrosoft.com"
$users = @(Get-MgUser -Filter "userPrincipalName eq '$upn'" -Property Id,UserPrincipalName,AccountEnabled)

if ($users.Count -eq 0) {
    Write-Warning "Không tìm thấy $upn, kiểm tra lại UPN."
} elseif ($users.Count -gt 1) {
    Write-Warning "Có $($users.Count) kết quả cho $upn, dừng lại để kiểm tra thủ công."
} elseif ($users[0].AccountEnabled) {
    Write-Output "$upn đang ở trạng thái enabled, không cần làm gì."
} else {
    Update-MgUser -UserId $users[0].Id -AccountEnabled:$true
    $check = Get-MgUser -UserId $users[0].Id -Property AccountEnabled
    Write-Output "AccountEnabled hiện tại: $($check.AccountEnabled) (kiểm tra lúc $((Get-Date).ToUniversalTime().ToString('u')))"
}
# Kết quả mong đợi: AccountEnabled hiện tại là True, user đăng nhập lại được bằng mật khẩu mới
