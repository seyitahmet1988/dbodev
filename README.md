# Şüpheli İşlem ve Sahtekarlık (Fraud) Tespit Sistemi

Trabzon Üniversitesi Bilişim Bilimleri Fakültesi Veritabanı Uygulamaları dönem projesi.

Uygulama; Flask arayüzüyle işlem ekleme ve alarm inceleme, MySQL ile ilişkisel veri yönetimi ve SQL iş kurallarıyla şüpheli işlem tespiti sağlar. Örnek veriler eğitim amaçlıdır; gerçek kart veya kişisel veri kullanmayın.

## Proje içeriği

- MySQL 8.0.16+ ve 13 ilişkisel tablo
- 3 stored procedure, 2 function, 3 trigger ve 3 view
- Flask web arayüzü ve duyarlı CSS
- Docker Compose / GitHub Codespaces geliştirme ortamı
- 15 sentetik kullanıcıya bağlı hesap, kart, işlem, alarm, audit ve cihaz verileri

## GitHub Codespaces'te çalıştırma

1. Depo GitHub'a gönderildikten sonra **Code > Codespaces > Create codespace** ile Codespace oluşturun.
2. Codespace, `.devcontainer/devcontainer.json` ve Docker Compose ayarlarını kullanarak Flask geliştirme konteynerini ve MySQL'i başlatır. İlk kurulumda Python paketleri yüklenir; MySQL hazır olana kadar bekleyin.
3. Codespace terminalinde uygulamayı başlatın:

   ```bash
   python app.py
   ```

4. VS Code **Ports** bölümünden 5000 portunu açın.

Codespaces yapılandırması veritabanı adresini `mysql` olarak ayarlar; Codespace içinde `.env` kopyalamak veya `docker compose up -d` çalıştırmak gerekmez. İki SQL dosyası MySQL veri hacmi ilk kez oluşturulurken otomatik yüklenir. Sonradan SQL dosyalarında yapılan değişiklikler mevcut veritabanına kendiliğinden uygulanmaz.

Önceden oluşturulmuş veritabanındaki örnek kişi ve Türkçe metinleri eklemek/güncellemek için yönetici bağlantısından `database/update_sample_data.sql` dosyasını çalıştırın. Bu ekleme betiği mevcut tabloları silmez ve tekrar çalıştırılabilir.

## Windows'ta yerel çalıştırma

1. Python 3.10+ ve MySQL Server 8.0.16+ kurup MySQL sunucusunu başlatın.
2. Proje kökünde sanal ortam oluşturup bağımlılıkları yükleyin:

   ```powershell
   python -m venv .venv
   .\.venv\Scripts\python.exe -m pip install -r requirements.txt
   Copy-Item .env.example .env
   ```

3. MySQL Workbench ile MySQL sunucusuna `root` hesabıyla bağlanın.
   - **Yeni kurulum:** `database/schema.sql` dosyasını, ardından `database/schema_rest.sql` dosyasını çalıştırın. İlk dosya `fraud_db` veritabanını silip yeniden oluşturur.
   - **Mevcut veriyi koruma:** İki kurulum dosyasını tekrar çalıştırmayın; yalnızca `database/update_sample_data.sql` dosyasını çalıştırın. Bu betik ek örnek kişileri ve ilişkili kayıtları ekler, eski örnek metinleri Türkçe karakterlerle günceller ve tekrar çalıştırılabilir.
4. Aynı MySQL bağlantısında uygulama hesabını oluşturun:

   ```sql
   CREATE USER IF NOT EXISTS 'fraud_app'@'127.0.0.1' IDENTIFIED BY 'fraud_pass';
   GRANT SELECT, EXECUTE, SHOW VIEW ON fraud_db.* TO 'fraud_app'@'127.0.0.1';
   ```

5. `.env` dosyasındaki `DB_HOST=127.0.0.1` ve bağlantı bilgilerini kendi kurulumunuza göre kontrol edin. Ardından uygulamayı başlatın:

   ```powershell
   .\.venv\Scripts\python.exe app.py
   ```

6. Tarayıcıda `http://127.0.0.1:5000` adresini açın.

> Depodaki kullanıcı adı ve parola yalnızca yerel eğitim demosu içindir. Bu kimlik bilgilerini gerçek ya da internete açık sistemlerde kullanmayın. MySQL portunu internete açmayın.

## Testleri çalıştırma

Python'ın standart `unittest` testleri veritabanına bağlanmadan çalışır:

```powershell
.\.venv\Scripts\python.exe -m unittest discover -s tests
```

Codespaces terminalinde:

```bash
python -m unittest discover -s tests
```

## Dosya yapısı

```text
app.py                         Flask uygulaması
database/schema.sql            Tablolar ve veritabanı yapısı
database/schema_rest.sql       Örnek veriler ve SQL nesneleri
database/update_sample_data.sql Mevcut veritabanları için güvenli örnek veri güncellemesi
templates/                     Jinja HTML şablonları
static/style.css               Arayüz stilleri
.devcontainer/devcontainer.json Codespaces yapılandırması
docker-compose.yml             Flask geliştirme ve MySQL servisleri
docs/ER_DIAGRAM.md             ER diyagramı ve iş kuralları
docs/RAPOR.md                  Teslim raporu taslağı
tests/                         Otomatik testler
```

## Üç kişilik ekip çalışması

- Üye 1: ER modeli, tablolar ve örnek veri
- Üye 2: Stored procedure, function, trigger, view ve SQL testleri
- Üye 3: Flask arayüzü, rapor, bütünleşik test ve sunum

Görevleri GitHub issue/branch üzerinden bölüşün; her üye değişikliklerini ayrı branch'e gönderip ana dala pull request açsın. Teslimden önce rapordaki grup bilgilerini ve katkı oranlarını doldurun.
