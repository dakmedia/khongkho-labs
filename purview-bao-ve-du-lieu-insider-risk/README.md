# Microsoft Purview: Bảo vệ dữ liệu từ phân loại đến Insider Risk

Script đi kèm bài viết: [Microsoft Purview: Bảo vệ dữ liệu từ phân loại đến Insider Risk](https://www.khongkho.com/purview-bao-ve-du-lieu-insider-risk/)

| File | Phần trong bài | Loại |
|---|---|---|
| [`01-bat-audit-va-tim-kiem.ps1`](01-bat-audit-va-tim-kiem.ps1) | Bật Audit và tìm kiếm | PowerShell (Microsoft Graph SDK) |
| [`02-audit-log-cho-dieu-tra-forensics.kql`](02-audit-log-cho-dieu-tra-forensics.kql) | Audit log cho điều tra forensics | KQL |
| [`03-buoc-10-dua-tin-hieu-purview-vao-sentinel-va.kql`](03-buoc-10-dua-tin-hieu-purview-vao-sentinel-va.kql) | Bước 10: Đưa tín hiệu Purview vào Sentinel và Defender XDR | KQL |
| [`04-buoc-10-dua-tin-hieu-purview-vao-sentinel-va.kql`](04-buoc-10-dua-tin-hieu-purview-vao-sentinel-va.kql) | Bước 10: Đưa tín hiệu Purview vào Sentinel và Defender XDR | KQL |
| [`05-kiem-tra-verify.ps1`](05-kiem-tra-verify.ps1) | Kiểm tra (Verify) | PowerShell (Microsoft Graph SDK) |
| [`06-rollback-quay-lai-khi-co-su-co.ps1`](06-rollback-quay-lai-khi-co-su-co.ps1) | Rollback: quay lại khi có sự cố | PowerShell (Microsoft Graph SDK) |

Đọc phần **Điều kiện cần** trong bài để biết license, role và scope Microsoft Graph cần có, và phần **Rollback** trước khi chạy trên tenant production.
