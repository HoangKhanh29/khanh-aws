# 🚀 Hướng dẫn nhanh - Setup GitHub Pages

## Bước 1: Chạy script tự động

```powershell
.\setup-github-pages.ps1 -GitHubUsername "your-username" -RepositoryName "aws-workshop"
```

**Ví dụ:**
```powershell
.\setup-github-pages.ps1 -GitHubUsername "johndoe" -RepositoryName "aws-kinesis-workshop"
```

## Bước 2: Tạo repository trên GitHub

1. Truy cập: https://github.com/new
2. Điền thông tin:
   - **Repository name**: `aws-kinesis-workshop`
   - **Description**: `Real-Time Data Processing with AWS Kinesis, Lambda, and S3 Workshop`
   - **Visibility**: Public hoặc Private
3. Click **"Create repository"**

## Bước 3: Upload code

```bash
# Clone repository
git clone https://github.com/your-username/aws-kinesis-workshop.git
cd aws-kinesis-workshop

# Copy tất cả file từ thư mục workshop vào đây
# (Copy tất cả file từ Real-Time-Kinesis-Lambda--and-S3_WorkShop-master)

# Commit và push
git add .
git commit -m "Initial commit: AWS Kinesis Lambda Workshop"
git push origin main
```

## Bước 4: Setup GitHub Pages

1. Vào repository trên GitHub
2. Click **Settings** (tab)
3. Scroll xuống **Pages** (bên trái)
4. Cấu hình:
   - **Source**: Deploy from a branch
   - **Branch**: main
   - **Folder**: / (root)
5. Click **Save**

## Bước 5: Truy cập website

Chờ vài phút, sau đó truy cập:
```
https://your-username.github.io/aws-kinesis-workshop/
```

## ⚡ Script tự động hoàn chỉnh

Nếu muốn tự động hóa toàn bộ quá trình, chạy:

```powershell
# 1. Cập nhật URLs
.\setup-github-pages.ps1 -GitHubUsername "your-username" -RepositoryName "aws-workshop"

# 2. Tạo repository trên GitHub (thủ công)
# 3. Upload code (thủ công)
# 4. Setup GitHub Pages (thủ công)
```

## 🔧 Troubleshooting

### Nếu GitHub Pages không hoạt động:
- Kiểm tra Settings > Pages
- Đảm bảo branch được chọn đúng
- Chờ vài phút để GitHub build

### Nếu link bị lỗi:
- Chạy lại script PowerShell
- Kiểm tra file `index.json`
- Commit và push lại

## 📝 Lưu ý

- ✅ Backup code trước khi thực hiện
- ✅ Test website sau khi deploy
- ✅ Kiểm tra tất cả navigation links
- ✅ GitHub Pages tự động có HTTPS

