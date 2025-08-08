# Hướng dẫn tạo GitHub Repository và Setup GitHub Pages

## Bước 1: Tạo Repository trên GitHub

### 1.1. Đăng nhập GitHub
- Truy cập https://github.com
- Đăng nhập vào tài khoản GitHub của bạn

### 1.2. Tạo Repository mới
1. Click nút **"New"** hoặc **"+"** ở góc trên bên phải
2. Chọn **"New repository"**
3. Điền thông tin:
   - **Repository name**: `aws-kinesis-lambda-workshop` (hoặc tên bạn muốn)
   - **Description**: `Real-Time Data Processing with AWS Kinesis, Lambda, and S3 Workshop`
   - **Visibility**: Chọn Public hoặc Private
   - **Initialize this repository with**: Không chọn gì (để trống)
4. Click **"Create repository"**

### 1.3. Ghi nhớ thông tin
- **Username**: Tên người dùng GitHub của bạn
- **Repository name**: Tên repository vừa tạo
- **URL GitHub Pages**: `https://[username].github.io/[repository-name]/`

## Bước 2: Upload code lên GitHub

### 2.1. Clone repository về máy local
```bash
git clone https://github.com/[username]/[repository-name].git
cd [repository-name]
```

### 2.2. Copy code vào thư mục
- Copy tất cả file từ thư mục `Real-Time-Kinesis-Lambda--and-S3_WorkShop-master` vào thư mục repository vừa clone
- Hoặc nếu bạn đang ở trong thư mục workshop, copy tất cả file vào thư mục repository

### 2.3. Commit và push code
```bash
git add .
git commit -m "Initial commit: AWS Kinesis Lambda Workshop"
git push origin main
```

## Bước 3: Setup GitHub Pages

### 3.1. Vào Settings của Repository
1. Trong repository, click tab **"Settings"**
2. Scroll xuống phần **"Pages"** (bên trái)

### 3.2. Cấu hình GitHub Pages
1. Trong **"Source"**, chọn **"Deploy from a branch"**
2. Trong **"Branch"**, chọn **"main"** (hoặc **"master"**)
3. Trong **"Folder"**, chọn **"/ (root)"**
4. Click **"Save"**

### 3.3. Chờ deploy
- GitHub sẽ mất vài phút để build và deploy
- Bạn sẽ thấy thông báo: "Your site is published at https://[username].github.io/[repository-name]/"

## Bước 4: Cập nhật URLs trong code

### 4.1. Cập nhật file index.json
Thay thế `[YOUR-NEW-USERNAME]` và `[YOUR-NEW-REPO]` trong file `index.json` bằng thông tin thực tế.

Ví dụ:
- Username: `myusername`
- Repository: `aws-kinesis-lambda-workshop`
- URL mới sẽ là: `https://myusername.github.io/aws-kinesis-lambda-workshop/`

### 4.2. Chạy script PowerShell

#### Cập nhật file HTML:
```powershell
.\update-urls.ps1 -NewUsername "myusername" -NewRepo "aws-kinesis-lambda-workshop"
```

#### Cập nhật file XML:
```powershell
.\update-xml-urls.ps1 -NewUsername "myusername" -NewRepo "aws-kinesis-lambda-workshop"
```

## Bước 5: Commit và push thay đổi

```bash
git add .
git commit -m "Update URLs for GitHub Pages"
git push origin main
```

## Bước 6: Kiểm tra

### 6.1. Kiểm tra GitHub Pages
- Truy cập URL: `https://[username].github.io/[repository-name]/`
- Đảm bảo website hiển thị đúng

### 6.2. Kiểm tra navigation
- Click vào các link navigation
- Đảm bảo tất cả link đều hoạt động
- Kiểm tra search functionality

## Bước 7: Troubleshooting

### Nếu GitHub Pages không hoạt động:
1. Kiểm tra Settings > Pages
2. Đảm bảo branch được chọn đúng
3. Chờ vài phút để GitHub build lại

### Nếu link bị lỗi:
1. Kiểm tra file `index.json` đã được cập nhật
2. Chạy lại script PowerShell
3. Commit và push lại

## Lưu ý quan trọng
- **Backup**: Luôn backup code trước khi thực hiện thay đổi
- **Testing**: Test website sau khi deploy
- **Custom domain**: Nếu muốn dùng domain riêng, cấu hình trong Settings > Pages
- **HTTPS**: GitHub Pages tự động có HTTPS

## Ví dụ hoàn chỉnh

Giả sử:
- Username: `johndoe`
- Repository: `aws-workshop`

**Các bước thực hiện:**
1. Tạo repository `aws-workshop` trên GitHub
2. Setup GitHub Pages cho repository
3. Upload code lên repository
4. Chạy script: `.\update-urls.ps1 -NewUsername "johndoe" -NewRepo "aws-workshop"`
5. Commit và push
6. Truy cập: `https://johndoe.github.io/aws-workshop/`
