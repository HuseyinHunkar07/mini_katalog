# E-Commerce Mini Katalog Uygulaması

Bu proje, Flutter ile mobil uygulama geliştirme standartlarına uygun olarak tasarlanmış; dinamik listeleme, detay yönetimi ve işlevsel sepet mimarisine sahip bir **E-Ticaret Mini Katalog** uygulamasıdır.

## 📱 Proje Özellikleri & Yapısı
- **Clean Architecture Klasör Yapısı:** Proje, sektör standartlarına uygun olarak `models` ve `views` katmanlarına ayrılarak modüler, okunabilir ve sürdürülebilir bir mimariye kavuşturulmuştur.
- **Tam Uyumlu Veri Modelleme:** Senaryoya ait karmaşık JSON formatındaki veriler (`id`, `name`, `tagline`, `description`, `price`, `currency`, `image`, `specs`) Dart nesnelerine (`Urun` modeli) `factory Urun.fromJson` yapısıyla başarıyla dönüştürülmüştür.
- **Dinamik Listeleme & Detay:** Ürünler `GridView.builder` ile e-ticaret standartlarına uygun 2'li ızgara yapısında listelenir. `Navigator.push` mimarisiyle detay sayfasına güvenli veri taşınmaktadır.
- **Dinamik Teknik Özellikler (Specs):** Ürün detay sayfasında, her ürüne ait farklı uzunluk ve anahtarlardaki `specs` haritası döngüsel olarak dinamik bir şekilde listelenmektedir.
- **İşlevsel Sepet & Checkout Sistemi:** Uygulamada `StatefulWidget` state yönetimi kullanılarak dinamik bir sepet mimarisi kurulmuştur. Ürünler sepete eklenebilir, sağ üstteki sayaçlı sepet ikonundan sepet sayfasına gidilebilir, sepetteki ürünler silinebilir ve **Checkout** butonu ile sipariş tamamlanarak sepet sıfırlanabilir.
- **Modern UI & Güvenli Banner:** Kırık link senaryolarına karşı, uygulamanın görsel bütünlüğünü korumak adına modern, renk geçişli (Gradient) ve gölgeli yerel bir kampanya banner alanı tasarlanmıştır.

## 🛠️ Kullanılan Teknolojiler ve Sürüm Bilgisi
- **Flutter SDK Sürümü:** `3.22.x`
- **Dart SDK Sürümü:** `3.4.x`
- **Platform Uyumluluğu:** Android (Fiziksel Cihaz / Emülatör) & Chrome (Web)

## 📦 Kullanılan Yapılar ve Widget'lar
- `StatefulWidget`, `StatelessWidget`, `Scaffold`, `AppBar`
- `GridView.builder`, `ListView.builder`, `Card`, `GestureDetector`
- `LinearGradient`, `BoxShadow`, `ClipRRect`
- `Navigator` (Push / Pop Sayfa Yönetimi), `AlertDialog`, `SnackBar`

## 🚀 Çalıştırma Adımları

Uygulamayı yerel ortamınızda ayağa kaldırmak için aşağıdaki adımları sırasıyla uygulayınız:

1. **Projeyi Klonlayın:**
   ```bash
   git clone https://github.com/HuseyinHunkar07/mini_katalog.git

2. **Proje Dizinine Geçiş Yapın:**
   cd mini_katalog

3. **Gerekli Paketleri ve Bağımlılıkları Çekin:**
   flutter pub get

4. **Projeyi Çalıştırın:**
    Fiziksel bir Android cihaz veya emülatör bağlıysa:
    flutter run 

    Tarayıcı (Web) üzerinde test etmek isterseniz:
    flutter run -d chrome

🧪 **Birim Testleri (Unit/Widget Tests)**
    Projenin yeni klasör yapısına uyumlu duman testleri (Smoke Tests) başarıyla yazılmıştır. Testleri çalıştırmak için terminale şu komutu yazabilirsiniz:
    flutter test

    ---
