# Bài: Purview Information Protection - Phần 1: Chuẩn bị thiết bị
# Nguồn: https://www.khongkho.com/trien-khai-microsoft-purview-information-protection-phan-1/
# Phần: Kiểm tra (Verify)
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Đếm thành viên 3 nhóm POC để phát hiện rule quá rộng (chỉ đọc)
# Role cần: Groups Administrator hoặc Directory Readers
Connect-MgGraph -Scopes "Group.Read.All","GroupMember.Read.All"

foreach ($name in "POC-Users-Scope", "POC-Devices-Windows", "POC-Devices-MacOS") {
    $g = @(Get-MgGroup -Filter "displayName eq '$name'" -All -Property "id,displayName,membershipRule,membershipRuleProcessingState")
    if ($g.Count -ne 1) {
        Write-Warning ("{0}: tìm thấy {1} nhóm, cần đúng 1" -f $name, $g.Count)
        continue
    }
    $count = @(Get-MgGroupMember -GroupId $g[0].Id -All).Count
    Write-Host ("{0}: {1} thành viên | Rule: {2} | Xử lý rule: {3}" -f $name, $count, $g[0].MembershipRule, $g[0].MembershipRuleProcessingState)
}
# Kết quả mong đợi: POC-Users-Scope có 25 thành viên; hai nhóm thiết bị xấp xỉ số máy POC, nếu lên hàng trăm là rule đang bắt cả tenant
