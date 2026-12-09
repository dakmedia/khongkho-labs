# Chống ransomware: ASR, Controlled folder access và OneDrive

Script đi kèm bài viết: [Chống ransomware: ASR, Controlled folder access và OneDrive](https://www.khongkho.com/chong-ransomware-asr-onedrive/)

| File | Phần trong bài | Loại |
|---|---|---|
| [`01-buoc-1-ra-lai-thiet-lap-chong-ransomware.kql`](01-buoc-1-ra-lai-thiet-lap-chong-ransomware.kql) | Bước 1: Rà lại thiết lập chống ransomware | KQL |
| [`02-buoc-3-doc-audit-va-them-ung-dung-duoc-phep.ps1`](02-buoc-3-doc-audit-va-them-ung-dung-duoc-phep.ps1) | Bước 3: Đọc audit và thêm ứng dụng được phép | PowerShell (Microsoft Graph SDK) |
| [`03-buoc-3-doc-audit-va-them-ung-dung-duoc-phep.kql`](03-buoc-3-doc-audit-va-them-ung-dung-duoc-phep.kql) | Bước 3: Đọc audit và thêm ứng dụng được phép | KQL |
| [`04-buoc-4-chuyen-controlled-folder-access-sang.ps1`](04-buoc-4-chuyen-controlled-folder-access-sang.ps1) | Bước 4: Chuyển Controlled folder access sang block | PowerShell (Microsoft Graph SDK) |
| [`05-buoc-5-xac-nhan-onedrive-phu-het-du-lieu-quan.ps1`](05-buoc-5-xac-nhan-onedrive-phu-het-du-lieu-quan.ps1) | Bước 5: Xác nhận OneDrive phủ hết dữ liệu quan trọng | PowerShell (Microsoft Graph SDK) |
| [`06-buoc-6-dien-tap-khoi-phuc-onedrive-trong-60-phut.ps1`](06-buoc-6-dien-tap-khoi-phuc-onedrive-trong-60-phut.ps1) | Bước 6: Diễn tập khôi phục OneDrive trong 60 phút | PowerShell (Microsoft Graph SDK) |

Đọc phần **Điều kiện cần** trong bài để biết license, role và scope Microsoft Graph cần có, và phần **Rollback** trước khi chạy trên tenant production.
