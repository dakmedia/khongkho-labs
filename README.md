# khongkho-labs

[![Kiểm tra script](https://github.com/dakmedia/khongkho-labs/actions/workflows/kiem-tra-script.yml/badge.svg)](https://github.com/dakmedia/khongkho-labs/actions/workflows/kiem-tra-script.yml)

Script và mẫu cấu hình đi kèm các bài hands-on trên blog [Không Khó (khongkho.com)](https://www.khongkho.com) về Microsoft Security (Entra ID, Defender XDR, Purview, Intune, Sentinel) và AI Security.

## Cách dùng

- Mỗi thư mục ứng với một bài viết, tên thư mục trùng slug của bài. Trong mỗi thư mục có `README.md` liệt kê script và link về bài.
- Script PowerShell dùng **Microsoft Graph PowerShell SDK** (không dùng module AzureAD/MSOnline đã ngừng hỗ trợ). Cài đặt:
  ```powershell
  Install-Module Microsoft.Graph -Scope CurrentUser
  ```
  Script Purview/Exchange dùng module `ExchangeOnlineManagement`.
- Query KQL chạy trong **Advanced Hunting** (Microsoft Defender) hoặc **Microsoft Sentinel**.

## Lưu ý quan trọng

- Script đã được kiểm tra cú pháp nhưng **chưa được chạy trên tenant thật**. Hãy chạy thử trên tenant lab (bản trial hoặc tenant dev) trước.
- Đọc phần **Điều kiện cần** (license, role, scope) và **Rollback** trong bài trước khi chạy trên tenant production.
- Thay mọi giá trị mẫu (IP `203.0.113.x`, domain `contoso…`, tên nhóm) bằng giá trị của bạn. Không commit tenant ID, secret hay dữ liệu thật vào repo này.

## Danh sách bài

<!-- POSTS:START -->
| Thư mục | Bài viết |
|---|---|
| [`chan-upload-du-lieu-nhay-cam-len-google-drive-dropbox/`](chan-upload-du-lieu-nhay-cam-len-google-drive-dropbox/) | [Endpoint DLP: Chặn upload dữ liệu lên Google Drive và Dropbox](https://www.khongkho.com/chan-upload-du-lieu-nhay-cam-len-google-drive-dropbox/) |
| [`chong-ransomware-asr-onedrive/`](chong-ransomware-asr-onedrive/) | [Chống ransomware: ASR, Controlled folder access và OneDrive](https://www.khongkho.com/chong-ransomware-asr-onedrive/) |
| [`conditional-access-cho-smb-7-policy/`](conditional-access-cho-smb-7-policy/) | [Conditional Access cho SMB: 7 policy thay Security defaults](https://www.khongkho.com/conditional-access-cho-smb-7-policy/) |
| [`conditional-access-nang-cao-policy-matrix/`](conditional-access-nang-cao-policy-matrix/) | [Conditional Access nâng cao: Policy matrix và thiết bị compliant](https://www.khongkho.com/conditional-access-nang-cao-policy-matrix/) |
| [`copilot-va-ai-chat-chan-ro-ri-du-lieu-khach-hang/`](copilot-va-ai-chat-chan-ro-ri-du-lieu-khach-hang/) | [Copilot và AI Chat: Chặn rò rỉ dữ liệu khách hàng](https://www.khongkho.com/copilot-va-ai-chat-chan-ro-ri-du-lieu-khach-hang/) |
| [`defender-for-cloud-cspm-quet-lo-hong/`](defender-for-cloud-cspm-quet-lo-hong/) | [Defender for Cloud: CSPM và quét lỗ hổng cho Azure workloads](https://www.khongkho.com/defender-for-cloud-cspm-quet-lo-hong/) |
| [`defender-for-endpoint-onboard-asr-rules/`](defender-for-endpoint-onboard-asr-rules/) | [Defender for Endpoint: Onboard thiết bị và bật ASR rules](https://www.khongkho.com/defender-for-endpoint-onboard-asr-rules/) |
| [`dieu-tra-tan-cong-end-to-end-tu-mot-man-hinh-duy-nhat/`](dieu-tra-tan-cong-end-to-end-tu-mot-man-hinh-duy-nhat/) | [Defender XDR: Điều tra tấn công end-to-end trên một màn hình](https://www.khongkho.com/dieu-tra-tan-cong-end-to-end-tu-mot-man-hinh-duy-nhat/) |
| [`global-secure-access-thay-vpn/`](global-secure-access-thay-vpn/) | [Global Secure Access: Thay VPN, lọc web và bảo vệ truy cập AI](https://www.khongkho.com/global-secure-access-thay-vpn/) |
| [`intune-cho-smb-thiet-bi-compliant/`](intune-cho-smb-thiet-bi-compliant/) | [Intune cho SMB: Thiết bị compliant, BitLocker, LAPS và CA005](https://www.khongkho.com/intune-cho-smb-thiet-bi-compliant/) |
| [`kiem-soat-tai-khoan-admin-voi-just-in-time-access/`](kiem-soat-tai-khoan-admin-voi-just-in-time-access/) | [Entra PIM: Kiểm soát tài khoản admin bằng just-in-time access](https://www.khongkho.com/kiem-soat-tai-khoan-admin-voi-just-in-time-access/) |
| [`microsoft-365-business-premium-tinh-nang-bao-mat/`](microsoft-365-business-premium-tinh-nang-bao-mat/) | [Microsoft 365 Business Premium: 6 bước bảo mật nền tảng](https://www.khongkho.com/microsoft-365-business-premium-tinh-nang-bao-mat/) |
| [`ngan-chan-ro-ri-source-code/`](ngan-chan-ro-ri-source-code/) | [Microsoft Purview DLP: Ngăn chặn rò rỉ source code](https://www.khongkho.com/ngan-chan-ro-ri-source-code/) |
| [`passwordless-va-phishing-resistant-mfa/`](passwordless-va-phishing-resistant-mfa/) | [Passwordless: Triển khai passkey và MFA chống phishing](https://www.khongkho.com/passwordless-va-phishing-resistant-mfa/) |
| [`purview-bao-ve-du-lieu-insider-risk/`](purview-bao-ve-du-lieu-insider-risk/) | [Microsoft Purview: Bảo vệ dữ liệu từ phân loại đến Insider Risk](https://www.khongkho.com/purview-bao-ve-du-lieu-insider-risk/) |
| [`purview-dlp-ocr-ma-nguon-java/`](purview-dlp-ocr-ma-nguon-java/) | [Purview DLP: Chặn rò rỉ mã nguồn Java bằng OCR và SIT](https://www.khongkho.com/purview-dlp-ocr-ma-nguon-java/) |
| [`security-copilot-cho-soc-analyst/`](security-copilot-cho-soc-analyst/) | [Security Copilot: Tóm tắt incident, viết KQL, phân tích script](https://www.khongkho.com/security-copilot-cho-soc-analyst/) |
| [`sentinel-soar-tu-dong-xu-ly-incident/`](sentinel-soar-tu-dong-xu-ly-incident/) | [Sentinel SOAR: Tự động chặn user, báo Teams và tạo ticket](https://www.khongkho.com/sentinel-soar-tu-dong-xu-ly-incident/) |
| [`shadow-it-phat-hien-ung-dung-saas/`](shadow-it-phat-hien-ung-dung-saas/) | [Shadow IT: Phát hiện ứng dụng OAuth và SaaS chưa được duyệt](https://www.khongkho.com/shadow-it-phat-hien-ung-dung-saas/) |
| [`soc-playbook-microsoft-security/`](soc-playbook-microsoft-security/) | [SOC playbook với Microsoft Security: Kiến trúc, runbook và KPI](https://www.khongkho.com/soc-playbook-microsoft-security/) |
| [`trien-khai-microsoft-purview-information-protection-phan-1/`](trien-khai-microsoft-purview-information-protection-phan-1/) | [Purview Information Protection - Phần 1: Chuẩn bị thiết bị](https://www.khongkho.com/trien-khai-microsoft-purview-information-protection-phan-1/) |
| [`trien-khai-microsoft-purview-information-protection-phan-2/`](trien-khai-microsoft-purview-information-protection-phan-2/) | [Purview Information Protection - Phần 2: Label và DLP](https://www.khongkho.com/trien-khai-microsoft-purview-information-protection-phan-2/) |
| [`tu-viet-query-tim-moi-de-doa-ma-alert-tu-dong-bo-sot/`](tu-viet-query-tim-moi-de-doa-ma-alert-tu-dong-bo-sot/) | [Advanced Hunting với KQL: Tìm mối đe dọa mà alert bỏ sót](https://www.khongkho.com/tu-viet-query-tim-moi-de-doa-ma-alert-tu-dong-bo-sot/) |
| [`xay-dung-siem-tu-dau-ket-noi-du-lieu-va-tao-analytics-rules/`](xay-dung-siem-tu-dau-ket-noi-du-lieu-va-tao-analytics-rules/) | [Microsoft Sentinel: Dựng SIEM và tạo analytics rules từ đầu](https://www.khongkho.com/xay-dung-siem-tu-dau-ket-noi-du-lieu-va-tao-analytics-rules/) |
| [`xay-dung-zero-trust-tu-dau-voi-microsoft-entra-id/`](xay-dung-zero-trust-tu-dau-voi-microsoft-entra-id/) | [Microsoft Entra ID: Xây dựng nền tảng Zero Trust từ đầu](https://www.khongkho.com/xay-dung-zero-trust-tu-dau-voi-microsoft-entra-id/) |
<!-- POSTS:END -->

## Góp ý

Gặp lỗi khi chạy script? Mở [issue](https://github.com/dakmedia/khongkho-labs/issues) hoặc bình luận dưới bài viết trên khongkho.com.

## Giấy phép

[MIT](LICENSE)

## Góp ý và báo lỗi

- Script chạy sai, cmdlet đổi tham số hoặc portal đổi menu: mở [issue](https://github.com/dakmedia/khongkho-labs/issues/new/choose) theo mẫu, nhớ che tenant ID, domain, email trước khi dán log.
- Lỗ hổng bảo mật: báo riêng theo hướng dẫn trong [SECURITY.md](SECURITY.md), không mở issue công khai.
- Muốn đóng góp script: xem [CONTRIBUTING.md](CONTRIBUTING.md).
