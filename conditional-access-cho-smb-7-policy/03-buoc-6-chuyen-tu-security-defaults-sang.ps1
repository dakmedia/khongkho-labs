# Bài: Conditional Access cho SMB: 7 policy thay Security defaults
# Nguồn: https://www.khongkho.com/conditional-access-cho-smb-7-policy/
# Phần: Bước 6: Chuyển từ Security defaults sang Conditional Access
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Module: Microsoft.Graph.Identity.SignIns | Role: Security Reader hoặc Global Reader trở lên
Connect-MgGraph -Scopes "Policy.Read.All"

Get-MgIdentityConditionalAccessPolicy -All | Sort-Object DisplayName |
    Format-Table DisplayName, State -AutoSize
# Kết quả mong đợi: CA001, CA002, CA004, CA007 = enabled
#                   CA003 = enabled (khi admin đã có passkey) hoặc enabledForReportingButNotEnforced
#                   CA005, CA006 = enabledForReportingButNotEnforced
