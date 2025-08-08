# # Script để thay đổi URL trong file XML
# param(
#     [Parameter(Mandatory=$true)]
#     [string]$NewUsername,
    
#     [Parameter(Mandatory=$true)]
#     [string]$NewRepo
# )

# $OldUrl = "tandung-dz.github.io/Real-Time-Kinesis-Lambda--and-S3_WorkShop"
# $NewUrl = "$NewUsername.github.io/$NewRepo"

# Write-Host "Thay đổi URL trong file XML từ: $OldUrl" -ForegroundColor Yellow
# Write-Host "Thành URL: $NewUrl" -ForegroundColor Green

# # Tìm tất cả file XML
# $xmlFiles = Get-ChildItem -Path "." -Filter "*.xml" -Recurse

# $totalFiles = $xmlFiles.Count
# $processedFiles = 0

# foreach ($file in $xmlFiles) {
#     Write-Host "Đang xử lý: $($file.FullName)" -ForegroundColor Cyan
    
#     # Đọc nội dung file
#     $content = Get-Content -Path $file.FullName -Raw -Encoding UTF8
    
#     # Thay thế URL
#     $newContent = $content -replace $OldUrl, $NewUrl
    
#     # Ghi lại file nếu có thay đổi
#     if ($content -ne $newContent) {
#         Set-Content -Path $file.FullName -Value $newContent -Encoding UTF8
#         Write-Host "  ✓ Đã cập nhật" -ForegroundColor Green
#     } else {
#         Write-Host "  - Không có thay đổi" -ForegroundColor Gray
#     }
    
#     $processedFiles++
#     Write-Progress -Activity "Đang cập nhật URLs trong XML" -Status "File $processedFiles/$totalFiles" -PercentComplete (($processedFiles / $totalFiles) * 100)
# }

# Write-Host "`nHoàn thành! Đã xử lý $processedFiles file XML." -ForegroundColor Green


# Script để thay đổi URL trong file XML
param(
    [Parameter(Mandatory=$true)]
    [string]$NewUsername,
    
    [Parameter(Mandatory=$true)]
    [string]$NewRepo
)

$OldUrl = "tandung-dz.github.io/Real-Time-Kinesis-Lambda--and-S3_WorkShop"
$NewUrl = "$NewUsername.github.io/$NewRepo"

Write-Host "Thay đổi URL trong file XML từ: $OldUrl" -ForegroundColor Yellow
Write-Host "Thành URL: $NewUrl" -ForegroundColor Green

# Tìm tất cả file XML
$xmlFiles = Get-ChildItem -Path "." -Filter "*.xml" -Recurse

$totalFiles = $xmlFiles.Count
$processedFiles = 0

foreach ($file in $xmlFiles) {
    Write-Host "Đang xử lý: $($file.FullName)" -ForegroundColor Cyan
    
    # Đọc nội dung file
    $content = Get-Content -Path $file.FullName -Raw -Encoding UTF8
    
    # Thay thế URL
    $newContent = $content -replace $OldUrl, $NewUrl
    
    # Ghi lại file nếu có thay đổi
    if ($content -ne $newContent) {
        Set-Content -Path $file.FullName -Value $newContent -Encoding UTF8
        Write-Host "  ✓ Đã cập nhật" -ForegroundColor Green
    } else {
        Write-Host "  - Không có thay đổi" -ForegroundColor Gray
    }
    
    $processedFiles++
    Write-Progress -Activity "Đang cập nhật URLs trong XML" -Status "File $processedFiles/$totalFiles" -PercentComplete (($processedFiles / $totalFiles) * 100)
}

Write-Host "`nHoàn thành! Đã xử lý $processedFiles file XML." -ForegroundColor Green
