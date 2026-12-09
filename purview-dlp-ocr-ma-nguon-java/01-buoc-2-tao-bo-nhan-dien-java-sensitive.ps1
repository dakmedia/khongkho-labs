# Bài: Purview DLP: Chặn rò rỉ mã nguồn Java bằng OCR và SIT
# Nguồn: https://www.khongkho.com/purview-dlp-ocr-ma-nguon-java/
# Phần: Bước 2: Tạo bộ nhận diện Java (Sensitive Information Type - SIT)
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

# Thử regex trên máy trước khi dán vào Purview (không cần kết nối tenant)
# Lưu ý: PowerShell dùng engine .NET, Purview dùng Boost.RegEx 5.1.3, nên đây chỉ là bước kiểm tra sơ bộ
$pattern = '\b((?:public|private|protected)\s+(?:class|interface|enum)\s+\w+|System\.out\.print(?:ln)?|public\s+static\s+void\s+main|import\s+java\.[\w.*]+;)'

$javaMau = @'
import java.util.List;
public class HelloKhongKho {
    public static void main(String[] args) {
        System.out.println("Xin chao");
    }
}
'@
$vanBanThuong = 'Bao cao quy 3: doanh thu tang 12%, khong co ma nguon.'

$rx = [regex]::new($pattern)
"Số nhóm bắt (phải bằng 1): " + ($rx.GetGroupNumbers().Count - 1)
"Khớp trong code Java: " + $rx.Matches($javaMau).Count
"Khớp trong văn bản thường: " + $rx.Matches($vanBanThuong).Count
# Kết quả mong đợi: 1 nhóm bắt, 4 khớp trong code Java, 0 khớp trong văn bản thường
