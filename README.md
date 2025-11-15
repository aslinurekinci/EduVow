# 📱 EduVox - Eğitim Platformu Mobil Uygulaması

<div align="center">

![Flutter](https://img.shields.io/badge/Flutter-3.9.2-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.9.2-0175C2?logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-FFCA28?logo=firebase&logoColor=black)
![License](https://img.shields.io/badge/License-MIT-green)

**Teknoloji odaklı eğitimler sunan kapsamlı mobil eğitim platformu**

[Özellikler](#-özellikler) • [Kurulum](#-kurulum) • [Teknolojiler](#-teknolojiler) • [Ekran Görüntüleri](#-ekran-görüntüleri) • [Katkıda Bulunma](#-katkıda-bulunma)

</div>

---

## 📖 Hakkında

EduVox, Flutter ve Dart kullanılarak geliştirilmiş, teknoloji odaklı eğitimler sunan kapsamlı bir mobil eğitim platformudur. Firebase backend entegrasyonu ile tam fonksiyonel bir eğitim yönetim sistemi sunar.

### 🎯 Proje Amacı

Modern eğitim ihtiyaçlarını karşılamak için tasarlanmış, kullanıcı dostu arayüzü ve güçlü backend altyapısı ile eğitim içeriklerini kolayca erişilebilir hale getiren bir platform.

---

## ✨ Özellikler

### 🔐 Kullanıcı Yönetimi
- ✅ Email/Şifre ile kayıt ve giriş
- ✅ Şifre sıfırlama
- ✅ Kullanıcı profil yönetimi
- ✅ Otomatik oturum yönetimi

### 📚 Eğitim Sistemi
- ✅ Kategorize edilmiş eğitim içerikleri
- ✅ Eğitim detay sayfaları
- ✅ Öne çıkan eğitimler
- ✅ Arama ve filtreleme özellikleri

### 🎥 Video Oynatıcı
- ✅ Chewie entegrasyonlu video oynatıcı
- ✅ Fullscreen desteği
- ✅ Video kontrolleri
- ✅ İlerleme kaydı

### 📝 Quiz Sistemi
- ✅ Interaktif quiz soruları
- ✅ Anlık geri bildirim
- ✅ Quiz sonuç ekranı
- ✅ Puan hesaplama

### 📊 İlerleme Takibi
- ✅ Kullanıcı ilerleme kayıtları
- ✅ Tamamlanan eğitimler
- ✅ İlerleme yüzdesi
- ✅ Kategori bazlı istatistikler

### 🎨 UI/UX
- ✅ Modern Material Design 3
- ✅ Kırmızı-beyaz renk teması
- ✅ Responsive tasarım
- ✅ Smooth animasyonlar
- ✅ Loading states ve error handling

---

## 🛠️ Teknolojiler

### Frontend
- **Flutter** 3.9.2
- **Dart** 3.9.2
- **Provider** - State Management
- **Material Design 3**

### Backend
- **Firebase Authentication** - Kullanıcı yönetimi
- **Cloud Firestore** - Veritabanı
- **Firebase Storage** - Dosya depolama

### Önemli Paketler
- `provider` - State management
- `firebase_core`, `firebase_auth`, `cloud_firestore` - Firebase entegrasyonu
- `video_player`, `chewie` - Video oynatma
- `cached_network_image` - Görsel önbellekleme
- `carousel_slider` - Carousel widget
- `shared_preferences` - Lokal depolama

---

## 📋 Gereksinimler

- Flutter SDK 3.9.2 veya üzeri
- Dart 3.9.2 veya üzeri
- Android Studio / VS Code (Flutter eklentileri ile)
- Firebase hesabı (ücretsiz)
- Android SDK (Android geliştirme için)
- Xcode (iOS geliştirme için - sadece macOS)

---

## 🚀 Kurulum

### 1. Projeyi Klonlayın

```bash
git clone https://github.com/kullaniciadi/eduvox.git
cd eduvox
```

### 2. Bağımlılıkları Yükleyin

```bash
flutter pub get
```

### 3. Firebase Yapılandırması

**ÖNEMLİ:** Firebase yapılandırması olmadan uygulama çalışmayacaktır!

1. [Firebase Console](https://console.firebase.google.com/)'da yeni bir proje oluşturun
2. Android uygulaması ekleyin (package name: `com.eduvox.eduvox`)
3. `google-services.json` dosyasını indirin
4. Dosyayı `android/app/` klasörüne kopyalayın
5. Firebase Console'da **Authentication** ve **Firestore Database**'i etkinleştirin

Detaylı kurulum için: [FIREBASE_SETUP.md](FIREBASE_SETUP.md)

### 4. Android Yapılandırması

`android/build.gradle.kts` dosyasına Google Services classpath eklenmiş olmalı:

```kotlin
buildscript {
    dependencies {
        classpath("com.google.gms:google-services:4.4.0")
    }
}
```

`android/app/build.gradle.kts` dosyasına plugin eklenmiş olmalı:

```kotlin
plugins {
    id("com.google.gms.google-services")
}
```

### 5. Uygulamayı Çalıştırın

```bash
# Cihaz listesini görüntüleyin
flutter devices

# Uygulamayı çalıştırın
flutter run
```

---

## 📱 Demo Verileri

Uygulama ilk açıldığında otomatik olarak demo veriler eklenir. Manuel olarak eklemek için:

1. Uygulamayı açın ve giriş yapın
2. Profil sekmesine gidin
3. "Demo Verileri Yenile" butonuna tıklayın

Veya Firebase Console'dan manuel olarak ekleyebilirsiniz: [FIREBASE_DEMO_DATA.md](FIREBASE_DEMO_DATA.md)

---

## 📁 Proje Yapısı

```
lib/
├── main.dart                 # Uygulama giriş noktası
├── models/                   # Veri modelleri
│   ├── user_model.dart
│   ├── category_model.dart
│   ├── course_model.dart
│   ├── lesson_model.dart
│   ├── quiz_model.dart
│   └── progress_model.dart
├── screens/                  # Ekranlar
│   ├── auth/                # Authentication ekranları
│   ├── home/                # Ana sayfa
│   ├── categories/          # Kategoriler
│   ├── courses/             # Eğitimler
│   ├── learning/            # Ders ekranları
│   ├── quiz/                # Quiz ekranları
│   ├── progress/            # İlerleme takibi
│   ├── profile/             # Profil
│   └── search/              # Arama
├── widgets/                  # Yeniden kullanılabilir widget'lar
│   ├── common/              # Ortak widget'lar
│   ├── course/              # Eğitim widget'ları
│   ├── home/                # Ana sayfa widget'ları
│   ├── learning/            # Öğrenme widget'ları
│   └── quiz/                # Quiz widget'ları
├── services/                 # Backend servisleri
│   ├── firebase_service.dart
│   ├── auth_service.dart
│   ├── course_service.dart
│   ├── progress_service.dart
│   ├── search_service.dart
│   └── demo_data_service.dart
├── providers/               # State management
│   ├── auth_provider.dart
│   ├── course_provider.dart
│   └── progress_provider.dart
├── utils/                   # Yardımcı fonksiyonlar
│   ├── constants.dart
│   ├── theme.dart
│   ├── helpers.dart
│   └── demo_data.dart
└── routes/                   # Route yönetimi
    └── app_router.dart
```

---

## 🎨 Ekran Görüntüleri

> **Not:** Ekran görüntüleri eklenecek

- Ana Sayfa
- Eğitim Listesi
- Eğitim Detay
- Video Oynatıcı
- Quiz Ekranı
- Profil

---

## 🔧 Geliştirme

### Yeni Özellik Ekleme

1. Feature branch oluşturun: `git checkout -b feature/yeni-ozellik`
2. Değişikliklerinizi yapın
3. Commit edin: `git commit -m 'Yeni özellik eklendi'`
4. Branch'i push edin: `git push origin feature/yeni-ozellik`
5. Pull Request oluşturun

### Kod Stili

Proje Flutter lint kurallarını kullanır. Kodunuzu kontrol etmek için:

```bash
flutter analyze
```

---

## 📝 Lisans

Bu proje MIT lisansı altında lisanslanmıştır. Detaylar için [LICENSE](LICENSE) dosyasına bakın.

---

## 👤 Geliştirici

**EduVox Development Team**

- GitHub: [@kullaniciadi](https://github.com/kullaniciadi)

---

## 🙏 Teşekkürler

- [Flutter](https://flutter.dev/) - Harika bir framework
- [Firebase](https://firebase.google.com/) - Güçlü backend altyapısı
- [Unsplash](https://unsplash.com/) - Demo görseller için

---

## 📞 İletişim

Sorularınız veya önerileriniz için issue açabilirsiniz.

---

<div align="center">

**⭐ Bu projeyi beğendiyseniz yıldız vermeyi unutmayın! ⭐**

Made with ❤️ using Flutter

</div>
