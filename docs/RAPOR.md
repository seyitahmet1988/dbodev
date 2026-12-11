# Şüpheli İşlem ve Sahtekarlık Tespit Sistemi

## 1. Grup Bilgileri

| Rol | Ad Soyad | Numara | Bölüm | Görev | Katkı oranı |
|---|---|---|---|---|---|
| Üye 1 | [DOLDURULACAK] | [DOLDURULACAK] | [DOLDURULACAK] | Veritabanı tasarımı | [%] |
| Üye 2 | [DOLDURULACAK] | [DOLDURULACAK] | [DOLDURULACAK] | SQL nesneleri | [%] |
| Üye 3 | [DOLDURULACAK] | [DOLDURULACAK] | [DOLDURULACAK] | Arayüz ve sunum | [%] |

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

`users`, `accounts`, `cards`, `merchant_categories`, `merchants`, `locations`, `risk_rules`, `transactions`, `fraud_alerts`, `alert_status_history`, `transaction_audit`, `user_devices` ve `transaction_devices` olmak üzere toplam 13 tablo kullanılmaktadır.

Temiz kurulumda örnek veri kümesinde 15 sentetik kullanıcı, 15 hesap, 15 kart ve 19 işlem bulunur. Mevcut veritabanına ekleme betiği uygulanırken eski kayıtlar korunduğu için toplam işlem sayısı farklı olabilir. Örnek kayıtlar gerçek kişilere ait değildir.

### Stored Procedure

- `sp_create_transaction`: Kullanıcı/hesap/kart durumunu ve kart son kullanma tarihini, bakiyeyi ve günlük limiti kontrol ederek işlemi atomik biçimde kaydeder.
- `sp_review_alert`: Alarmın varlığını ve yeni durumunu doğrulayıp inceleme durumunu günceller.
- `sp_daily_fraud_report`: İşlem ve alarm sayısı, tutar ve açık alarm sayısını seçilen gün için ayrı alt sorgularla raporlar.

### Function

- `fn_hesap_gunluk_harcama`: Hesabın gün içindeki onaylanmış ve incelemede olan işlemlerinin toplamını döndürür.
- `fn_risk_puani`: Tutar, lokasyon riski ve satıcı güvenilirliğine; aktif kural puanlarını da kullanarak 0-100 risk puanı hesaplar.

### Trigger

- `trg_transaction_risk_after_insert`: Aktif risk kurallarına göre yüksek tutar, hızlı işlem, yüksek riskli/farklı lokasyon veya güvenilmeyen satıcı alarmı oluşturur.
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
| Pasif hesap veya süresi dolmuş kart | İşlem kaydedilmez ve bakiye değişmez |
| Birden fazla alarmı olan kullanıcı özeti | İşlem tutarı alarm sayısı kadar katlanmaz |

## 6. Güvenlik ve Veri Bütünlüğü

- MySQL foreign key kısıtlarıyla ilişkisel bütünlük korunur.
- CHECK kısıtları tutar, bakiye, limit ve kart ayı doğrular.
- Kart numaraları yalnızca maskeli biçimde tutulur; örnek kayıtlar sentetiktir.
- Yerel bağlantı ayarları `.env` dosyasında tutulur ve Git'e eklenmez.
- Yerel MySQL uygulama kullanıcısına yalnızca okuma, view ve procedure çalıştırma yetkisi verilir.
- Eğitim demosunda kullanılan sabit Docker parolaları gerçek veya internete açık sistemler için uygun değildir.

## 7. Kurulum ve Çalıştırma

GitHub Codespaces'te devcontainer MySQL'i otomatik başlatır; boş veri hacminde `database/schema.sql` ve `database/schema_rest.sql` sırayla uygulanır. Flask uygulaması 5000 portunda başlatılır. Yerel Windows kurulum adımları depo kökündeki README'dedir.

## 8. Teslim Kontrol Listesi

- [ ] Grup üyeleri rapora yazıldı
- [ ] E-R diyagramı `docs/ER_DIAGRAM.md` üzerinde kontrol edildi
- [ ] SQL scriptleri çalıştırıldı ve örnek veriler kontrol edildi
- [ ] 13 tablo doğrulandı
- [ ] 3 procedure, 2 function, 3 trigger ve 3 view çalıştırıldı
- [ ] Ekleme, listeleme ve güncelleme arayüzü test edildi
- [ ] Sunum soruları için iş bölümü hazırlandı
