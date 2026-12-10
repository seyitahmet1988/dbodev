# Şüpheli İşlem ve Sahtekarlık Tespit Sistemi

## 1. Grup Bilgileri

| Rol | Ad Soyad | Numara | Bölüm | Görev |
|---|---|---|---|---|
| Üye 1 | [DOLDURULACAK] | [DOLDURULACAK] | [DOLDURULACAK] | Veritabanı tasarımı |
| Üye 2 | [DOLDURULACAK] | [DOLDURULACAK] | [DOLDURULACAK] | SQL nesneleri |
| Üye 3 | [DOLDURULACAK] | [DOLDURULACAK] | [DOLDURULACAK] | Arayüz ve sunum |

## 2. Proje Amacı

Banka/kart işlemlerini, kullanıcı hesaplarını, kartları, satıcıları ve lokasyonları birlikte yöneterek yüksek tutar, yüksek lokasyon riski ve kısa sürede yoğun işlem gibi kurallarla sahtekarlık ihtimalini tespit etmek.

## 3. Sistem Modülleri

- Kullanıcı ve hesap yönetimi
- Kart ve satıcı yönetimi
- İşlem ekleme ve listeleme
- Alarm üretme ve inceleme
- Kullanıcı risk raporu
- Şüpheli işlem raporu
- İşlem ve alarm değişiklik audit kayıtları

## 4. Veri Tabanı Nesneleri

### Tablolar

users, accounts, cards, merchant_categories, merchants, locations, risk_rules, transactions, fraud_alerts, alert_status_history, transaction_audit, user_devices, transaction_devices olmak üzere toplam 13 tablo kullanılmaktadır.

### Stored Procedure

- `sp_create_transaction`: Kart, bakiye ve günlük limit kontrollerini yapıp işlemi kaydeder.
- `sp_review_alert`: Alarm inceleme durumunu günceller.
- `sp_daily_fraud_report`: Seçilen gündeki işlem ve alarm istatistiklerini raporlar.

### Function

- `fn_hesap_gunluk_harcama`: Hesabın gün içindeki toplam harcamasını döndürür.
- `fn_risk_puani`: Tutar, lokasyon riski ve satıcı güvenilirliğine göre 0-100 risk puanı hesaplar.

### Trigger

- `trg_transaction_risk_after_insert`: İşlem sonrası risk kurallarına göre alarm oluşturur.
- `trg_alert_status_history`: Alarm durum değişikliğini geçmiş tablosuna kaydeder.
- `trg_transaction_audit`: İşlem durum veya risk değişikliğini audit tablosuna kaydeder.

### View

- `vw_suspect_transactions`: Şüpheli işlemleri kullanıcı, satıcı ve lokasyonla birleştirir.
- `vw_open_alerts`: Açık incelemedeki alarmları ayrıntılı gösterir.
- `vw_user_risk_summary`: Kullanıcı başına işlem, alarm ve risk özeti üretir.

## 5. Test Senaryoları

| Senaryo | Beklenen Sonuç |
|---|---|
| 72.500 TRY işlem ekleme | Kritik alarm üretilir |
| Aktif olmayan kartla işlem | Hata mesajı döner |
| Yetersiz bakiye | İşlem kaydedilmez |
| Günlük limiti aşan işlem | İşlem kaydedilmez |
| Alarmı kapatma | Durum geçmişine kayıt eklenir |

## 6. Güvenlik ve Veri Bütünlüğü

- MySQL foreign key kısıtlarıyla ilişkisel bütünlük korunur.
- CHECK kısıtları tutar, bakiye, limit ve kart ayı doğrular.
- Kart numaraları yalnızca maskeli biçimde tutulur.
- Veritabanı kullanıcısı uygulama işlemlerine özel sınırlı yetkiye ayarlanmalıdır.

## 7. Kurulum ve Çalıştırma

GitHub Codespaces'te Docker servisiyle MySQL başlatılır; `database/schema.sql` ve `database/schema_rest.sql` otomatik çalıştırılır. Flask uygulaması 5000 portunda çalıştırılır.

## 8. Teslim Kontrol Listesi

- [ ] Grup üyeleri rapora yazıldı
- [ ] E-R diyagramı `docs/ER_DIAGRAM.md` üzerinde kontrol edildi
- [ ] SQL scripti Docker içinde çalıştırıldı
- [ ] 13 tablonun veri ile dolu olduğu kontrol edildi
- [ ] 3 procedure, 2 function, 3 trigger ve 3 view çalıştırıldı
- [ ] Ekleme, listeleme ve güncelleme arayüzü test edildi
- [ ] Sunum soruları için iş bölümü hazırlandı
