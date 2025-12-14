# Hướng Dẫn Đổi Icon Cho Electron App

## 📋 Tổng Quan

Hướng dẫn này sẽ giúp bạn đổi icon cho ứng dụng Electron trên Windows, bao gồm:
- Icon của cửa sổ ứng dụng
- Icon trên taskbar (thanh tác vụ)
- Icon trên desktop shortcut
- Icon của file .exe

## 📁 Cấu Trúc File Icon

1. **Chuẩn bị file icon**: 
   - File icon phải có định dạng `.ico` cho Windows
   - Đặt file icon trong thư mục `assets/`
   - Ví dụ: `assets/R.ico`

2. **Kích thước icon được khuyến nghị**:
   - 16x16, 32x32, 48x48, 64x64, 128x128, 256x256 pixels
   - File .ico có thể chứa nhiều kích thước trong một file

## ⚙️ Cấu Hình

### 1. Cấu hình trong `forge.config.ts`

File `forge.config.ts` đã được cấu hình như sau:

```typescript
const config: ForgeConfig = {
  packagerConfig: {
    asar: true,
    icon: "./assets/R.ico",  // Icon cho file .exe
    extraResource: [
      "./assets/R.ico",      // Copy icon vào resources
    ],
    win32metadata: {
      "requested-execution-level": "asInvoker",
      "CompanyName": "My App",
      "FileDescription": "My Electron Application",
      "ProductName": "my-app",
    },
  },
  makers: [
    new MakerSquirrel({
      setupIcon: "./assets/R.ico",  // Icon cho installer
      name: "my-app",
    }),
  ],
};
```

### 2. Cấu hình trong `src/main.ts`

File `src/main.ts` đã được cấu hình để:
- Set AppUserModelId cho Windows taskbar
- Tìm icon ở nhiều vị trí (dev và production)

```typescript
// Set app user model ID (phải gọi trước khi app ready)
if (process.platform === "win32") {
  app.setAppUserModelId("com.my-app");
}

// Icon cho cửa sổ
const iconPath = process.env.NODE_ENV === "development"
  ? path.join(__dirname, "..", "assets", "R.ico")
  : path.join(process.resourcesPath, "assets", "R.ico");
```

## 🔨 Các Bước Thực Hiện

### Bước 1: Chuẩn bị file icon

1. Tạo hoặc tải file icon định dạng `.ico`
2. Đặt file vào thư mục `assets/`
3. Đảm bảo tên file khớp với cấu hình (ví dụ: `R.ico`)

### Bước 2: Cập nhật cấu hình (nếu cần)

Nếu bạn đổi tên file icon, cần cập nhật:
- `forge.config.ts`: Thay `R.ico` bằng tên file mới
- `src/main.ts`: Thay `R.ico` bằng tên file mới

### Bước 3: Xóa build cũ

```bash
# Xóa thư mục out (nếu có)
rmdir /s /q out
```

### Bước 4: Rebuild ứng dụng

```bash
# Build và tạo installer
npm run make

# Hoặc chỉ package (không tạo installer)
npm run package
```

### Bước 5: Kiểm tra icon

#### Icon trên cửa sổ ứng dụng:
- Chạy file `.exe` từ thư mục `out/my-app-win32-x64/`
- Icon sẽ hiển thị trên thanh tiêu đề cửa sổ

#### Icon trên taskbar:
- Icon sẽ tự động lấy từ file .exe
- Nếu không đổi, thử:
  1. Đóng app hoàn toàn
  2. Xóa cache: `%APPDATA%\my-app` (nếu có)
  3. Chạy lại app

#### Icon trên desktop shortcut:

**Cách 1: Tạo shortcut mới**
1. Vào thư mục `out/my-app-win32-x64/`
2. Click chuột phải vào `my-app.exe`
3. Chọn "Create shortcut"
4. Kéo shortcut ra desktop

**Cách 2: Cài đặt từ installer**
1. Chạy file installer trong `out/make/squirrel.windows/x64/`
2. Installer sẽ tạo shortcut với icon đúng

**Cách 3: Sửa shortcut cũ**
1. Click chuột phải vào shortcut trên desktop
2. Chọn "Properties"
3. Tab "Shortcut" → Click "Change Icon"
4. Browse đến file `my-app.exe` trong `out/my-app-win32-x64/`
5. Chọn icon và OK

## 🔧 Xử Lý Sự Cố

### Icon không đổi sau khi rebuild

1. **Xóa cache Windows**:
   ```bash
   # Xóa thư mục out
   rmdir /s /q out
   
   # Rebuild lại
   npm run make
   ```

2. **Refresh desktop**:
   - Nhấn `F5` trên desktop
   - Hoặc restart Windows Explorer:
     - Mở Task Manager (Ctrl + Shift + Esc)
     - Tìm "Windows Explorer" → Restart

3. **Kiểm tra file icon**:
   - Đảm bảo file `.ico` hợp lệ
   - Thử mở file bằng Windows để xem có hiển thị đúng không

4. **Đổi productName**:
   - Mở `package.json`
   - Đổi `productName` thành tên khác
   - Rebuild lại

### Icon hiển thị trong dev mode nhưng không hiển thị khi build

- Đảm bảo đường dẫn icon trong `main.ts` đúng cho production
- Kiểm tra `extraResource` trong `forge.config.ts` đã copy icon vào resources

### Icon trên taskbar vẫn là icon mặc định

- Đảm bảo `app.setAppUserModelId()` được gọi trước `app.on("ready")`
- Kiểm tra icon đã được embed vào .exe (mở Properties của file .exe)

## 📝 Lưu Ý Quan Trọng

1. **Icon trên taskbar và desktop** lấy từ file `.exe`, không phải từ icon của cửa sổ
2. **Cần rebuild** sau mỗi lần thay đổi icon
3. **Windows cache icon**, có thể cần refresh hoặc restart
4. **Chạy từ file .exe đã build**, không chạy từ `npm start` để thấy icon đúng
5. **File .ico** phải chứa nhiều kích thước để hiển thị tốt ở mọi nơi

## 🎯 Tóm Tắt Nhanh

1. ✅ Đặt file `.ico` vào `assets/`
2. ✅ Cấu hình trong `forge.config.ts` và `src/main.ts` (đã làm sẵn)
3. ✅ Chạy `npm run make` để rebuild
4. ✅ Xóa shortcut cũ, tạo shortcut mới từ file .exe mới
5. ✅ Refresh desktop nếu cần

## 📚 Tài Liệu Tham Khảo

- [Electron Forge Documentation](https://www.electronforge.io/)
- [Electron App Icons](https://www.electronjs.org/docs/latest/tutorial/application-distribution)
- [Windows Icon Format](https://en.wikipedia.org/wiki/ICO_(file_format))

---

**Lưu ý**: Sau khi thay đổi icon, luôn nhớ rebuild lại ứng dụng và tạo shortcut mới để thấy thay đổi!

