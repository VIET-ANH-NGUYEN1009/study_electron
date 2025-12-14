# 🎯 Hướng Dẫn: Icon Desktop Giống Taskbar

## ❓ Vấn Đề
Icon trên desktop shortcut đang hiển thị icon khác (ví dụ: icon Zalo), trong khi icon trên taskbar đã đúng.

## ✅ Giải Pháp

**Icon trên taskbar và desktop đều lấy từ file .exe**, nên chúng phải giống nhau. Nếu khác nhau, có nghĩa là shortcut đang trỏ đến file sai hoặc đang cache icon cũ.

## 🚀 Cách 1: Dùng Script Tự Động (Khuyến Nghị)

1. **Đảm bảo đã build app**:
   ```bash
   npm run make
   ```

2. **Chạy script**:
   ```bash
   fix-shortcut-icon.bat
   ```

Script sẽ tự động:
- Xóa shortcut cũ trên desktop
- Tạo shortcut mới trỏ đến file .exe đúng
- Set icon từ file .exe (giống taskbar)
- Refresh desktop

## 📝 Cách 2: Làm Thủ Công

### Bước 1: Xóa Shortcut Cũ

1. **Tìm shortcut trên desktop** có tên "my-app"
2. **Click chuột phải** → **Delete**
   - Hoặc kéo vào Recycle Bin

### Bước 2: Tạo Shortcut Mới

**Cách A: Từ File Explorer**
1. Vào thư mục: `out\my-app-win32-x64\`
2. **Click chuột phải** vào file `my-app.exe`
3. Chọn **"Create shortcut"**
4. **Kéo shortcut** ra desktop

**Cách B: Sửa Shortcut Cũ (nếu không muốn xóa)**
1. **Click chuột phải** vào shortcut trên desktop
2. Chọn **"Properties"**
3. Tab **"Shortcut"** → Click **"Change Icon..."**
4. **Browse** đến file:
   ```
   out\my-app-win32-x64\my-app.exe
   ```
5. **Chọn icon** (sẽ tự động chọn icon từ .exe)
6. Click **OK** → Click **OK** để đóng Properties

### Bước 3: Refresh Desktop

- Nhấn **F5** trên desktop
- Hoặc click chuột phải → **Refresh**

## 🔍 Kiểm Tra

1. **Icon trên taskbar**: Chạy app → Xem icon trên taskbar
2. **Icon trên desktop**: Xem shortcut trên desktop
3. **So sánh**: Hai icon phải **giống hệt nhau**

## ⚠️ Lưu Ý Quan Trọng

1. **Cả hai icon đều lấy từ file .exe**
   - Taskbar: Tự động lấy từ .exe khi app chạy
   - Desktop: Shortcut phải trỏ đến .exe đúng

2. **Shortcut phải trỏ đến file .exe đã build**
   - Đường dẫn: `out\my-app-win32-x64\my-app.exe`
   - Không trỏ đến file trong thư mục khác

3. **Windows cache icon**
   - Nếu vẫn thấy icon cũ, refresh desktop (F5)
   - Hoặc restart Windows Explorer

4. **Phải rebuild sau khi đổi icon**
   ```bash
   npm run make
   ```

## 🛠️ Xử Lý Sự Cố

### Icon vẫn không đổi sau khi tạo shortcut mới

1. **Kiểm tra file .exe có icon đúng không**:
   - Click chuột phải vào `my-app.exe`
   - Properties → Xem icon hiển thị
   - Nếu icon sai → Cần rebuild lại

2. **Xóa icon cache của Windows**:
   ```bash
   # Mở Command Prompt as Administrator
   del /a /q "%localappdata%\IconCache.db"
   del /a /f /q "%localappdata%\Microsoft\Windows\Explorer\iconcache*"
   taskkill /f /im explorer.exe
   start explorer.exe
   ```

3. **Restart Windows Explorer**:
   - Task Manager (Ctrl + Shift + Esc)
   - Tìm "Windows Explorer" → Restart

### Shortcut không tìm thấy file .exe

- Đảm bảo đã chạy `npm run make` để build app
- Kiểm tra đường dẫn: `out\my-app-win32-x64\my-app.exe`

## 📋 Checklist

- [ ] Đã rebuild app (`npm run make`)
- [ ] Đã xóa shortcut cũ trên desktop
- [ ] Đã tạo shortcut mới từ file .exe
- [ ] Shortcut trỏ đến: `out\my-app-win32-x64\my-app.exe`
- [ ] Icon trên desktop giống icon trên taskbar
- [ ] Đã refresh desktop (F5)

## 🎯 Tóm Tắt

**Để icon desktop giống taskbar:**
1. ✅ Rebuild app: `npm run make`
2. ✅ Xóa shortcut cũ
3. ✅ Tạo shortcut mới từ file .exe
4. ✅ Refresh desktop

**Hoặc chạy script tự động:**
```bash
fix-shortcut-icon.bat
```

---

**Lưu ý**: Icon trên taskbar và desktop đều lấy từ file .exe, nên chúng phải giống nhau. Nếu khác nhau, shortcut đang trỏ sai hoặc đang cache icon cũ.

