# Góp ý và đóng góp

Cảm ơn bạn quan tâm tới khongkho-labs.

## Báo lỗi

Dùng mẫu [Báo lỗi script](https://github.com/dakmedia/khongkho-labs/issues/new/choose). Nhớ che mọi dữ liệu thật trước khi gửi.

## Gửi pull request

Mỗi script cần:

1. Dùng **Microsoft Graph PowerShell SDK** (hoặc `ExchangeOnlineManagement` cho Purview/Exchange). Không dùng module AzureAD/MSOnline.
2. Có `Connect-MgGraph -Scopes` liệt kê **đủ** scope cho mọi cmdlet trong file, và comment ghi role tối thiểu.
3. Xử lý trường hợp không có kết quả và có nhiều hơn một kết quả.
4. Comment tiếng Việt ngắn gọn, dòng cuối là `# Kết quả mong đợi: ...`.
5. Chỉ dùng giá trị mẫu (`contoso.com.vn`, `203.0.113.x`, `lab-user01`), không có dữ liệu thật.

CI sẽ tự kiểm tra cú pháp và chạy PSScriptAnalyzer ở mức Error cho mọi pull request.

Script trong repo được sinh từ bài viết trên khongkho.com. Nếu bạn sửa script, mình sẽ cập nhật bài viết tương ứng.
