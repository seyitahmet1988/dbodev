# Şüpheli İşlem ve Sahtekarlık (Fraud) Tespit Sistemi

Trabzon Üniversitesi Bilişim Bilimleri Fakültesi Veritabanı Uygulamaları Dönem Projesi.

## İçerik

- MySQL 8 veritabanı
- Flask web arayüzü
- Docker / GitHub Codespaces desteği
- 12 tablo, 3NF, 3 saklı yordam, 2 SQL fonksiyonu, 3 tetikleyici, 3 view
- Mantıklı sahte test verileri

## GitHub Codespaces ile hızlı başlatma

1. GitHub hesabında yeni bir depo oluştur.
2. Bu klasörün içeriğini deponun köküne yükle.
3. Depoda **Code > Codespaces > Create codespace on main** seçeneğini aç.
4. Codespace açılınca terminalde aşağıdaki komutu çalıştır:

```bash
docker compose up -d
cp .env.example .env
pip install -r requirements.txt
python app.py
```

5. Flask arayüzü için `Ports` sekmesinden 5000 numaralı portu aç.

## Veri tabanı kurulumu

Docker konteyneri ilk açılışta `database/schema.sql` dosyasını otomatik çalıştırır.

Manuel kurulum:

```bash
mysql -h 127.0.0.1 -P 3306 -u fraud_app -pfraud_pass < database/schema.sql
```

Docker yoksa MySQL üzerinde aynı komutu Workbench/DBeaver ile çalıştırabilirsin.

## Proje yapısı

```text
app.py                 Flask uygulaması
database/schema.sql    Tablo, veriler, yordam, fonksiyon, tetikleyici ve view tanımları
templates/             Web arayüzü HTML şablonları
static/                CSS dosyaları
.devcontainer/         Codespaces yapılandırması
docker-compose.yml     MySQL ve uygulama altyapısı
docs/ER_DIAGRAM.md     ER diyagramı ve iş kuralları
docs/RAPOR.md          Teslim raporu taslağı
```

## Grup görev dağılımı

- Üye 1: Veritabanı tasarımı, şema ve örnek veriler
- Üye 2: Stored procedure, function, trigger ve view geliştirme
- Üye 3: Flask arayüzü, test, rapor ve sunum

Teslimden önce gerçek ad, öğrenci numarası, görev ve katkı yüzdesini yaz.
