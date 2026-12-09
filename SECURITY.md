# Bảo mật

## Báo lỗ hổng hoặc dữ liệu nhạy cảm

Nếu bạn phát hiện:

- một script có thể gây hại ngoài ý muốn (ví dụ xóa hoặc mở quyền rộng hơn những gì bài viết mô tả), hoặc
- dữ liệu thật bị lọt vào repo (tenant ID, tên miền, email, địa chỉ IP, secret),

hãy báo **riêng** qua [Report a vulnerability](https://github.com/dakmedia/khongkho-labs/security/advisories/new), đừng mở issue công khai. Mình sẽ phản hồi sớm nhất có thể.

## Khi dùng script trong repo

- Script đã kiểm tra cú pháp nhưng chưa được chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.
- Đăng nhập Microsoft Graph với scope tối thiểu ghi trong script. Ngắt kết nối (`Disconnect-MgGraph`) khi chạy xong.
- Không lưu secret, client secret hay certificate trong script. Không commit chúng vào bất kỳ repo nào.
