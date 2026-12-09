# Bài: Purview Information Protection - Phần 1: Chuẩn bị thiết bị
# Nguồn: https://www.khongkho.com/trien-khai-microsoft-purview-information-protection-phan-1/
# Phần: Rollback: quay lại khi có sự cố
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Tạm dừng cập nhật thành viên của 2 nhóm động (thành viên hiện tại giữ nguyên)
# Role cần: Groups Administrator
Connect-MgGraph -Scopes "Group.ReadWrite.All"

foreach ($name in "POC-Devices-Windows", "POC-Devices-MacOS") {
    $g = @(Get-MgGroup -Filter "displayName eq '$name'" -All)
    if ($g.Count -eq 0) {
        Write-Warning ("Không tìm thấy nhóm {0}" -f $name)
        continue
    }
    if ($g.Count -gt 1) {
        Write-Warning ("Có {0} nhóm trùng tên {1}, xử lý tay" -f $g.Count, $name)
        continue
    }
    Update-MgGroup -GroupId $g[0].Id -MembershipRuleProcessingState "Paused"
    Write-Host ("Đã tạm dừng xử lý rule: {0}" -f $name)
}
# Kết quả mong đợi: 2 dòng "Đã tạm dừng xử lý rule: ..."; đổi lại "On" sau khi đã sửa rule
