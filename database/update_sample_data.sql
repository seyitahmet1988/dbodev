SET NAMES utf8mb4;
USE fraud_db;

UPDATE users SET full_name='Zeynep Aydın' WHERE email='zeynep.aydin@example.com';
UPDATE users SET full_name='Ali Yıldırım' WHERE email='ali.yildirim@example.com';
UPDATE users SET full_name='Defne Çelik' WHERE email='defne.celik@example.com';
UPDATE users SET full_name='Burak Özkan' WHERE email='burak.ozkan@example.com';

UPDATE merchant_categories SET category_name='Lüks Tüketim' WHERE category_name='Luks Tuketim';
UPDATE merchant_categories SET category_name='Eğitim' WHERE category_name='Egitim';
UPDATE merchants SET merchant_name='Teknoloji Mağazası' WHERE merchant_name='Teknoloji Magazasi';
UPDATE merchants SET merchant_name='Hava Yolları' WHERE merchant_name='Hava Yollari';
UPDATE merchants SET merchant_name='Trabzon Lezzetleri' WHERE merchant_name='Trabzon Lezzet';
UPDATE merchants SET merchant_name='Lüks Dünya' WHERE merchant_name='Luxury World';
UPDATE merchants SET merchant_name='Üniversite Kursları' WHERE merchant_name='Universite Kurslari';

UPDATE locations SET city='İstanbul',district='Kadıköy',country='Türkiye' WHERE city='Istanbul';
UPDATE locations SET district='Çankaya',country='Türkiye' WHERE city='Ankara';
UPDATE locations SET country='Türkiye' WHERE country='Turkiye';
UPDATE locations SET country='Birleşik Arap Emirlikleri' WHERE country='Birlesik Arap Emirlikleri';
UPDATE locations SET country='İngiltere' WHERE country='Ingiltere';

UPDATE risk_rules SET rule_name='Yüksek Tutar',description='Tek işlemin belirlenen tutara ulaşması' WHERE rule_code='HIGH_AMOUNT';
UPDATE risk_rules SET rule_name='Kısa Sürede Çok İşlem',description='Belirli bir zaman aralığında art arda işlem' WHERE rule_code='QUICK_HIGH_COUNT';
UPDATE risk_rules SET rule_name='Farklı Konum',description='Kısa süre içinde farklı konumdan işlem' WHERE rule_code='LOCATION_CHANGE';
UPDATE risk_rules SET rule_name='Günlük Limit',description='Günlük işlem tutarının hesap limitini aşması' WHERE rule_code='DAILY_LIMIT';
UPDATE risk_rules SET rule_name='Güvenilmeyen Satıcı',description='Güvenilmeyen satıcıda işlem' WHERE rule_code='NEW_MERCHANT';
UPDATE risk_rules SET rule_name='Yüksek Riskli Konum',description='Risk puanı yüksek konumdan işlem' WHERE rule_code='HIGH_RISK_LOCATION';

UPDATE user_devices SET device_name='Elif’in telefonu' WHERE device_name='Elif-Iphone';
UPDATE user_devices SET device_name='Elif’in dizüstü bilgisayarı' WHERE device_name='Elif-Laptop';
UPDATE user_devices SET device_name='Mehmet’in telefonu' WHERE device_name='Mehmet-Samsung';
UPDATE user_devices SET device_name='Zeynep’in bilgisayarı' WHERE device_name='Zeynep-PC';
UPDATE user_devices SET device_name='Ali’nin ATM kartı' WHERE device_name='Ali-ATM-Kart';
UPDATE user_devices SET device_name='Defne’nin telefonu' WHERE device_name='Defne-Android';

UPDATE transactions SET description='Gıda alışverişi' WHERE description='Gida alisverisi';
UPDATE transactions SET description='Elektronik ürün alışverişi' WHERE description='Elektronik urun';
UPDATE transactions SET description='Uçak bileti satın alımı' WHERE description='Ucak bileti';
UPDATE transactions SET description='Olağandışı lüks alışveriş' WHERE description='Olağandışı luks satin alma';
UPDATE transactions SET description='Veritabanı dersi için eğitim' WHERE description='Egitim odevi';
UPDATE transactions SET description='Yurt dışı çevrim içi rezervasyon' WHERE description='Yabanci online rezervasyon';
UPDATE transactions SET description='Yurt dışından çevrim içi işlem' WHERE description='Yurt disi online islem';
UPDATE transactions SET description='Spor merkezi üyeliği' WHERE description='Spor uyelik';

