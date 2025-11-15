# GitHub'a Yükleme Rehberi

## ⚠️ ÖNEMLİ: Güvenlik Kontrolü

GitHub'a yüklemeden önce **google-services.json** dosyasının ignore edildiğinden emin olun!

### Kontrol:
```bash
# .gitignore dosyasında google-services.json olup olmadığını kontrol edin
cat .gitignore | grep google-services
```

Eğer dosya zaten commit edildiyse, Git'ten kaldırın:
```bash
git rm --cached android/app/google-services.json
```

## 📤 GitHub'a Yükleme Adımları

### 1. Git Repository Oluşturma

```bash
# Git repository'yi başlatın (eğer yoksa)
git init

# Tüm dosyaları ekleyin
git add .

# İlk commit
git commit -m "Initial commit: EduVox eğitim platformu"
```

### 2. GitHub'da Yeni Repository Oluşturma

1. GitHub.com'a gidin ve giriş yapın
2. Sağ üstteki "+" butonuna tıklayın
3. "New repository" seçin
4. Repository adı: `eduvox` (veya istediğiniz isim)
5. Açıklama: "EduVox - Kapsamlı Eğitim Platformu Mobil Uygulaması"
6. Public veya Private seçin
7. **README, .gitignore ve license eklemeyin** (zaten var)
8. "Create repository" butonuna tıklayın

### 3. Remote Repository'yi Bağlama

```bash
# GitHub'dan aldığınız URL'i kullanın
git remote add origin https://github.com/KULLANICI_ADI/eduvox.git

# Veya SSH kullanıyorsanız
git remote add origin git@github.com:KULLANICI_ADI/eduvox.git
```

### 4. Dosyaları Yükleme

```bash
# Main branch'e geçin
git branch -M main

# Dosyaları push edin
git push -u origin main
```

## ✅ Yükleme Sonrası Kontrol Listesi

- [ ] README.md dosyası görünüyor mu?
- [ ] LICENSE dosyası var mı?
- [ ] .gitignore dosyası doğru çalışıyor mu?
- [ ] google-services.json dosyası görünmüyor mu? (görünmemeli!)
- [ ] Tüm kaynak kodlar yüklendi mi?
- [ ] Proje yapısı düzgün görünüyor mu?

## 🔒 Güvenlik Notları

1. **google-services.json** dosyası asla GitHub'a yüklenmemeli
2. Firebase yapılandırması için kullanıcılar kendi dosyalarını eklemeli
3. README.md'de Firebase kurulum talimatları mevcut

## 📝 Repository Açıklaması (GitHub'da)

Şu açıklamayı kullanabilirsiniz:

```
Flutter ve Dart ile geliştirilmiş kapsamlı mobil eğitim platformu. Firebase backend entegrasyonu, kullanıcı yönetimi, video oynatıcı, quiz sistemi ve ilerleme takibi içerir.
```

## 🏷️ Topics/Etiketler (GitHub'da)

Repository'ye şu etiketleri ekleyebilirsiniz:
- `flutter`
- `dart`
- `firebase`
- `mobile-app`
- `education`
- `e-learning`
- `provider`
- `firestore`
- `android`
- `ios`

## 📸 Ekran Görüntüleri Ekleme

1. Uygulamadan ekran görüntüleri alın
2. `screenshots/` klasörü oluşturun
3. Görselleri ekleyin
4. README.md'deki "Ekran Görüntüleri" bölümünü güncelleyin

## 🚀 Sonraki Adımlar

1. GitHub Pages (opsiyonel)
2. GitHub Actions ile CI/CD
3. Release oluşturma
4. Wiki sayfaları (opsiyonel)

