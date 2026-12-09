# Conditional Access cho SMB: 7 policy thay Security defaults

Script đi kèm bài viết: [Conditional Access cho SMB: 7 policy thay Security defaults](https://www.khongkho.com/conditional-access-cho-smb-7-policy/)

| File | Phần trong bài | Loại |
|---|---|---|
| [`01-buoc-1-tao-named-location-viet-nam-va-van-phong.ps1`](01-buoc-1-tao-named-location-viet-nam-va-van-phong.ps1) | Bước 1: Tạo named location Việt Nam và văn phòng | PowerShell (Microsoft Graph SDK) |
| [`02-buoc-5-doc-ket-qua-report-only-trong-7-ngay.ps1`](02-buoc-5-doc-ket-qua-report-only-trong-7-ngay.ps1) | Bước 5: Đọc kết quả report-only trong 7 ngày | PowerShell (Microsoft Graph SDK) |
| [`03-buoc-6-chuyen-tu-security-defaults-sang.ps1`](03-buoc-6-chuyen-tu-security-defaults-sang.ps1) | Bước 6: Chuyển từ Security defaults sang Conditional Access | PowerShell (Microsoft Graph SDK) |
| [`04-rollback-quay-lai-khi-co-su-co.ps1`](04-rollback-quay-lai-khi-co-su-co.ps1) | Rollback: quay lại khi có sự cố | PowerShell (Microsoft Graph SDK) |

Đọc phần **Điều kiện cần** trong bài để biết license, role và scope Microsoft Graph cần có, và phần **Rollback** trước khi chạy trên tenant production.
