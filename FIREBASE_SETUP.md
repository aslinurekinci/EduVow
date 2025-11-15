# Firebase Kurulum Rehberi

## 1. Firebase Console'da Proje Oluşturma

1. https://console.firebase.google.com/ adresine gidin
2. "Add project" (Proje Ekle) butonuna tıklayın
3. Proje adını girin (örn: "eduvox")
4. Google Analytics'i isteğe bağlı olarak etkinleştirin
5. "Create project" (Proje Oluştur) butonuna tıklayın

## 2. Android Uygulaması Ekleme

1. Firebase Console'da projenizi açın
2. Android ikonuna tıklayın
3. Android package name: `com.eduvox.eduvox` (pubspec.yaml'daki name ile eşleşmeli)
4. App nickname: "EduVox Android"
5. "Register app" butonuna tıklayın
6. `google-services.json` dosyasını indirin
7. Bu dosyayı `android/app/` klasörüne kopyalayın

## 3. iOS Uygulaması Ekleme (Opsiyonel)

1. Firebase Console'da iOS ikonuna tıklayın
2. iOS bundle ID: `com.eduvox.eduvox`
3. App nickname: "EduVox iOS"
4. "Register app" butonuna tıklayın
5. `GoogleService-Info.plist` dosyasını indirin
6. Bu dosyayı `ios/Runner/` klasörüne kopyalayın

## 4. Firebase Authentication Ayarları

1. Firebase Console'da "Authentication" menüsüne gidin
2. "Get started" butonuna tıklayın
3. "Sign-in method" sekmesine gidin
4. "Email/Password" metodunu etkinleştirin
5. "Enable" butonuna tıklayın ve kaydedin

## 5. Firestore Database Oluşturma

1. Firebase Console'da "Firestore Database" menüsüne gidin
2. "Create database" butonuna tıklayın
3. "Start in test mode" seçeneğini seçin (geliştirme için)
4. Location seçin (örn: europe-west1)
5. "Enable" butonuna tıklayın

## 6. Firestore Security Rules (Geliştirme için)

Firestore Console'da "Rules" sekmesine gidin ve şu kuralları ekleyin:

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users collection
    match /users/{userId} {
      allow read: if request.auth != null;
      allow write: if request.auth != null && request.auth.uid == userId;
    }
    
    // Categories collection
    match /categories/{categoryId} {
      allow read: if request.auth != null;
      allow write: if false; // Sadece admin tarafından yazılabilir
    }
    
    // Courses collection
    match /courses/{courseId} {
      allow read: if request.auth != null;
      allow write: if false; // Sadece admin tarafından yazılabilir
      
      // Lessons subcollection
      match /lessons/{lessonId} {
        allow read: if request.auth != null;
        allow write: if false;
      }
    }
    
    // Quizzes collection
    match /quizzes/{quizId} {
      allow read: if request.auth != null;
      allow write: if false;
    }
    
    // User progress collection
    match /userProgress/{progressId} {
      allow read: if request.auth != null && request.auth.uid == resource.data.userId;
      allow write: if request.auth != null && request.auth.uid == resource.data.userId;
    }
  }
}
```

## 7. Android Yapılandırması

`android/build.gradle` dosyasını kontrol edin ve şu satırları ekleyin:

```gradle
buildscript {
    dependencies {
        classpath 'com.google.gms:google-services:4.4.0'
    }
}
```

`android/app/build.gradle` dosyasının sonuna şunu ekleyin:

```gradle
apply plugin: 'com.google.gms.google-services'
```

## 8. Test Verileri Ekleme

Firestore'a test verileri eklemek için Firebase Console'u kullanabilirsiniz veya bir script yazabilirsiniz.

### Örnek Kategori Ekleme:
- Collection: `categories`
- Document ID: Otomatik
- Fields:
  - `id`: "cat1"
  - `name`: "Teknoloji"
  - `description`: "Teknoloji ile ilgili eğitimler"
  - `iconName`: "technology"
  - `courseCount`: 0
  - `createdAt`: Timestamp (şu anki zaman)

### Örnek Kurs Ekleme:
- Collection: `courses`
- Document ID: Otomatik
- Fields:
  - `id`: "course1"
  - `title`: "Flutter ile Mobil Uygulama Geliştirme"
  - `description`: "Flutter ile sıfırdan mobil uygulama geliştirmeyi öğrenin"
  - `categoryId`: "cat1"
  - `categoryName`: "Teknoloji"
  - `level`: "Başlangıç"
  - `totalLessons`: 10
  - `totalDuration`: 300
  - `rating`: 4.5
  - `ratingCount`: 10
  - `isFeatured`: true
  - `createdAt`: Timestamp
  - `tags`: ["flutter", "dart", "mobil"]

