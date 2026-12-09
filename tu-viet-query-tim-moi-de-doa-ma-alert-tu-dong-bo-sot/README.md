# Advanced Hunting với KQL: Tìm mối đe dọa mà alert bỏ sót

Script đi kèm bài viết: [Advanced Hunting với KQL: Tìm mối đe dọa mà alert bỏ sót](https://www.khongkho.com/tu-viet-query-tim-moi-de-doa-ma-alert-tu-dong-bo-sot/)

| File | Phần trong bài | Loại |
|---|---|---|
| [`01-chay-query-dau-tien-kiem-tra-co-du-lieu-khong.kql`](01-chay-query-dau-tien-kiem-tra-co-du-lieu-khong.kql) | Chạy query đầu tiên kiểm tra có dữ liệu không | KQL |
| [`02-where-loc-du-lieu.kql`](02-where-loc-du-lieu.kql) | where (lọc dữ liệu) | KQL |
| [`03-project-chon-cot-can-hien-thi.kql`](03-project-chon-cot-can-hien-thi.kql) | project (chọn cột cần hiển thị) | KQL |
| [`04-summarize-tong-hop-dem-thong-ke.kql`](04-summarize-tong-hop-dem-thong-ke.kql) | summarize (tổng hợp, đếm, thống kê) | KQL |
| [`05-extend-tao-cot-tinh-toan.kql`](05-extend-tao-cot-tinh-toan.kql) | extend (tạo cột tính toán) | KQL |
| [`06-join-ket-hop-2-bang.kql`](06-join-ket-hop-2-bang.kql) | join (kết hợp 2 bảng) | KQL |
| [`07-let-khai-bao-bien-hoac-sub-query.kql`](07-let-khai-bao-bien-hoac-sub-query.kql) | let (khai báo biến hoặc sub-query) | KQL |
| [`08-query-4a-tim-powershell-voi-encoded-command.kql`](08-query-4a-tim-powershell-voi-encoded-command.kql) | Query 4a: Tìm PowerShell với encoded command | KQL |
| [`09-query-4b-tim-powershell-download-tu-internet.kql`](09-query-4b-tim-powershell-download-tu-internet.kql) | Query 4b: Tìm PowerShell download từ internet | KQL |
| [`10-query-4c-tim-powershell-bypass-execution-policy.kql`](10-query-4c-tim-powershell-bypass-execution-policy.kql) | Query 4c: Tìm PowerShell bypass execution policy | KQL |
| [`11-buoc-5-hunting-scenario-2-tim-impossible-travel.kql`](11-buoc-5-hunting-scenario-2-tim-impossible-travel.kql) | Bước 5: Hunting scenario 2, tìm impossible travel | KQL |
| [`12-buoc-6-hunting-scenario-3-user-click-link.kql`](12-buoc-6-hunting-scenario-3-user-click-link.kql) | Bước 6: Hunting scenario 3, user click link phishing | KQL |
| [`13-query-7a-tim-psexec-activity.kql`](13-query-7a-tim-psexec-activity.kql) | Query 7a: Tìm PsExec activity | KQL |
| [`14-query-7b-tim-wmi-remote-execution.kql`](14-query-7b-tim-wmi-remote-execution.kql) | Query 7b: Tìm WMI remote execution | KQL |
| [`15-query-7c-tim-tao-scheduled-task-tren-may-khac.kql`](15-query-7c-tim-tao-scheduled-task-tren-may-khac.kql) | Query 7c: Tìm tạo scheduled task trên máy khác | KQL |
| [`16-buoc-8-hunting-scenario-5-mass-download-va-role.kql`](16-buoc-8-hunting-scenario-5-mass-download-va-role.kql) | Bước 8: Hunting scenario 5, mass download và role admin mới | KQL |
| [`17-buoc-8-hunting-scenario-5-mass-download-va-role.kql`](17-buoc-8-hunting-scenario-5-mass-download-va-role.kql) | Bước 8: Hunting scenario 5, mass download và role admin mới | KQL |
| [`18-buoc-9-ket-hop-nhieu-bang-tim-compromise-chain.kql`](18-buoc-9-ket-hop-nhieu-bang-tim-compromise-chain.kql) | Bước 9: Kết hợp nhiều bảng, tìm compromise chain hoàn chỉnh | KQL |
| [`19-chuyen-query-thanh-custom-detection-rule.kql`](19-chuyen-query-thanh-custom-detection-rule.kql) | Chuyển query thành custom detection rule | KQL |

Đọc phần **Điều kiện cần** trong bài để biết license, role và scope Microsoft Graph cần có, và phần **Rollback** trước khi chạy trên tenant production.
