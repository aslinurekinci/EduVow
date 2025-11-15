# Emülatör Sorun Giderme

## Emülatör Yanıt Vermiyorsa

### 1. Emülatörü Kapatın
- Android Studio'da emülatör penceresini kapatın
- Task Manager'dan tüm emülatör process'lerini sonlandırın

### 2. ADB'yi Yeniden Başlatın
```bash
# Android SDK path'inizi bulun (genellikle C:\Users\KullanıcıAdı\AppData\Local\Android\Sdk)
# PowerShell'de:
cd C:\Users\KullanıcıAdı\AppData\Local\Android\Sdk\platform-tools
.\adb kill-server
.\adb start-server
```

### 3. Emülatörü Yeniden Başlatın
- Android Studio > Tools > Device Manager
- Emülatörü seçin ve "Start" butonuna tıklayın
- VEYA Flutter komutuyla:
```bash
flutter emulators --launch Pixel_4a
```

### 4. Alternatif: Fiziksel Cihaz Kullanın
- USB Debugging'i açın
- USB ile telefonu bilgisayara bağlayın
- `flutter devices` ile cihazı görün
- `flutter run` ile çalıştırın

### 5. Windows'ta Test Edin
Mobil uygulama Windows'ta da çalışır:
```bash
flutter run -d windows
```

## Hızlı Çözüm
Eğer emülatör sorunluysa, şimdilik Windows'ta test edebilirsiniz. Tüm özellikler Windows'ta da çalışır.

