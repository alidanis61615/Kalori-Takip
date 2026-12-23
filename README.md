# Kalori Hesaplayıcı — Kalori ve Beslenme Takibi



> **Offline nutrition tracking | Flutter · Dart · SQLite**
>
> [Source code](https://github.com/alidanis61615/Kalori-Takip) · [Automated checks](https://github.com/alidanis61615/Kalori-Takip/actions) · [Developer profile](https://github.com/alidanis61615)

## Verified quality checks

[Successful GitHub Actions run](https://github.com/alidanis61615/Kalori-Takip/actions/runs/50492304724) — Flutter static analysis and automated tests passed in this recorded run. This is historical CI evidence, not a guarantee for every subsequent commit or a physical-device test.

[Latest CI results](https://github.com/alidanis61615/Kalori-Takip/actions)

## v1.4.0 geliştirme önizlemesi — Porsiyon hesaplayıcı

- Ana ekranın hesap makinesi simgesinden bağımsız etiket/porsiyon hesaplayıcı: enerji ve makrolar anlık hesaplanır.
- Virgüllü ondalık, negatif, sonsuz ve taşan sonuç kontrolleri; onay olmadan öğün kaydedilmez.
- Öğün düzenleyicisinde canlı porsiyon özeti, Türkçe arama ve eşzamanlı su kayıtlarında transaction.
- Bu dalın Android doğrulama çalışması sonuçlanana kadar aşağıdaki v1.3.0 APK ve ekranlar son doğrulanmış sürümdür. Yeni APK henüz yayımlanmadı.

## Yeni kaynak sürümü — Günlük kayıt deneyimi

- **Takvim:** Seçili tarihi takvimden doğrudan aç; gün değişimindeki eski veri yanıtları artık yok sayılır.
- **Kayıt arama:** Öğün ve besin adı filtrelerini birlikte kullan; günün toplamları değişmez.
- **Gün raporu:** Kayıtlı öğün, enerji, makrolar ve su özetini kendi isteğinle panoya kopyala. Eksik kayıtlar tüketim olmadığını göstermez; öneri veya tıbbi değerlendirme sunulmaz.
- **Favoriler:** Porsiyon ve öğün düzenleyicisinden onaylayarak ekle.
- **Öğün kopyalama:** Tüm kayıtları tek SQLite transaction içinde ekle; kısmi kaydetmeyi önle. Kopyalanan kayıtların günlük toplamlara dahil olduğu açıkça belirtilir.
- Seçili güne göre rapor tarihleri ve arayüz düzeni iyileştirildi.

SQLite şeması ve mevcut yedek formatı korunur. Bu, kaynak kodlu portföy sürümünün geliştirmesidir; ayrı AI Food Tracker APK'sının kaynak kodu değildir. v1.3.0 sürümünün aşağıdaki ekranları ve release APK’sı [Android doğrulama çalışmasında](https://github.com/alidanis61615/Kalori-Takip/actions/runs/50648357082) başarıyla doğrulanmıştır; ayrı AI Food Tracker APK ile karıştırılmamalıdır.

<!-- ANDROID_REFRESH_START -->
## Güncel Android ekranları — v1.3.0

Android API 35 emülatöründe çalışan yeni sürümden alınan gerçek ekranlar. Kayıtlar kurgusal demo verileridir. Release APK kurulmuş ve yeniden açıldıktan sonra kayıtların korunduğu doğrulanmıştır.

[Android doğrulama çalışması](https://github.com/alidanis61615/Kalori-Takip/actions/runs/50648357082) · [APK sürümü](https://github.com/alidanis61615/Kalori-Takip/releases/tag/v1.3.0) · [Doğrulama kaydı](docs/media/v1.3.0/verification.json)

| Gün özeti | Öğün kayıtları |
| --- | --- |
| <img src="docs/media/v1.3.0/kalori-gun-ozeti.png" alt="Gün özeti" width="250"> | <img src="docs/media/v1.3.0/kalori-ogunler.png" alt="Öğün kayıtları" width="250"> |

| Trendler | Haftalık grafik |
| --- | --- |
| <img src="docs/media/v1.3.0/kalori-trendler.png" alt="Trendler" width="250"> | <img src="docs/media/v1.3.0/kalori-grafik.png" alt="Haftalık grafik" width="250"> |

| Profil | Takvim |
| --- | --- |
| <img src="docs/media/v1.3.0/kalori-profil.png" alt="Profil" width="250"> | <img src="docs/media/v1.3.0/kalori-takvim.png" alt="Takvim" width="250"> |

| Besin arama | Günlük rapor |
| --- | --- |
| <img src="docs/media/v1.3.0/kalori-besin-arama.png" alt="Besin arama" width="250"> | <img src="docs/media/v1.3.0/kalori-gun-raporu.png" alt="Günlük rapor" width="250"> |

### APK yeniden açıldığında
<img src="docs/media/v1.3.0/reopened-release.png" alt="Release APK yeniden açıldığında" width="250">

Fiziksel cihaz testi yapılmamıştır.
<!-- ANDROID_REFRESH_END -->

## English overview

Kalori Takip is an offline Flutter nutrition tracker with SQLite, calorie and macro calculations, water tracking, trends and validated JSON backups. This repository documents the source-based version and distinguishes it from the separately reviewed APK. See below for setup, testing and individual contributions.

---

## Yeni sürümün APK incelemesi — 27 Ekim 2026

Paylaşılan **AI Food Tracker 1.0.7** Android paketi incelendi. Besin/porsiyon, fotoğrafla besin ekleme, öğün planlama, yapay zekâ koçu, sağlık raporları ve egzersiz modüllerine ait derlenmiş kod izleri bulundu. **[Teknik inceleme ve kaynak karşılaştırması](docs/APK_REVIEW_1.0.7.md)**.

Yeni APK'nın Flutter proje dosyaları henüz mevcut değil. Bu depodaki `lib/`, `test/`, `pubspec.yaml` kaynak kodlu Kalori Takip portföy sürümüne aittir; eski ekran görüntüleri ve test kayıtları 1.2.0 sürümünü belgeler. Bunları yeni APK ile eşleştirmek için yeni uygulamanın proje ZIP'i gerekir. 

## Önceki kaynak sürümü arşivi — Kalori Takip 1.2.0

Flutter ve Dart ile geliştirilen Android uygulaması; besin kayıtlarını, kişisel kalori ve makro hedeflerini, su tüketimini ve kilo değişimini tek yerde takip etmeyi kolaylaştırır. Veriler SQLite ile cihazda saklanır.



**[Güncel ekranlar](#güncel-android-ekranları--v130) · [Kurulum](#yerelde-çalıştırma) · [Teknik özet](docs/PORTFOLIO_OVERVIEW.md) · [Test rehberi](TESTING.md)**

## Önceki sürüm arşivi — uygulama ekranları

Android emülatöründe çalışan uygulamadan alınan gerçek arayüz görüntüleri. Gösterilen öğünler, hedefler ve geçmiş kayıtları **kurgusal demo verileridir**. Ekranlar yeniden çalıştırılabilen [Android test akışı](.github/workflows/android-demo.yml) ile oluşturulur.

| Gün özeti | Öğün kayıtları | Dönem analizi |
| --- | --- | --- |
| <img src="docs/media/kalori-gun-ozeti.png" alt="Kalori Takip: dört öğün ve 1480 kcal içeren gün özeti" width="230"> | <img src="docs/media/kalori-ogunler.png" alt="Kalori Takip: örnek kayıtlarla dolu öğün listesi" width="230"> | <img src="docs/media/kalori-trendler.png" alt="Kalori Takip: kaydedilmiş günlerle beslenme analizi" width="230"> |

| Haftalık grafik | Hedefler ve yedek |
| --- | --- |
| <img src="docs/media/kalori-grafik.png" alt="Kalori Takip: yedi güne ait dolu kalori grafiği" width="230"> | <img src="docs/media/kalori-profil.png" alt="Kalori Takip: kişisel hedefler ve veri yedekleme" width="230"> |

## Bu portföy sürümündeki katkım

Üniversitede ekip projesi olarak geliştirdiğimiz kalori hesaplayıcının bu deposu, aşağıdaki mobil portföy sürümünü içerir.

Besinlerin porsiyona göre kalori ve makro hesaplarını, SQLite kayıt akışını, su/kilo takibini ve hedef ekranlarını geliştirdim. Ekranları, form bileşenlerini ve veriyi yükleyen controller'ı ayrı dosyalarda düzenledim.

**Teknik kararım:** Verileri cihazda SQLite ile saklamak ve JSON yedeğinin tamamını mevcut kayıtları değiştirmeden önce doğrulamak. Geri yükleme sırasında bir hata olursa transaction önceki kayıtları korur.

**Çözdüğüm hata:** Sayısal alanlarda metin veya geçersiz tarih içeren bir yedeğin kayıtları bozma ihtimalini giderdim. Doğrulama ve gerçek SQLite rollback testleriyle bu davranışı kontrol ettim. Arayüz testleri form, su, filtre ve hedef akışlarını; Android testleri veri kalıcılığını denetler.

## Teknik incelemeye hızlı başlangıç

| İnceleme | Kaynak |
| --- | --- |
| Ekranlar ve form bileşenleri | [Sekmeler](lib/screens/tabs/) · [Formlar](lib/widgets/) · [Controller](lib/controllers/nutrition_controller.dart) |
| Besin hesapları, SQLite ve JSON yedek doğrulama | [Besin modeli](lib/models/food.dart) · [SQLite servisi](lib/services/store.dart) · [Yedek doğrulama](lib/services/backup_codec.dart) |
| Arayüzden bağımsız dönemsel analiz | [Trend hesapları](lib/nutrition_trends.dart) |
| Porsiyon ve makro hesaplarının doğrulanması | [Hesaplama testleri](test/food_calculation_test.dart) |
| Kayıt olmayan günler ve dönem özetleri | [Trend testleri](test/nutrition_trends_test.dart) |
| Geçersiz yedek ve veritabanı hata durumları | [Doğrulama](test/backup_codec_test.dart) · [SQLite geri yükleme](test/store_backup_test.dart) · [Arayüz akışları](test/home_widget_test.dart) |

Projenin tasarımını ve demo akışını tek sayfada incelemek için [teknik portföy özetine](docs/PORTFOLIO_OVERVIEW.md) bakabilirsiniz.

## Kısa Android demosu

[Çalışan uygulamanın kısa videosunu aç](docs/media/demo-android.mp4). Kayıt Android API 35 emülatöründe, örnek verilerle alınmıştır.  Fiziksel telefon kontrolü için [cihaz rehberini](docs/DEVICE_TEST.md) kullanabilirsiniz.

## Özellikler

| Alan | İşlevler |
| --- | --- |
| Gün özeti | Kalori, protein, karbonhidrat ve yağ hedefleri; kalan kalori ve tarih seçimi |
| Öğünler | Besin ekleme, düzenleme, onayla silme; öğüne göre filtreleme |
| Besin kataloğu | Örnek besinlerde arama, favoriler ve öğünleri yarına kopyalama |
| Su takibi | 100/250/500 ml ekleme, 100 ml geri alma, günlük hedef ve haftalık grafik |
| Trendler | 7/30/90 günlük beslenme özetleri, kalori grafiği ve kilo kayıtları |
| Raporlar | Günlük/haftalık özetler, makrolar ve hedefe yakın günler |
| Profil ve yedek | Hedefleri düzenleme; JSON yedeğini panoya kopyalama ve onayla geri yükleme |

## Hızlı demo

1. **Bugün** ekranında bir besin ekleyin; gram miktarına göre kalori ve makroların değişimini inceleyin.
2. **Su takibi** bölümünde 250 ml ekleyin ve hedef ilerlemesini kontrol edin.
3. **Trendler** ekranında dönem seçin; kalori, su ve kilo kayıtlarını inceleyin.
4. **Profil** ekranında günlük hedefleri düzenleyin ve JSON yedeğini alın.

## Teknik yapı

- **Arayüz:** Flutter Material 3; ayrı Bugün/Trendler/Raporlar/Profil sekmeleri, form bileşenleri ve `NutritionController` ile ekran durumu.
- **Modeller:** `Food`, `WeightRecord`; gram miktarına göre enerji ve makro hesapları.
- **Veri erişimi:** `Store` sınıfı ve SQLite; besin, su, hedef, favori ve kilo tabloları, veritabanı sürüm geçişleri.
- **Analiz:** `lib/nutrition_trends.dart` arayüz ve SQLite'tan bağımsızdır. Ortalamalara yalnızca kayıt bulunan günler katılır.
- **Yedekleme:** JSON biçim/sürüm, sayısal tür, takvim tarihi, öğün ve hedef kontrolleri; 5 MB boyut sınırı; tüm kontrollerden sonra transaction içinde geri yükleme.
- **Kontroller:** Besin, model, trend, yedek doğrulama ve gerçek SQLite geri yükleme testleri; GitHub Actions ile analiz, test ve APK üretimi.

## Yerelde çalıştırma

Flutter stable (Dart 3.12 veya üstü), Android araçları ve bir cihaz/emülatör gerekir. Android proje dosyaları ilk kurulumda üretilir.

```bash
git clone https://github.com/alidanis61615/Kalori-Takip.git
cd Kalori-Takip
flutter create --platforms=android --project-name kalori_hesaplayici .
rm -f test/widget_test.dart
flutter pub get
flutter run
```

Oluşturulan örnek `widget_test.dart`, uygulamanın `CalorieApp` sınıfını kullanmadığı için kaldırılır; depodaki proje testleri korunur. Windows PowerShell'de `Remove-Item test/widget_test.dart -ErrorAction SilentlyContinue` kullanılabilir.

## Analiz ve test

```bash
flutter analyze
flutter test
flutter build apk --debug
```


## Veri ve kapsam

Kayıtlar cihazda tutulur; bulut eşitleme veya kullanıcı hesabı bulunmaz. JSON geri yükleme mevcut kayıtların tamamını değiştirir ve onay ister. Uygulamayı kaldırmadan önce yedek alın.

Besin değerleri elle girilir; katalog örnek değerler içerir. Fotoğraftan otomatik besin analizi, barkod tarama ve Health Connect bu sürümde bulunmaz. Uygulama kişisel kayıt takibi içindir.

**İsimlendirme:** Proje portföyde Kalori Hesaplayıcı olarak yer alır; depo ve uygulama arayüzü Kalori Takip adını kullanır. Flutter proje kimliği `kalori_hesaplayici` olarak korunur.

**Geliştirici:** [Ali Danış](https://github.com/alidanis61615) · Mobil Teknolojileri mezunu, Yazılım Geliştirici

**İletişim:** [LinkedIn](https://www.linkedin.com/in/alidanis61615/) · [alidanis61615@gmail.com](mailto:alidanis61615@gmail.com)
