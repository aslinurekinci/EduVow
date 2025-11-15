# Demo Verileri Ekleme Rehberi

## Yöntem 1: Dart Script ile (Önerilen)

1. Firebase yapılandırmasının tamamlandığından emin olun
2. Terminal'de şu komutu çalıştırın:

```bash
dart run scripts/add_demo_data.dart
```

**Not:** Bu script çalışmazsa, Firebase yapılandırmasını kontrol edin.

## Yöntem 2: Firebase Console'dan Manuel Ekleme

### 1. Kategoriler Ekleme

Firebase Console > Firestore Database > Add Collection > `categories`

**Web Geliştirme Kategorisi:**
```
Document ID: cat_web
Fields:
- id: "cat_web" (string)
- name: "Web Geliştirme" (string)
- description: "Modern web teknolojileri ile web uygulamaları geliştirin" (string)
- iconName: "technology" (string)
- courseCount: 3 (number)
- createdAt: [Timestamp - şu anki zaman]
```

**Blockchain Kategorisi:**
```
Document ID: cat_blockchain
Fields:
- id: "cat_blockchain" (string)
- name: "Blockchain" (string)
- description: "Blockchain teknolojisi ve kripto para dünyası" (string)
- iconName: "technology" (string)
- courseCount: 2 (number)
- createdAt: [Timestamp]
```

**Mobil Uygulama Kategorisi:**
```
Document ID: cat_mobil
Fields:
- id: "cat_mobil" (string)
- name: "Mobil Uygulama" (string)
- description: "iOS ve Android için mobil uygulama geliştirme" (string)
- iconName: "technology" (string)
- courseCount: 3 (number)
- createdAt: [Timestamp]
```

**Teknoloji Kategorisi:**
```
Document ID: cat_tech
Fields:
- id: "cat_tech" (string)
- name: "Teknoloji" (string)
- description: "Genel teknoloji ve yazılım geliştirme" (string)
- iconName: "technology" (string)
- courseCount: 2 (number)
- createdAt: [Timestamp]
```

### 2. Eğitimler Ekleme

Firebase Console > Firestore Database > Add Collection > `courses`

#### Web Geliştirme Eğitimleri

**React ile Modern Web Geliştirme:**
```
Document ID: course_web_react
Fields:
- id: "course_web_react" (string)
- title: "React ile Modern Web Geliştirme" (string)
- description: "React kütüphanesi ile modern, interaktif web uygulamaları geliştirmeyi öğrenin. Component yapısı, state yönetimi, hooks ve routing konularını kapsar." (string)
- categoryId: "cat_web" (string)
- categoryName: "Web Geliştirme" (string)
- level: "Başlangıç" (string)
- totalLessons: 12 (number)
- totalDuration: 480 (number)
- rating: 4.8 (number)
- ratingCount: 245 (number)
- isFeatured: true (boolean)
- createdAt: [Timestamp]
- tags: ["react", "javascript", "web", "frontend"] (array)
```

**Node.js ile Backend Geliştirme:**
```
Document ID: course_web_node
Fields:
- id: "course_web_node" (string)
- title: "Node.js ile Backend Geliştirme" (string)
- description: "Node.js ve Express.js kullanarak RESTful API'ler ve sunucu tarafı uygulamalar geliştirin." (string)
- categoryId: "cat_web" (string)
- categoryName: "Web Geliştirme" (string)
- level: "Orta" (string)
- totalLessons: 15 (number)
- totalDuration: 600 (number)
- rating: 4.6 (number)
- ratingCount: 189 (number)
- isFeatured: false (boolean)
- createdAt: [Timestamp]
- tags: ["nodejs", "backend", "api", "express"] (array)
```

