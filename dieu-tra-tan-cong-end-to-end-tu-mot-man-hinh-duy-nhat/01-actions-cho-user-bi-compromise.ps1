# Bài: Defender XDR: Điều tra tấn công end-to-end trên một màn hình
# Nguồn: https://www.khongkho.com/dieu-tra-tan-cong-end-to-end-tu-mot-man-hinh-duy-nhat/
# Phần: Actions cho user bị compromise
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Module: Microsoft.Graph.Users, Microsoft.Graph.Users.Actions | Role: User Administrator (hoặc Helpdesk Administrator với user không phải admin)
Connect-MgGraph -Scopes "User.Read.All","User.RevokeSessions.All"

# Đổi domain cho đúng tenant của bạn
$upn = "lab-user01@contoso.onmicrosoft.com"
$users = @(Get-MgUser -Filter "userPrincipalName eq '$upn'" -Property Id,UserPrincipalName,SignInSessionsValidFromDateTime)

if ($users.Count -eq 0) {
    Write-Warning "Không tìm thấy $upn, kiểm tra lại UPN."
} elseif ($users.Count -gt 1) {
    Write-Warning "Có $($users.Count) kết quả cho $upn, dừng lại để kiểm tra thủ công."
} else {
    $u = $users[0]
    $startUtc = (Get-Date).ToUniversalTime()
    Revoke-MgUserSignInSession -UserId $u.Id | Out-Null
    $after = Get-MgUser -UserId $u.Id -Property SignInSessionsValidFromDateTime
    [pscustomobject]@{
        User                   = $u.UserPrincipalName
        RevokedAtUtc           = $startUtc
        SessionsValidFromUtc   = $after.SignInSessionsValidFromDateTime
    }
}
# Kết quả mong đợi: SessionsValidFromUtc xấp xỉ RevokedAtUtc, mọi refresh token cũ của user hết hiệu lực
