# Bài: Passwordless: Triển khai passkey và MFA chống phishing
# Nguồn: https://www.khongkho.com/passwordless-va-phishing-resistant-mfa/
# Phần: Bước 5: Tạo CA đòi phishing-resistant MFA cho nhóm rủi ro cao
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Module: Microsoft.Graph.Groups, Microsoft.Graph.Reports | Role: Reports Reader
# Báo cáo phương thức đã đăng ký cần Entra ID P1
Connect-MgGraph -Scopes "AuditLog.Read.All","GroupMember.Read.All"

$groupName = "CA010-Nhom-rui-ro-cao"
$groups = @(Get-MgGroup -Filter "displayName eq '$groupName'")
if ($groups.Count -ne 1) {
    throw "Tìm thấy $($groups.Count) nhóm tên $groupName, cần đúng 1."
}

$members = @(Get-MgGroupMember -GroupId $groups[0].Id -All |
    ForEach-Object { $_.AdditionalProperties.userPrincipalName } |
    Where-Object { $_ })
if ($members.Count -eq 0) {
    Write-Host "Nhóm $groupName chưa có thành viên."
} else {
    Get-MgReportAuthenticationMethodUserRegistrationDetail -All |
        Where-Object { $_.UserPrincipalName -in $members } |
        Select-Object UserPrincipalName, IsPasswordlessCapable, @{n='Methods';e={$_.MethodsRegistered -join ', '}} |
        Sort-Object IsPasswordlessCapable |
        Format-Table -AutoSize
}
# Kết quả mong đợi: mọi thành viên có IsPasswordlessCapable = True trước khi bật CA010