**Full Stack Web Geliştirme:**
```
Document ID: course_web_fullstack
Fields:
- id: "course_web_fullstack" (string)
- title: "Full Stack Web Geliştirme" (string)
- description: "Frontend ve backend teknolojilerini birleştirerek tam kapsamlı web uygulamaları geliştirin." (string)
- categoryId: "cat_web" (string)
- categoryName: "Web Geliştirme" (string)
- level: "İleri" (string)
- totalLessons: 20 (number)
- totalDuration: 900 (number)
- rating: 4.9 (number)
- ratingCount: 312 (number)
- isFeatured: true (boolean)
- createdAt: [Timestamp]
- tags: ["fullstack", "web", "mern", "javascript"] (array)
```

#### Blockchain Eğitimleri

**Blockchain Temelleri:**
```
Document ID: course_blockchain_basics
Fields:
- id: "course_blockchain_basics" (string)
- title: "Blockchain Temelleri" (string)
- description: "Blockchain teknolojisinin temellerini öğrenin. Merkezi olmayan sistemler, kriptografi ve konsensüs mekanizmaları." (string)
- categoryId: "cat_blockchain" (string)
- categoryName: "Blockchain" (string)
- level: "Başlangıç" (string)
- totalLessons: 10 (number)
- totalDuration: 400 (number)
- rating: 4.7 (number)
- ratingCount: 156 (number)
- isFeatured: true (boolean)
- createdAt: [Timestamp]
- tags: ["blockchain", "kripto", "temel", "teknoloji"] (array)
```

**Akıllı Kontrat Geliştirme:**
```
Document ID: course_blockchain_smart
Fields:
- id: "course_blockchain_smart" (string)
- title: "Akıllı Kontrat Geliştirme" (string)
- description: "Solidity ile Ethereum akıllı kontratları geliştirmeyi öğrenin. DeFi ve NFT projeleri için gerekli bilgiler." (string)
- categoryId: "cat_blockchain" (string)
- categoryName: "Blockchain" (string)
- level: "Orta" (string)
- totalLessons: 14 (number)
- totalDuration: 560 (number)
- rating: 4.8 (number)
- ratingCount: 203 (number)
- isFeatured: false (boolean)
- createdAt: [Timestamp]
- tags: ["solidity", "ethereum", "smart-contract", "defi"] (array)
```

#### Mobil Uygulama Eğitimleri

**Flutter ile Mobil Uygulama Geliştirme:**
```
Document ID: course_mobil_flutter
Fields:
- id: "course_mobil_flutter" (string)
- title: "Flutter ile Mobil Uygulama Geliştirme" (string)
- description: "Flutter framework'ü ile iOS ve Android için tek kod tabanından mobil uygulamalar geliştirin." (string)
- categoryId: "cat_mobil" (string)
- categoryName: "Mobil Uygulama" (string)
- level: "Başlangıç" (string)
- totalLessons: 18 (number)
- totalDuration: 720 (number)
- rating: 4.9 (number)
- ratingCount: 456 (number)
- isFeatured: true (boolean)
- createdAt: [Timestamp]
- tags: ["flutter", "dart", "mobil", "cross-platform"] (array)
```

**React Native ile Mobil Geliştirme:**
```
Document ID: course_mobil_react_native
Fields:
- id: "course_mobil_react_native" (string)
- title: "React Native ile Mobil Geliştirme" (string)
- description: "React Native kullanarak native performanslı mobil uygulamalar geliştirin." (string)
- categoryId: "cat_mobil" (string)
- categoryName: "Mobil Uygulama" (string)
- level: "Orta" (string)
- totalLessons: 16 (number)
- totalDuration: 640 (number)
- rating: 4.6 (number)
- ratingCount: 278 (number)
- isFeatured: false (boolean)
- createdAt: [Timestamp]
- tags: ["react-native", "javascript", "mobil", "ios", "android"] (array)
```

