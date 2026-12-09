# Bài: Microsoft 365 Business Premium: 6 bước bảo mật nền tảng
# Nguồn: https://www.khongkho.com/microsoft-365-business-premium-tinh-nang-bao-mat/
# Phần: Bước 2: Dọn quyền admin và tạo tài khoản break-glass
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Liệt kê thành viên của các role quản trị đang được kích hoạt
# Role cần: Global Reader (chỉ đọc)
Connect-MgGraph -Scopes "RoleManagement.Read.Directory","User.Read.All"

$roles = Get-MgDirectoryRole -All
if (-not $roles) {
    Write-Host "Không đọc được role nào. Kiểm tra quyền của tài khoản đang đăng nhập."
    return
}

$result = foreach ($role in $roles) {
    Get-MgDirectoryRoleMember -DirectoryRoleId $role.Id -All | ForEach-Object {
        [PSCustomObject]@{
            Role = $role.DisplayName
            Loai = ($_.AdditionalProperties.'@odata.type' -replace '#microsoft.graph.', '')
            Ten  = $_.AdditionalProperties.displayName
            UPN  = $_.AdditionalProperties.userPrincipalName
        }
    }
}

$result | Sort-Object Role, Ten | Format-Table -AutoSize
$ga = @($result | Where-Object { $_.Role -eq "Global Administrator" })
Write-Host "Số thành viên Global Administrator: $($ga.Count)"
# Kết quả mong đợi: bảng Role / Loai / Ten / UPN và số Global Administrator (mục tiêu 2-4 tài khoản adm.* cộng 2 break-glass)