INSERT IGNORE INTO users (full_name,email,phone,risk_level,status) VALUES
('Ece Yılmaz','ece.yilmaz@example.com','0537 111 2233','DUSUK','AKTIF'),
('Mert Şahin','mert.sahin@example.com','0538 222 3344','ORTA','AKTIF'),
('Selin Öztürk','selin.ozturk@example.com','0539 333 4455','DUSUK','AKTIF'),
('Can Yıldız','can.yildiz@example.com','0540 444 5566','ORTA','AKTIF'),
('Ayşe Çelik','ayse.celik@example.com','0541 555 6677','YUKSEK','AKTIF'),
('Kerem Arslan','kerem.arslan@example.com','0542 666 7788','DUSUK','AKTIF'),
('İrem Demir','irem.demir@example.com','0543 777 8899','ORTA','AKTIF'),
('Eren Koç','eren.koc@example.com','0544 888 9900','YUKSEK','AKTIF'),
('Duru Aydın','duru.aydin@example.com','0545 999 0011','DUSUK','AKTIF');

INSERT IGNORE INTO accounts (user_id,iban,account_type,currency,balance,daily_limit,status)
SELECT u.user_id,s.iban,s.account_type,'TRY',s.balance,s.daily_limit,s.status
FROM (
    SELECT 'ece.yilmaz@example.com' AS email,'TR000000000000000000000007' AS iban,'VADESIZ' AS account_type,14250 AS balance,10000 AS daily_limit,'AKTIF' AS status
    UNION ALL SELECT 'mert.sahin@example.com','TR000000000000000000000008','ISLETME',87000,40000,'AKTIF'
    UNION ALL SELECT 'selin.ozturk@example.com','TR000000000000000000000009','VADESIZ',6450,5000,'AKTIF'
    UNION ALL SELECT 'can.yildiz@example.com','TR000000000000000000000010','VADESIZ',32100,20000,'AKTIF'
    UNION ALL SELECT 'ayse.celik@example.com','TR000000000000000000000011','VADESIZ',12800,12000,'AKTIF'
    UNION ALL SELECT 'kerem.arslan@example.com','TR000000000000000000000012','VADELI',153000,60000,'AKTIF'
    UNION ALL SELECT 'irem.demir@example.com','TR000000000000000000000013','VADESIZ',2450,4000,'PASIF'
    UNION ALL SELECT 'eren.koc@example.com','TR000000000000000000000014','ISLETME',68500,50000,'AKTIF'
    UNION ALL SELECT 'duru.aydin@example.com','TR000000000000000000000015','VADESIZ',9750,8000,'AKTIF'
) AS s
JOIN users u ON u.email=s.email;

INSERT INTO cards (account_id,card_number_masked,card_type,expiration_month,expiration_year,status)
SELECT a.account_id,s.card_number_masked,s.card_type,s.expiration_month,s.expiration_year,'AKTIF'
FROM (
    SELECT 'TR000000000000000000000007' AS iban,'**** **** **** 7001' AS card_number_masked,'DEBIT' AS card_type,12 AS expiration_month,2029 AS expiration_year
    UNION ALL SELECT 'TR000000000000000000000008','**** **** **** 8001','CREDIT',8,2028
    UNION ALL SELECT 'TR000000000000000000000009','**** **** **** 9001','DEBIT',4,2029
    UNION ALL SELECT 'TR000000000000000000000010','**** **** **** 0101','DEBIT',10,2028
    UNION ALL SELECT 'TR000000000000000000000011','**** **** **** 1101','CREDIT',7,2029
    UNION ALL SELECT 'TR000000000000000000000012','**** **** **** 1201','CREDIT',11,2030
    UNION ALL SELECT 'TR000000000000000000000013','**** **** **** 1301','DEBIT',5,2028
    UNION ALL SELECT 'TR000000000000000000000014','**** **** **** 1401','CREDIT',9,2029
    UNION ALL SELECT 'TR000000000000000000000015','**** **** **** 1501','DEBIT',1,2030
) AS s
JOIN accounts a ON a.iban=s.iban
WHERE NOT EXISTS (
    SELECT 1 FROM cards c
    WHERE c.account_id=a.account_id AND c.card_number_masked=s.card_number_masked
);

