# 🔧 Hướng Dẫn Sửa Icon Trên Desktop

## ❌ Vấn Đề
Bạn đã sửa icon và rebuild nhưng icon trên desktop shortcut vẫn không đổi.

## ✅ Giải Pháp

### Cách 1: Xóa Shortcut Cũ và Tạo Lại (Khuyến Nghị)

1. **Xóa shortcut cũ trên desktop**
   - Click chuột phải vào shortcut → Delete
   - Hoặc kéo vào Recycle Bin

2. **Rebuild lại app** (nếu chưa rebuild sau khi đổi icon):
   ```bash
   npm run make
   ```

3. **Tạo shortcut mới**:
   - Vào thư mục: `out\my-app-win32-x64\`
   - Click chuột phải vào file `my-app.exe`
   - Chọn **"Create shortcut"**
   - Kéo shortcut ra desktop

### Cách 2: Sửa Shortcut Cũ

1. **Click chuột phải vào shortcut trên desktop**
2. **Chọn "Properties"**
3. **Tab "Shortcut"** → Click nút **"Change Icon..."**
4. **Browse** đến file `my-app.exe` trong thư mục:
   ```
   out\my-app-win32-x64\my-app.exe
   ```
5. **Chọn icon** và click **OK**
6. Click **OK** để đóng Properties

### Cách 3: Cài Đặt Lại Từ Installer

1. **Chạy file installer** trong:
   ```
   out\make\squirrel.windows\x64\my-app-1.0.0 Setup.exe
   ```
2. Installer sẽ **tự động tạo shortcut mới** với icon đúng

### Cách 4: Xóa Icon Cache của Windows

Nếu các cách trên không hiệu quả:

1. **Refresh desktop**:
   - Nhấn `F5` trên desktop
   - Hoặc click chuột phải → Refresh

2. **Restart Windows Explorer**:
   - Mở **Task Manager** (Ctrl + Shift + Esc)
   - Tìm **"Windows Explorer"**
   - Click chuột phải → **Restart**

3. **Xóa icon cache thủ công**:
   ```bash
   # Mở Command Prompt as Administrator
   del /a /q "%localappdata%\IconCache.db"
   del /a /f /q "%localappdata%\Microsoft\Windows\Explorer\iconcache*"
   taskkill /f /im explorer.exe
   start explorer.exe
   ```

## 🔍 Kiểm Tra Icon Đã Được Embed Chưa

1. **Vào thư mục**: `out\my-app-win32-x64\`
2. **Click chuột phải vào** `my-app.exe`
3. **Chọn "Properties"**
4. **Tab "Details"** → Xem thông tin icon
5. **Tab "Shortcut"** (nếu là shortcut) → Click "Change Icon" → Xem icon hiển thị

Nếu icon trong Properties đúng → Icon đã được embed vào .exe
Nếu icon trong Properties vẫn sai → Cần rebuild lại

## ⚠️ Lưu Ý Quan Trọng

1. **Icon trên desktop shortcut lấy từ file .exe**, không phải từ icon của cửa sổ
2. **Windows cache icon**, nên shortcut cũ có thể vẫn hiển thị icon cũ
3. **Phải rebuild** sau mỗi lần thay đổi icon
4. **Tạo shortcut mới** từ file .exe mới để đảm bảo icon đúng
5. **Không chạy từ `npm start`** để test icon - phải chạy từ file .exe đã build

## 🚀 Script Tự Động

Chạy file `fix-desktop-icon.bat` để tự động:
- Xóa thư mục out cũ
- Rebuild app
- Refresh icon cache

```bash
fix-desktop-icon.bat
```

Sau đó làm theo hướng dẫn trong script.

## 📝 Checklist

- [ ] Đã rebuild app sau khi đổi icon (`npm run make`)
- [ ] Đã xóa shortcut cũ trên desktop
- [ ] Đã tạo shortcut mới từ file .exe mới
- [ ] Đã refresh desktop (F5)
- [ ] Icon trong Properties của .exe đã đúng
- [ ] Icon trên desktop đã đổi

---

**Nếu vẫn không được**, thử:
1. Đổi `productName` trong `package.json` thành tên khác
2. Rebuild lại
3. Tạo shortcut mới

