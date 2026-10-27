# AI Food Tracker 1.0.7 — APK incelemesi

**Tarih:** 27 Ekim 2026. **Yöntem:** Sağlanan APK'nın statik incelenmesi; cihazda çalıştırma testi yapılmadı.

## Paket bilgileri

| Alan | Doğrulanan değer |
| --- | --- |
| Yüklenen dosya | app-release (10).apk |
| Uygulama adı | AI Food Tracker |
| Paket kimliği | `com.aifoodtrackercoachapp` |
| Sürüm adı / kodu | `1.0.7` / `8` |
| Dosya boyutu | 84.344.056 bayt (80,44 MiB) |
| minSdk / targetSdk / compileSdk | 26 / 36 / 36 |
| Asgari Android sürümü | Android 8.0 |
| Mimariler | arm64-v8a, armeabi-v7a, x86_64 |
| ZIP kayıtları | 741 |
| ZIP CRC kontrolü | Hata bulunmadı |
| Derleme | Flutter; AOT derlenmiş libapp.so |
| Düzenlenebilir Dart kaynakları | APK içinde bulunmadı |
| İmza sertifikası konusu | C=US,O=Android,CN=Android Debug |

SHA-256:

```text
1b883695466404b6094ecb73613a5b75034957bf0196ebeb070e204c83ee21e9
```

APK v2 imza bloğu ve sertifika bilgileri okundu; imzanın kriptografik doğrulaması yapılmadı. Paket debug sertifikası içeriyor.

## Derlenmiş koddaki modül izleri

ARM 64 bit libapp.so içinde 153 adet `package:testapp/…dart` yolu bulundu. Bunların 33'ü screens klasörüne ait. Aşağıdaki adlar modül izleridir; düzenlenebilir dosya içerikleri değildir ve özelliklerin çalıştığını tek başına kanıtlamaz.

| Alan | Örnek modül adları |
| --- | --- |
| Besin ve porsiyon | food_entry_screen.dart, food_picker_screen.dart, food_amount_review_screen.dart |
| Fotoğrafla besin ekleme | camera_food_add_screen.dart, food_photo_analyzer.dart |
| Öğün, tarif, alışveriş | meal_planner_screen.dart, recipe_editor_screen.dart, shopping_list_screen.dart |
| Yapay zekâ koçu | ai_coach_screen.dart, ai_chat_service.dart, ai_health_coach_service.dart |
| Sağlık ve ilerleme | health_hub_screen.dart, health_reports_dashboard.dart, progress_screen.dart |
| Sağlık bağlantıları | health_connect_service.dart, samsung_health_service.dart |
| Egzersiz ve harita | workout_history_screen.dart, workout_records_screen.dart, workout_summary_map.dart |
| Hesap, eşitleme, yedek | login_screen.dart, data_sync_screen.dart, data_backup_screen.dart |
| Kişiselleştirme | theme_settings_screen.dart, notification_settings_screen.dart, home_widget_settings_screen.dart |

Manifestte 45 uses-permission kaydı bulunuyor; kamera, mikrofon, konum, bildirim, aktivite ve çeşitli sağlık verilerini okuma izinleri bunlar arasında. Bu izinlerin cihazda verildiği veya özelliklerin bağlı servislerle çalıştığı doğrulanmadı.

## Mevcut GitHub kaynaklarıyla karşılaştırma

| Alan | Depodaki kaynaklar | Sağlanan APK |
| --- | --- | --- |
| Proje kimliği | kalori_hesaplayici | Derlenmiş yollarda testapp |
| Ürün adı | Kalori Takip | AI Food Tracker |
| Sürüm | 1.2.0+3 | 1.0.7+8 |
| Kaynak dosyaları | lib/, test/, pubspec.yaml mevcut | Düzenlenebilir Dart ve pubspec.yaml bulunmadı |
| İnceleme sınırı | Kaynak kodu ve önceki test kayıtları | Statik APK bilgileri |

Bu APK mevcut kaynaklardan üretilen uygulamadan farklı bir paket kimliği kullanıyor. Eski kurulumun üzerine güncelleme, veri aktarımı ve JSON yedek uyumluluğu doğrulanmadı.

## Kaynak güncellemesinin kalan adımı

Yeni APK'yı üreten **Flutter proje klasörünün ZIP'i** gerekir: lib/, assets/, android/, pubspec.yaml, varsa pubspec.lock ve test/. APK tek başına bu dosyaların yerine geçmez.

Bu nedenle mevcut çalışan kaynak kodları silinmedi veya yeni APK'yı üretiyormuş gibi değiştirilmedi. Önceki sürümün ekran görüntüleri ve test sonuçları yeni APK'nın doğrulaması olarak sunulmaz. GitHub Releases'teki yeni APK taslağında dosya yükleme işlemi henüz tamamlanmadı.
