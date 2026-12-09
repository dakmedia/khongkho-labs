# Defender XDR: Điều tra tấn công end-to-end trên một màn hình

Script đi kèm bài viết: [Defender XDR: Điều tra tấn công end-to-end trên một màn hình](https://www.khongkho.com/dieu-tra-tan-cong-end-to-end-tu-mot-man-hinh-duy-nhat/)

| File | Phần trong bài | Loại |
|---|---|---|
| [`01-actions-cho-user-bi-compromise.ps1`](01-actions-cho-user-bi-compromise.ps1) | Actions cho user bị compromise | PowerShell (Microsoft Graph SDK) |
| [`02-buoc-8-custom-detection-rule.kql`](02-buoc-8-custom-detection-rule.kql) | Bước 8: Custom detection rule | KQL |
| [`03-kiem-tra-verify.kql`](03-kiem-tra-verify.kql) | Kiểm tra (Verify) | KQL |
| [`04-rollback-hoan-tac-response-actions.ps1`](04-rollback-hoan-tac-response-actions.ps1) | Rollback: hoàn tác response actions | PowerShell (Microsoft Graph SDK) |

Đọc phần **Điều kiện cần** trong bài để biết license, role và scope Microsoft Graph cần có, và phần **Rollback** trước khi chạy trên tenant production.
