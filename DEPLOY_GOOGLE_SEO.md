# Hướng dẫn đưa DuyCadTools Store lên mạng & tìm thấy trên Google

## Bước 1: Cấu hình Firebase (Gmail Admin thật & Xác thực Email User)
1. Vào https://console.firebase.google.com -> tạo project mới -> bật **Authentication** và **Cloud Firestore**.
2. Trong **Authentication -> Sign-in method**, bật 2 phương thức:
   - **Google** (dùng cho tài khoản Admin Gmail thật và khách đăng nhập nhanh).
   - **Email/Password** (hệ thống sẽ tự gửi email xác thực `sendEmailVerification()` khi User đăng ký).
3. Trong **Project Settings -> Your apps -> Web app**, copy `firebaseConfig` dán vào biến `FIREBASE_CONFIG` đầu thẻ `<script>` trong file `index.html`.
4. Sửa biến `ADMIN_EMAILS = ['gmail-cua-ban@gmail.com'];` trong `index.html` và tạo document `siteSettings/global` trên Firestore có trường `authPolicy.adminEmails: ["gmail-cua-ban@gmail.com"]`.
5. Dán nội dung file `firestore.rules` vào **Firestore Database -> Rules -> Publish**.

## Bước 2: Deploy lên Cloudflare Pages (Miễn phí, HTTPS sẵn)
1. Upload thư mục này (`index.html`, `robots.txt`, `sitemap.xml`) lên GitHub repository mới.
2. Vào https://dash.cloudflare.com -> **Workers & Pages -> Create -> Pages -> Connect to Git** -> chọn repo (không cần Build command, Output directory: `/`).
3. Sau khi có link `https://<ten-du-an>.pages.dev`, quay lại **Firebase Console -> Authentication -> Settings -> Authorized domains -> Add domain** và thêm tên miền đó (cùng domain riêng nếu có).

## Bước 3: Đưa web lên Google Search (Để tìm thấy trên Google)
1. Thay URL `https://duycadtools.pages.dev/` trong `index.html` (thẻ `canonical`, `og:url`, `JSON-LD`), `robots.txt` và `sitemap.xml` thành tên miền thật của bạn.
2. Vào https://search.google.com/search-console -> **Thêm tài sản (URL Prefix)** -> xác minh quyền sở hữu bằng thẻ meta HTML của Google.
3. Vào mục **Sơ đồ trang web (Sitemaps)** -> gửi `sitemap.xml` và bấm **Yêu cầu lập chỉ mục (Request Indexing)** cho trang chủ.