INSERT INTO user_devices (user_id,device_type,device_name,ip_address,is_trusted,last_seen_at)
SELECT u.user_id,s.device_type,s.device_name,s.ip_address,s.is_trusted,s.last_seen_at
FROM (
    SELECT 'ece.yilmaz@example.com' AS email,'MOBIL' AS device_type,'Ece’nin telefonu' AS device_name,'10.0.0.61' AS ip_address,TRUE AS is_trusted,'2026-12-10 14:30:00' AS last_seen_at
    UNION ALL SELECT 'mert.sahin@example.com','WEB','Mert’in bilgisayarı','10.0.0.62',TRUE,'2026-12-10 14:20:00'
    UNION ALL SELECT 'selin.ozturk@example.com','MOBIL','Selin’in tableti','10.0.0.63',TRUE,'2026-12-10 14:10:00'
    UNION ALL SELECT 'can.yildiz@example.com','WEB','Can’ın dizüstü bilgisayarı','10.0.0.64',TRUE,'2026-12-10 14:00:00'
    UNION ALL SELECT 'ayse.celik@example.com','POS','Ayşe’nin ödeme cihazı','10.0.0.65',FALSE,'2026-12-10 13:50:00'
    UNION ALL SELECT 'kerem.arslan@example.com','MOBIL','Kerem’in telefonu','10.0.0.66',TRUE,'2026-12-10 13:40:00'
    UNION ALL SELECT 'irem.demir@example.com','WEB','İrem’in bilgisayarı','10.0.0.67',TRUE,'2026-12-10 13:30:00'
    UNION ALL SELECT 'eren.koc@example.com','MOBIL','Eren’in telefonu','10.0.0.68',FALSE,'2026-12-10 13:20:00'
    UNION ALL SELECT 'duru.aydin@example.com','WEB','Duru’nun bilgisayarı','10.0.0.69',TRUE,'2026-12-10 13:10:00'
) AS s
JOIN users u ON u.email=s.email
WHERE NOT EXISTS (
    SELECT 1 FROM user_devices d
    WHERE d.user_id=u.user_id AND d.device_name=s.device_name
);

INSERT INTO transactions (
    account_id,card_id,merchant_id,location_id,transaction_type,amount,currency,
    transaction_time,status,description,risk_score
)
SELECT a.account_id,c.card_id,m.merchant_id,l.location_id,s.transaction_type,s.amount,'TRY',
       s.transaction_time,s.status,s.description,s.risk_score
