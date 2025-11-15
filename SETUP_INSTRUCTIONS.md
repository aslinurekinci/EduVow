# EduVox Projesi Kurulum Talimatları

## Gereksinimler

1. **Flutter SDK** (3.9.2 veya üzeri)
   - Kurulum: https://docs.flutter.dev/get-started/install
   - Kontrol: `flutter doctor`

2. **Android Studio** veya **VS Code** (Flutter eklentileri ile)
3. **Firebase Hesabı** (ücretsiz)
4. **Git** (opsiyonel)

## Kurulum Adımları

### 1. Projeyi İndirin ve Bağımlılıkları Yükleyin

```bash
# Proje zaten mevcut, sadece bağımlılıkları yükleyin
flutter pub get
```

### 2. Firebase Yapılandırması

**ÖNEMLİ:** Firebase yapılandırması olmadan uygulama çalışmayacaktır!

1. `FIREBASE_SETUP.md` dosyasındaki adımları takip edin
2. `google-services.json` dosyasını `android/app/` klasörüne kopyalayın
3. Firebase Console'da Authentication ve Firestore'u etkinleştirin

### 3. Android Yapılandırması

`android/app/build.gradle` dosyasını açın ve şu satırları kontrol edin:

```gradle
android {
    defaultConfig {
        applicationId "com.eduvox.eduvox"
        minSdkVersion 21
        targetSdkVersion 33
    }
}
```

`android/build.gradle` dosyasına ekleyin:

```gradle
buildscript {
    dependencies {
        classpath 'com.google.gms:google-services:4.4.0'
    }
}
```

`android/app/build.gradle` dosyasının sonuna ekleyin:

```gradle
apply plugin: 'com.google.gms.google-services'
```

### 4. Uygulamayı Çalıştırma

```bash
# Cihaz/Emülatör listesini görüntüleyin
flutter devices

# Uygulamayı çalıştırın
flutter run
```

## Test Verileri Ekleme

Uygulamanın çalışması için Firestore'a test verileri eklemeniz gerekiyor:

### 1. Kategoriler Ekleme

Firebase Console > Firestore Database > Add Collection > `categories`

**Örnek Kategori:**
```
id: "cat1"
name: "Teknoloji"
description: "Teknoloji ile ilgili eğitimler"
iconName: "technology"
courseCount: 0
createdAt: [Timestamp - şu anki zaman]
```

### 2. Kurslar Ekleme

Firebase Console > Firestore Database > Add Collection > `courses`

**Örnek Kurs:**
```
id: "course1"
title: "Flutter ile Mobil Uygulama Geliştirme"
description: "Flutter ile sıfırdan mobil uygulama geliştirmeyi öğrenin"
categoryId: "cat1"
categoryName: "Teknoloji"
imageUrl: "https://example.com/image.jpg" (opsiyonel)
level: "Başlangıç"
totalLessons: 10
totalDuration: 300
rating: 4.5
ratingCount: 10
isFeatured: true
createdAt: [Timestamp]
updatedAt: [Timestamp] (opsiyonel)
tags: ["flutter", "dart", "mobil"]
```

### 3. Dersler Ekleme

Firebase Console > Firestore Database > `courses` > [kurs_id] > Add Collection > `lessons`

**Örnek Ders:**
```
id: "lesson1"
courseId: "course1"
title: "Flutter'a Giriş"
description: "Flutter nedir ve nasıl kullanılır"
type: "video" (veya "text", "quiz")
order: 1
videoUrl: "https://example.com/video.mp4" (video için)
content: "Ders içeriği..." (text için)
duration: 30
isFree: true
createdAt: [Timestamp]
```

### 4. Quiz Ekleme (Opsiyonel)

Firebase Console > Firestore Database > Add Collection > `quizzes`

**Örnek Quiz:**
```
id: "quiz1"
lessonId: "lesson1"
courseId: "course1"
title: "Flutter Temel Bilgiler Quiz"
description: "Flutter hakkında temel bilgileri test edin"
passingScore: 70
createdAt: [Timestamp]
questions: [
  {
    id: "q1",
    question: "Flutter hangi dil ile yazılmıştır?",
    options: ["Dart", "Java", "Kotlin", "Swift"],
    correctAnswerIndex: 0,
    explanation: "Flutter Dart dili ile yazılmıştır"
  }
]
```

## İlk Kullanıcı Oluşturma

1. Uygulamayı çalıştırın
2. "Kayıt Ol" ekranından yeni bir hesap oluşturun
3. Email ve şifre ile giriş yapın

## Sorun Giderme

### Firebase Bağlantı Hatası

- `google-services.json` dosyasının doğru yerde olduğundan emin olun
- Firebase Console'da Authentication ve Firestore'un etkin olduğunu kontrol edin
- Internet bağlantınızı kontrol edin

### Build Hatası

```bash
# Temizlik yapın
flutter clean
flutter pub get

# Tekrar deneyin
flutter run
```

### Firestore Rules Hatası

Firebase Console > Firestore Database > Rules sekmesinde kuralların doğru olduğundan emin olun.

## Önemli Notlar

1. **Geliştirme Modu:** Firestore rules test modunda (herkese açık) - Production'da değiştirin!
2. **Test Verileri:** Gerçek uygulamada admin paneli ile veri eklenmeli
3. **Video URL'leri:** Gerçek video URL'leri veya Firebase Storage kullanın
4. **Görsel URL'leri:** Gerçek görsel URL'leri veya Firebase Storage kullanın

## Sonraki Adımlar

1. ✅ Firebase yapılandırmasını tamamlayın
2. ✅ Test verilerini ekleyin
3. ✅ Uygulamayı test edin
4. ⏭️ Admin paneli ekleyin (veri yönetimi için)
5. ⏭️ Firebase Storage entegrasyonu (video ve görseller için)
6. ⏭️ Production Firestore rules yazın
7. ⏭️ App Store ve Google Play'e yükleyin