**Swift ile iOS Geliştirme:**
```
Document ID: course_mobil_swift
Fields:
- id: "course_mobil_swift" (string)
- title: "Swift ile iOS Geliştirme" (string)
- description: "Swift programlama dili ile iOS uygulamaları geliştirmeyi öğrenin. UIKit ve SwiftUI kullanımı." (string)
- categoryId: "cat_mobil" (string)
- categoryName: "Mobil Uygulama" (string)
- level: "Orta" (string)
- totalLessons: 17 (number)
- totalDuration: 680 (number)
- rating: 4.7 (number)
- ratingCount: 189 (number)
- isFeatured: false (boolean)
- createdAt: [Timestamp]
- tags: ["swift", "ios", "apple", "mobile"] (array)
```

#### Teknoloji Eğitimleri

**Python ile Programlamaya Giriş:**
```
Document ID: course_tech_python
Fields:
- id: "course_tech_python" (string)
- title: "Python ile Programlamaya Giriş" (string)
- description: "Python programlama dilinin temellerini öğrenin. Veri yapıları, algoritmalar ve proje geliştirme." (string)
- categoryId: "cat_tech" (string)
- categoryName: "Teknoloji" (string)
- level: "Başlangıç" (string)
- totalLessons: 15 (number)
- totalDuration: 600 (number)
- rating: 4.8 (number)
- ratingCount: 523 (number)
- isFeatured: true (boolean)
- createdAt: [Timestamp]
- tags: ["python", "programlama", "temel", "yazılım"] (array)
```

**Yapay Zeka ve Makine Öğrenmesi:**
```
Document ID: course_tech_ai
Fields:
- id: "course_tech_ai" (string)
- title: "Yapay Zeka ve Makine Öğrenmesi" (string)
- description: "Yapay zeka ve makine öğrenmesi temellerini öğrenin. TensorFlow ve PyTorch kullanımı." (string)
- categoryId: "cat_tech" (string)
- categoryName: "Teknoloji" (string)
- level: "İleri" (string)
- totalLessons: 22 (number)
- totalDuration: 1100 (number)
- rating: 4.9 (number)
- ratingCount: 367 (number)
- isFeatured: true (boolean)
- createdAt: [Timestamp]
- tags: ["ai", "machine-learning", "python", "tensorflow"] (array)
```

### 3. Dersler Ekleme (Örnek: React Kursu)

Firebase Console > Firestore Database > `courses` > `course_web_react` > Add Collection > `lessons`

**Ders 1:**
```
Document ID: lesson_react_1
Fields:
- id: "lesson_react_1" (string)
- courseId: "course_web_react" (string)
- title: "React'e Giriş ve Kurulum" (string)
- description: "React nedir, neden kullanılır ve nasıl kurulur?" (string)
- type: "video" (string)
- order: 1 (number)
- videoUrl: "https://example.com/videos/react-intro.mp4" (string)
- duration: 25 (number)
- isFree: true (boolean)
- createdAt: [Timestamp]
```

**Ders 2:**
```
Document ID: lesson_react_2
Fields:
- id: "lesson_react_2" (string)
- courseId: "course_web_react" (string)
- title: "JSX ve Component Yapısı" (string)
- description: "JSX syntax ve React component yapısını öğrenin." (string)
- type: "video" (string)
- order: 2 (number)
- videoUrl: "https://example.com/videos/react-jsx.mp4" (string)
- duration: 30 (number)
- isFree: true (boolean)
- createdAt: [Timestamp]
```

## Önemli Notlar

1. **Timestamp:** Firebase Console'da Timestamp alanı için "Timestamp" tipini seçin ve şu anki zamanı seçin
2. **Array:** Tags alanı için "Array" tipini seçin ve her bir tag'i ayrı ayrı ekleyin
3. **Boolean:** isFeatured ve isFree alanları için "Boolean" tipini seçin
4. **Video URL'leri:** Demo için örnek URL'ler kullanıldı, gerçek video URL'lerinizi ekleyin

## Hızlı Test

Verileri ekledikten sonra uygulamayı yeniden başlatın ve:
- Ana sayfada kategoriler görünmeli
- Öne çıkan eğitimler görünmeli
- Kategoriler sayfasında tüm kategoriler listelenmeli
- Eğitimler sayfasında tüm eğitimler görünmeli

