# Bài: Defender for Endpoint: Onboard thiết bị và bật ASR rules
# Nguồn: https://www.khongkho.com/defender-for-endpoint-onboard-asr-rules/
# Phần: Test EDR với detection test của Microsoft
# Lưu ý: đã kiểm tra cú pháp, CHƯA chạy trên tenant thật. Hãy chạy thử trên tenant lab trước.

powershell.exe -NoExit -ExecutionPolicy Bypass -WindowStyle Hidden $ErrorActionPreference = 'silentlycontinue';(New-Object System.Net.WebClient).DownloadFile('http://127.0.0.1/1.exe', 'C:\\test-MDATP-test\\invoice.exe');Start-Process 'C:\\test-MDATP-test\\invoice.exe'
