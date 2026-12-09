# Shadow IT: Phát hiện ứng dụng OAuth và SaaS chưa được duyệt

Script đi kèm bài viết: [Shadow IT: Phát hiện ứng dụng OAuth và SaaS chưa được duyệt](https://www.khongkho.com/shadow-it-phat-hien-ung-dung-saas/)

| File | Phần trong bài | Loại |
|---|---|---|
| [`01-buoc-1-xuat-danh-sach-ung-dung-oauth-va-quyen.ps1`](01-buoc-1-xuat-danh-sach-ung-dung-oauth-va-quyen.ps1) | Bước 1: Xuất danh sách ứng dụng OAuth và quyền | PowerShell (Microsoft Graph SDK) |
| [`02-buoc-2-xep-hang-rui-ro.ps1`](02-buoc-2-xep-hang-rui-ro.ps1) | Bước 2: Xếp hạng rủi ro | PowerShell (Microsoft Graph SDK) |
| [`03-buoc-3-thu-hoi-ung-dung-nguy-hiem.ps1`](03-buoc-3-thu-hoi-ung-dung-nguy-hiem.ps1) | Bước 3: Thu hồi ứng dụng nguy hiểm | PowerShell (Microsoft Graph SDK) |
| [`04-buoc-4-tim-saas-khong-dang-nhap-bang-microsoft.kql`](04-buoc-4-tim-saas-khong-dang-nhap-bang-microsoft.kql) | Bước 4: Tìm SaaS không đăng nhập bằng Microsoft | KQL |
| [`05-rollback-quay-lai-khi-co-su-co.ps1`](05-rollback-quay-lai-khi-co-su-co.ps1) | Rollback: quay lại khi có sự cố | PowerShell (Microsoft Graph SDK) |

Đọc phần **Điều kiện cần** trong bài để biết license, role và scope Microsoft Graph cần có, và phần **Rollback** trước khi chạy trên tenant production.
