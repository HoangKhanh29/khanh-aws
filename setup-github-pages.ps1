# # Script tự động setup GitHub Pages
# param(
#     [Parameter(Mandatory=$true)]
#     [string]$GitHubUsername,
    
#     [Parameter(Mandatory=$true)]
#     [string]$RepositoryName,
    
#     [Parameter(Mandatory=$false)]
#     [string]$RepositoryDescription = "Real-Time Data Processing with AWS Kinesis, Lambda, and S3 Workshop"
# )

# Write-Host "=== SETUP GITHUB PAGES CHO AWS WORKSHOP ===" -ForegroundColor Cyan
# Write-Host ""

# # Hiển thị thông tin
# Write-Host "Thông tin cấu hình:" -ForegroundColor Yellow
# Write-Host "  Username: $GitHubUsername" -ForegroundColor White
# Write-Host "  Repository: $RepositoryName" -ForegroundColor White
# Write-Host "  URL GitHub Pages: https://$GitHubUsername.github.io/$RepositoryName/" -ForegroundColor Green
# Write-Host ""

# # Bước 1: Cập nhật file index.json
# Write-Host "Bước 1: Cập nhật file index.json..." -ForegroundColor Cyan
# $indexJsonPath = "index.json"
# if (Test-Path $indexJsonPath) {
#     $content = Get-Content -Path $indexJsonPath -Raw -Encoding UTF8
#     $newContent = $content -replace "\[YOUR-NEW-USERNAME\]", $GitHubUsername -replace "\[YOUR-NEW-REPO\]", $RepositoryName
#     Set-Content -Path $indexJsonPath -Value $newContent -Encoding UTF8
#     Write-Host "  ✓ Đã cập nhật index.json" -ForegroundColor Green
# } else {
#     Write-Host "  ✗ Không tìm thấy file index.json" -ForegroundColor Red
# }

# # Bước 2: Cập nhật URLs trong file HTML
# Write-Host "Bước 2: Cập nhật URLs trong file HTML..." -ForegroundColor Cyan
# $OldUrl = "tandung-dz.github.io/Real-Time-Kinesis-Lambda--and-S3_WorkShop"
# $NewUrl = "$GitHubUsername.github.io/$RepositoryName"

# $htmlFiles = Get-ChildItem -Path "." -Filter "*.html" -Recurse
# $updatedHtmlCount = 0

# foreach ($file in $htmlFiles) {
#     $content = Get-Content -Path $file.FullName -Raw -Encoding UTF8
#     $newContent = $content -replace $OldUrl, $NewUrl
    
#     if ($content -ne $newContent) {
#         Set-Content -Path $file.FullName -Value $newContent -Encoding UTF8
#         $updatedHtmlCount++
#     }
# }

# Write-Host "  ✓ Đã cập nhật $updatedHtmlCount file HTML" -ForegroundColor Green

# # Bước 3: Cập nhật URLs trong file XML
# Write-Host "Bước 3: Cập nhật URLs trong file XML..." -ForegroundColor Cyan
# $xmlFiles = Get-ChildItem -Path "." -Filter "*.xml" -Recurse
# $updatedXmlCount = 0

# foreach ($file in $xmlFiles) {
#     $content = Get-Content -Path $file.FullName -Raw -Encoding UTF8
#     $newContent = $content -replace $OldUrl, $NewUrl
    
#     if ($content -ne $newContent) {
#         Set-Content -Path $file.FullName -Value $newContent -Encoding UTF8
#         $updatedXmlCount++
#     }
# }

# Write-Host "  ✓ Đã cập nhật $updatedXmlCount file XML" -ForegroundColor Green

# Write-Host ""
# Write-Host "=== HOÀN THÀNH CẬP NHẬT CODE ===" -ForegroundColor Green
# Write-Host ""

# # Hiển thị hướng dẫn tiếp theo
# Write-Host "=== HƯỚNG DẪN TIẾP THEO ===" -ForegroundColor Yellow
# Write-Host ""
# Write-Host "1. Tạo repository trên GitHub:" -ForegroundColor White
# Write-Host "   - Truy cập: https://github.com/new" -ForegroundColor Gray
# Write-Host "   - Repository name: $RepositoryName" -ForegroundColor Gray
# Write-Host "   - Description: $RepositoryDescription" -ForegroundColor Gray
# Write-Host ""
# Write-Host "2. Clone repository về máy local:" -ForegroundColor White
# Write-Host "   git clone https://github.com/$GitHubUsername/$RepositoryName.git" -ForegroundColor Gray
# Write-Host "   cd $RepositoryName" -ForegroundColor Gray
# Write-Host ""
# Write-Host "3. Copy tất cả file từ thư mục này vào repository" -ForegroundColor White
# Write-Host ""
# Write-Host "4. Commit và push code:" -ForegroundColor White
# Write-Host "   git add ." -ForegroundColor Gray
# Write-Host "   git commit -m `"Initial commit: AWS Kinesis Lambda Workshop`"" -ForegroundColor Gray
# Write-Host "   git push origin main" -ForegroundColor Gray
# Write-Host ""
# Write-Host "5. Setup GitHub Pages:" -ForegroundColor White
# Write-Host "   - Vào Settings > Pages" -ForegroundColor Gray
# Write-Host "   - Source: Deploy from a branch" -ForegroundColor Gray
# Write-Host "   - Branch: main" -ForegroundColor Gray
# Write-Host "   - Folder: / (root)" -ForegroundColor Gray
# Write-Host ""
# Write-Host "6. Truy cập website:" -ForegroundColor White
# Write-Host "   https://$GitHubUsername.github.io/$RepositoryName/" -ForegroundColor Green
# Write-Host ""

# Write-Host "=== LƯU Ý ===" -ForegroundColor Yellow
# Write-Host "- Backup code trước khi thực hiện" -ForegroundColor White
# Write-Host "- Chờ vài phút để GitHub Pages deploy" -ForegroundColor White
# Write-Host "- Kiểm tra tất cả link navigation" -ForegroundColor White
