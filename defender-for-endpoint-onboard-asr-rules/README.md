# Defender for Endpoint: Onboard thiết bị và bật ASR rules

Script đi kèm bài viết: [Defender for Endpoint: Onboard thiết bị và bật ASR rules](https://www.khongkho.com/defender-for-endpoint-onboard-asr-rules/)

| File | Phần trong bài | Loại |
|---|---|---|
| [`01-xem-ket-qua-asr-trong-defender-portal.kql`](01-xem-ket-qua-asr-trong-defender-portal.kql) | Xem kết quả ASR trong Defender portal | KQL |
| [`02-test-edr-voi-detection-test-cua-microsoft.ps1`](02-test-edr-voi-detection-test-cua-microsoft.ps1) | Test EDR với detection test của Microsoft | PowerShell (Microsoft Graph SDK) |
| [`03-kiem-tra-verify.ps1`](03-kiem-tra-verify.ps1) | Kiểm tra (Verify) | PowerShell (Microsoft Graph SDK) |
| [`04-kiem-tra-verify.ps1`](04-kiem-tra-verify.ps1) | Kiểm tra (Verify) | PowerShell (Microsoft Graph SDK) |
| [`05-rollback-quay-lai-khi-co-su-co.ps1`](05-rollback-quay-lai-khi-co-su-co.ps1) | Rollback: quay lại khi có sự cố | PowerShell (Microsoft Graph SDK) |

Đọc phần **Điều kiện cần** trong bài để biết license, role và scope Microsoft Graph cần có, và phần **Rollback** trước khi chạy trên tenant production.