FROM (
    SELECT 'TR000000000000000000000007' AS iban,'**** **** **** 7001' AS card_number_masked,'5411' AS mcc_code,'Trabzon' AS city,'Türkiye' AS country,'SATIS' AS transaction_type,1480.75 AS amount,'2026-12-10 13:00:00' AS transaction_time,'ONAYLANDI' AS status,'Haftalık market alışverişi' AS description,12 AS risk_score
    UNION ALL SELECT 'TR000000000000000000000008','**** **** **** 8001','5732','İstanbul','Türkiye','SATIS',26750,'2026-12-10 13:10:00','ONAYLANDI','Yeni bilgisayar ve aksesuarları',55
    UNION ALL SELECT 'TR000000000000000000000009','**** **** **** 9001','5812','Trabzon','Türkiye','SATIS',685.50,'2026-12-10 13:20:00','ONAYLANDI','Arkadaşlarla akşam yemeği',8
    UNION ALL SELECT 'TR000000000000000000000010','**** **** **** 0101','4511','Ankara','Türkiye','SATIS',18250,'2026-12-10 13:30:00','ONAYLANDI','İzmir seyahati için uçak bileti',60
    UNION ALL SELECT 'TR000000000000000000000011','**** **** **** 1101','5944','Dubai','Birleşik Arap Emirlikleri','SATIS',67500,'2026-12-10 13:40:00','BEKLEMEDE','Yüksek tutarlı yurt dışı alışverişi',98
    UNION ALL SELECT 'TR000000000000000000000012','**** **** **** 1201','8299','Trabzon','Türkiye','SATIS',2300,'2026-12-10 13:50:00','ONAYLANDI','Veritabanı dersi ve çevrim içi eğitim',8
    UNION ALL SELECT 'TR000000000000000000000013','**** **** **** 1301','5411','İstanbul','Türkiye','SATIS',1200,'2026-12-10 14:00:00','REDDEDILDI','Pasif hesapla işlem denemesi',16
    UNION ALL SELECT 'TR000000000000000000000014','**** **** **** 1401','5944','Londra','İngiltere','ONLINE',54000,'2026-12-10 14:10:00','REDDEDILDI','Şüpheli çevrim içi ödeme denemesi',94
    UNION ALL SELECT 'TR000000000000000000000015','**** **** **** 1501','7997','İstanbul','Türkiye','SATIS',950,'2026-12-10 14:20:00','ONAYLANDI','Spor salonu aylık üyeliği',20
) AS s
JOIN accounts a ON a.iban=s.iban
JOIN cards c ON c.account_id=a.account_id AND c.card_number_masked=s.card_number_masked
JOIN merchants m ON m.mcc_code=s.mcc_code
JOIN locations l ON l.city=s.city AND l.country=s.country
WHERE NOT EXISTS (
    SELECT 1 FROM transactions t
    WHERE t.account_id=a.account_id AND t.description=s.description
);

INSERT IGNORE INTO transaction_devices (transaction_id,device_id)
SELECT t.transaction_id,d.device_id
FROM (
    SELECT 'ece.yilmaz@example.com' AS email,'Haftalık market alışverişi' AS description,'Ece’nin telefonu' AS device_name
    UNION ALL SELECT 'mert.sahin@example.com','Yeni bilgisayar ve aksesuarları','Mert’in bilgisayarı'
    UNION ALL SELECT 'selin.ozturk@example.com','Arkadaşlarla akşam yemeği','Selin’in tableti'
    UNION ALL SELECT 'can.yildiz@example.com','İzmir seyahati için uçak bileti','Can’ın dizüstü bilgisayarı'
    UNION ALL SELECT 'ayse.celik@example.com','Yüksek tutarlı yurt dışı alışverişi','Ayşe’nin ödeme cihazı'
    UNION ALL SELECT 'kerem.arslan@example.com','Veritabanı dersi ve çevrim içi eğitim','Kerem’in telefonu'
    UNION ALL SELECT 'irem.demir@example.com','Pasif hesapla işlem denemesi','İrem’in bilgisayarı'
    UNION ALL SELECT 'eren.koc@example.com','Şüpheli çevrim içi ödeme denemesi','Eren’in telefonu'
    UNION ALL SELECT 'duru.aydin@example.com','Spor salonu aylık üyeliği','Duru’nun bilgisayarı'
) AS s
JOIN users u ON u.email=s.email
JOIN accounts a ON a.user_id=u.user_id
JOIN transactions t ON t.account_id=a.account_id AND t.description=s.description
JOIN user_devices d ON d.user_id=u.user_id AND d.device_name=s.device_name;

INSERT INTO fraud_alerts (transaction_id,rule_id,alert_type,severity,risk_score,status)
SELECT t.transaction_id,r.rule_id,'YUKSEK_TUTAR','KRITIK',t.risk_score,'ACIK'
FROM transactions t
JOIN risk_rules r ON r.rule_code='HIGH_AMOUNT' AND r.is_active=TRUE
WHERE t.amount >= r.threshold_amount
  AND NOT EXISTS (
      SELECT 1 FROM fraud_alerts f
      WHERE f.transaction_id=t.transaction_id AND f.rule_id=r.rule_id
  );
