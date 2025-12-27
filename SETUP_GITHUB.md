# 🚀 Hướng dẫn đưa project lên GitHub

## Bước 1: Khởi tạo Git repository

Mở terminal trong thư mục `xiangqi_game` và chạy:

```bash
# Khởi tạo git repository
git init

# Thêm tất cả files
git add .

# Commit đầu tiên
git commit -m "Initial commit: Complete Chinese Chess game with Flutter & Flame"
```

## Bước 2: Kết nối với GitHub repository

```bash
# Thêm remote repository (thay YOUR_USERNAME bằng username GitHub của bạn)
git remote add origin https://github.com/DYBInh2k5/xiangqi_game.git

# Đẩy code lên GitHub
git branch -M main
git push -u origin main
```

## Bước 3: Cấu hình Git (nếu chưa có)

```bash
# Cấu hình tên và email
git config --global user.name "DYBInh2k5"
git config --global user.email "binh.vd01500@sinhvien.hoasen.edu.vn"
```

## Bước 4: Tạo repository trên GitHub

1. Đi tới https://github.com/DYBInh2k5
2. Click "New repository"
3. Đặt tên: `xiangqi_game`
4. Mô tả: `🏮 Beautiful Chinese Chess game built with Flutter & Flame`
5. Chọn "Public"
6. KHÔNG tick "Add a README file" (vì đã có sẵn)
7. Click "Create repository"

## Bước 5: Push code lên GitHub

```bash
# Push code lên GitHub
git push -u origin main
```

## Bước 6: Cập nhật README trên GitHub

Sau khi push xong, repository sẽ tự động hiển thị README.md đẹp với:
- Badges và icons
- Screenshots (có thể thêm sau)
- Hướng dẫn cài đặt
- Tính năng game
- Thông tin liên hệ

## Bước 7: Thêm Topics và Description

Trên GitHub repository:
1. Click "⚙️ Settings" 
2. Trong phần "About", thêm:
   - **Description**: `🏮 Beautiful Chinese Chess (Xiangqi) game with authentic rules, 3D pieces, and cross-platform support`
   - **Topics**: `flutter`, `flame`, `chinese-chess`, `xiangqi`, `game`, `dart`, `mobile`, `web`, `desktop`
   - **Website**: (có thể để trống hoặc link demo)

## Bước 8: Tạo Release đầu tiên

1. Đi tới tab "Releases"
2. Click "Create a new release"
3. Tag version: `v1.0.0`
4. Release title: `🏮 Chinese Chess v1.0.0 - Initial Release`
5. Mô tả release (copy từ CHANGELOG.md)
6. Click "Publish release"

## 🎉 Hoàn thành!

Repository của bạn giờ đã sẵn sàng tại:
**https://github.com/DYBInh2k5/xiangqi_game**

### Các lệnh Git hữu ích:

```bash
# Kiểm tra trạng thái
git status

# Thêm thay đổi mới
git add .
git commit -m "Update: description of changes"
git push

# Xem lịch sử commit
git log --oneline

# Tạo branch mới cho feature
git checkout -b feature/new-feature
```

### Lưu ý:
- Repository đã được cấu hình với .gitignore phù hợp cho Flutter
- README.md đã được tối ưu với badges và hướng dẫn đầy đủ
- License MIT đã được thêm
- CHANGELOG.md ghi lại tất cả tính năng