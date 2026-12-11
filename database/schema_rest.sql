USE fraud_db;

INSERT INTO users (full_name,email,phone,risk_level,status) VALUES
('Elif Kaya','elif.kaya@example.com','0530 111 2233','DUSUK','AKTIF'),
('Mehmet Demir','mehmet.demir@example.com','0532 222 3344','ORTA','AKTIF'),
('Zeynep Aydın','zeynep.aydin@example.com','0533 333 4455','DUSUK','AKTIF'),
('Ali Yıldırım','ali.yildirim@example.com','0534 444 5566','YUKSEK','AKTIF'),
('Defne Çelik','defne.celik@example.com','0535 555 6677','ORTA','AKTIF'),
('Burak Özkan','burak.ozkan@example.com','0536 666 7788','DUSUK','PASIF'),
('Ece Yılmaz','ece.yilmaz@example.com','0537 111 2233','DUSUK','AKTIF'),
('Mert Şahin','mert.sahin@example.com','0538 222 3344','ORTA','AKTIF'),
('Selin Öztürk','selin.ozturk@example.com','0539 333 4455','DUSUK','AKTIF'),
('Can Yıldız','can.yildiz@example.com','0540 444 5566','ORTA','AKTIF'),
('Ayşe Çelik','ayse.celik@example.com','0541 555 6677','YUKSEK','AKTIF'),
('Kerem Arslan','kerem.arslan@example.com','0542 666 7788','DUSUK','AKTIF'),
('İrem Demir','irem.demir@example.com','0543 777 8899','ORTA','AKTIF'),
('Eren Koç','eren.koc@example.com','0544 888 9900','YUKSEK','AKTIF'),
('Duru Aydın','duru.aydin@example.com','0545 999 0011','DUSUK','AKTIF');

INSERT INTO accounts (user_id,iban,account_type,currency,balance,daily_limit,status) VALUES
(1,'TR000000000000000000000001','VADESIZ','TRY',18500,10000,'AKTIF'),
(1,'TR000000000000000000000002','VADELI','TRY',42000,20000,'AKTIF'),
(2,'TR000000000000000000000003','VADESIZ','TRY',9600,15000,'AKTIF'),
(3,'TR000000000000000000000004','VADESIZ','TRY',27300,12000,'AKTIF'),
(4,'TR000000000000000000000005','VADESIZ','TRY',3500,5000,'BLOKE'),
(5,'TR000000000000000000000006','ISLETME','TRY',65000,50000,'AKTIF'),
(7,'TR000000000000000000000007','VADESIZ','TRY',14250,10000,'AKTIF'),
(8,'TR000000000000000000000008','ISLETME','TRY',87000,40000,'AKTIF'),
(9,'TR000000000000000000000009','VADESIZ','TRY',6450,5000,'AKTIF'),
(10,'TR000000000000000000000010','VADESIZ','TRY',32100,20000,'AKTIF'),
(11,'TR000000000000000000000011','VADESIZ','TRY',12800,12000,'AKTIF'),
(12,'TR000000000000000000000012','VADELI','TRY',153000,60000,'AKTIF'),
(13,'TR000000000000000000000013','VADESIZ','TRY',2450,4000,'PASIF'),
(14,'TR000000000000000000000014','ISLETME','TRY',68500,50000,'AKTIF'),
(15,'TR000000000000000000000015','VADESIZ','TRY',9750,8000,'AKTIF');

INSERT INTO cards (account_id,card_number_masked,card_type,expiration_month,expiration_year,status) VALUES
(1,'**** **** **** 1001','DEBIT',10,2028,'AKTIF'),
(2,'**** **** **** 1002','CREDIT',12,2029,'AKTIF'),
(3,'**** **** **** 2001','DEBIT',6,2028,'AKTIF'),
(4,'**** **** **** 3001','DEBIT',9,2027,'AKTIF'),
(5,'**** **** **** 4001','CREDIT',3,2028,'BLOKE'),
(6,'**** **** **** 5001','CREDIT',11,2029,'AKTIF'),
(7,'**** **** **** 7001','DEBIT',12,2029,'AKTIF'),
(8,'**** **** **** 8001','CREDIT',8,2028,'AKTIF'),
(9,'**** **** **** 9001','DEBIT',4,2029,'AKTIF'),
(10,'**** **** **** 0101','DEBIT',10,2028,'AKTIF'),
(11,'**** **** **** 1101','CREDIT',7,2029,'AKTIF'),
(12,'**** **** **** 1201','CREDIT',11,2030,'AKTIF'),
(13,'**** **** **** 1301','DEBIT',5,2028,'AKTIF'),
(14,'**** **** **** 1401','CREDIT',9,2029,'AKTIF'),
(15,'**** **** **** 1501','DEBIT',1,2030,'AKTIF');

INSERT INTO merchant_categories (category_name) VALUES
('Market'),('Elektronik'),('Seyahat'),('Yemek'),('Spor'),('Lüks Tüketim'),('Eğitim');

INSERT INTO merchants (category_id,merchant_name,mcc_code,is_trusted) VALUES
(1,'Karadeniz Market','5411',TRUE),
(2,'Teknoloji Mağazası','5732',TRUE),
(3,'Hava Yolları','4511',TRUE),
(4,'Trabzon Lezzetleri','5812',TRUE),
(5,'Spor Merkezi','7997',TRUE),
(6,'Lüks Dünya','5944',FALSE),
(7,'Üniversite Kursları','8299',TRUE);

INSERT INTO locations (city,district,country,risk_score) VALUES
('Trabzon','Ortahisar','Türkiye',5),
('İstanbul','Kadıköy','Türkiye',15),
('Ankara','Çankaya','Türkiye',10),
('Dubai','Downtown','Birleşik Arap Emirlikleri',75),
('Londra','Westminster','İngiltere',45),
('Berlin','Mitte','Almanya',35);

INSERT INTO risk_rules (
    rule_code,rule_name,description,threshold_amount,threshold_risk_score,
    threshold_count,minutes_window,score_weight,is_active
) VALUES
('HIGH_AMOUNT','Yüksek Tutar','Tek işlemin belirlenen tutara ulaşması',50000,NULL,1,30,70,TRUE),
('QUICK_HIGH_COUNT','Kısa Sürede Çok İşlem','Belirli bir zaman aralığında art arda işlem',1000,NULL,5,10,60,TRUE),
('LOCATION_CHANGE','Farklı Konum','Kısa süre içinde farklı konumdan işlem',5000,NULL,2,60,55,TRUE),
('DAILY_LIMIT','Günlük Limit','Günlük işlem tutarının hesap limitini aşması',10000,NULL,1,1440,65,TRUE),
('NEW_MERCHANT','Güvenilmeyen Satıcı','Güvenilmeyen satıcıda işlem',500,NULL,1,30,35,TRUE),
('HIGH_RISK_LOCATION','Yüksek Riskli Konum','Risk puanı yüksek konumdan işlem',NULL,70,1,60,75,TRUE);

INSERT INTO user_devices (user_id,device_type,device_name,ip_address,is_trusted,last_seen_at) VALUES
(1,'MOBIL','Elif’in telefonu','10.0.0.11',TRUE,'2026-12-10 14:00:00'),
(1,'WEB','Elif’in dizüstü bilgisayarı','10.0.0.12',TRUE,'2026-12-10 13:30:00'),
(2,'MOBIL','Mehmet’in telefonu','10.0.0.21',TRUE,'2026-12-10 12:00:00'),
(3,'WEB','Zeynep’in bilgisayarı','10.0.0.31',TRUE,'2026-12-10 11:00:00'),
(4,'ATM','Ali’nin ATM kartı','10.0.0.41',FALSE,'2026-12-10 10:00:00'),
(5,'MOBIL','Defne’nin telefonu','10.0.0.51',TRUE,'2026-12-10 09:00:00'),
(7,'MOBIL','Ece’nin telefonu','10.0.0.61',TRUE,'2026-12-10 14:30:00'),
(8,'WEB','Mert’in bilgisayarı','10.0.0.62',TRUE,'2026-12-10 14:20:00'),
(9,'MOBIL','Selin’in tableti','10.0.0.63',TRUE,'2026-12-10 14:10:00'),
(10,'WEB','Can’ın dizüstü bilgisayarı','10.0.0.64',TRUE,'2026-12-10 14:00:00'),
(11,'POS','Ayşe’nin ödeme cihazı','10.0.0.65',FALSE,'2026-12-10 13:50:00'),
(12,'MOBIL','Kerem’in telefonu','10.0.0.66',TRUE,'2026-12-10 13:40:00'),
(13,'WEB','İrem’in bilgisayarı','10.0.0.67',TRUE,'2026-12-10 13:30:00'),
(14,'MOBIL','Eren’in telefonu','10.0.0.68',FALSE,'2026-12-10 13:20:00'),
(15,'WEB','Duru’nun bilgisayarı','10.0.0.69',TRUE,'2026-12-10 13:10:00');

INSERT INTO transactions (account_id,card_id,merchant_id,location_id,transaction_type,amount,currency,transaction_time,status,description,risk_score) VALUES
(1,1,1,1,'SATIS',1250.00,'TRY','2026-12-10 09:10:00','ONAYLANDI','Gıda alışverişi',10),
(1,1,4,1,'SATIS',480.50,'TRY','2026-12-10 09:40:00','ONAYLANDI','Restoranda öğle yemeği',8),
(3,3,2,2,'SATIS',18500.00,'TRY','2026-12-10 10:15:00','ONAYLANDI','Elektronik ürün alışverişi',40),
(4,4,3,3,'SATIS',32500.00,'TRY','2026-12-10 10:20:00','ONAYLANDI','Uçak bileti satın alımı',45),
(5,5,6,4,'SATIS',72500.00,'TRY','2026-12-10 10:25:00','BEKLEMEDE','Olağandışı lüks alışveriş',82),
(6,6,7,1,'SATIS',950.00,'TRY','2026-12-10 11:00:00','ONAYLANDI','Veritabanı dersi için eğitim',5),
(2,2,3,2,'SATIS',62000.00,'TRY','2026-12-10 11:10:00','REDDEDILDI','Yurt dışı çevrim içi rezervasyon',75),
(3,3,1,2,'SATIS',2100.00,'TRY','2026-12-10 11:20:00','ONAYLANDI','Market alışverişi',20),
(4,4,6,5,'ONLINE',95000.00,'TRY','2026-12-10 11:30:00','BEKLEMEDE','Yurt dışından çevrim içi işlem',88),
(1,1,5,1,'SATIS',350.00,'TRY','2026-12-10 12:00:00','ONAYLANDI','Spor merkezi üyeliği',6),
(7,7,1,1,'SATIS',1480.75,'TRY','2026-12-10 13:00:00','ONAYLANDI','Haftalık market alışverişi',12),
(8,8,2,2,'SATIS',26750.00,'TRY','2026-12-10 13:10:00','ONAYLANDI','Yeni bilgisayar ve aksesuarları',55),
(9,9,4,1,'SATIS',685.50,'TRY','2026-12-10 13:20:00','ONAYLANDI','Arkadaşlarla akşam yemeği',8),
(10,10,3,3,'SATIS',18250.00,'TRY','2026-12-10 13:30:00','ONAYLANDI','İzmir seyahati için uçak bileti',60),
(11,11,6,4,'SATIS',67500.00,'TRY','2026-12-10 13:40:00','BEKLEMEDE','Yüksek tutarlı yurt dışı alışverişi',98),
(12,12,7,1,'SATIS',2300.00,'TRY','2026-12-10 13:50:00','ONAYLANDI','Veritabanı dersi ve çevrim içi eğitim',8),
(13,13,1,2,'SATIS',1200.00,'TRY','2026-12-10 14:00:00','REDDEDILDI','Pasif hesapla işlem denemesi',16),
(14,14,6,5,'ONLINE',54000.00,'TRY','2026-12-10 14:10:00','REDDEDILDI','Şüpheli çevrim içi ödeme denemesi',94),
(15,15,5,2,'SATIS',950.00,'TRY','2026-12-10 14:20:00','ONAYLANDI','Spor salonu aylık üyeliği',20);

INSERT INTO transaction_devices (transaction_id,device_id) VALUES
(1,1),(2,1),(3,3),(4,4),(5,5),(6,6),(7,2),(8,3),(9,4),(10,1),
(11,7),(12,8),(13,9),(14,10),(15,11),(16,12),(17,13),(18,14),(19,15);

DELIMITER //

CREATE FUNCTION fn_hesap_gunluk_harcama(p_account_id BIGINT)
RETURNS DECIMAL(15,2)
NOT DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_total DECIMAL(15,2);
    SELECT COALESCE(SUM(amount),0)
    INTO v_total
    FROM transactions
    WHERE account_id = p_account_id
      AND transaction_time >= CURDATE()
      AND transaction_time < CURDATE() + INTERVAL 1 DAY
      AND status IN ('ONAYLANDI','BEKLEMEDE');
    RETURN v_total;
END //

CREATE FUNCTION fn_risk_puani(p_amount DECIMAL(15,2), p_location_risk TINYINT, p_merchant_trusted BOOLEAN)
RETURNS TINYINT
NOT DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_score SMALLINT DEFAULT 0;
    DECLARE v_high_amount_threshold DECIMAL(15,2);
    DECLARE v_high_amount_weight TINYINT DEFAULT 0;
    DECLARE v_untrusted_merchant_weight TINYINT DEFAULT 0;

    SELECT MAX(threshold_amount),COALESCE(MAX(score_weight),0)
    INTO v_high_amount_threshold,v_high_amount_weight
    FROM risk_rules
    WHERE rule_code='HIGH_AMOUNT' AND is_active=TRUE;
    SELECT COALESCE(MAX(score_weight),0)
    INTO v_untrusted_merchant_weight
    FROM risk_rules
    WHERE rule_code='NEW_MERCHANT' AND is_active=TRUE;

    IF v_high_amount_threshold IS NOT NULL AND p_amount >= v_high_amount_threshold THEN
        SET v_score = v_score + v_high_amount_weight;
    ELSEIF p_amount >= 10000 THEN SET v_score = v_score + 40;
    ELSEIF p_amount >= 5000 THEN SET v_score = v_score + 20;
    END IF;
    SET v_score = v_score + p_location_risk;
    IF p_merchant_trusted = FALSE THEN SET v_score = v_score + v_untrusted_merchant_weight; END IF;
    IF v_score > 100 THEN SET v_score = 100; END IF;
    RETURN v_score;
END //

CREATE PROCEDURE sp_create_transaction(
    IN p_account_id BIGINT,
    IN p_card_id BIGINT,
    IN p_merchant_id BIGINT,
    IN p_location_id BIGINT,
    IN p_amount DECIMAL(15,2),
    IN p_description VARCHAR(255)
)
BEGIN
    DECLARE v_limit DECIMAL(15,2);
    DECLARE v_balance DECIMAL(15,2);
    DECLARE v_account_status VARCHAR(20);
    DECLARE v_user_status VARCHAR(20);
    DECLARE v_card_status VARCHAR(20);
    DECLARE v_expiration_month TINYINT;
    DECLARE v_expiration_year SMALLINT;
    DECLARE v_location_risk TINYINT;
    DECLARE v_trusted BOOLEAN;
    DECLARE v_score TINYINT;
    DECLARE v_status VARCHAR(20);
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;
    SELECT a.daily_limit,a.balance,a.status,u.status
    INTO v_limit,v_balance,v_account_status,v_user_status
    FROM accounts a
    JOIN users u ON u.user_id=a.user_id
    WHERE a.account_id=p_account_id FOR UPDATE;
    SELECT status,expiration_month,expiration_year
    INTO v_card_status,v_expiration_month,v_expiration_year
    FROM cards WHERE card_id=p_card_id AND account_id=p_account_id;
    SELECT risk_score INTO v_location_risk FROM locations WHERE location_id=p_location_id;
    SELECT is_trusted INTO v_trusted FROM merchants WHERE merchant_id=p_merchant_id;

    IF p_amount IS NULL OR p_amount <= 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='İşlem tutarı sıfırdan büyük olmalıdır';
    ELSEIF v_account_status IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Hesap bulunamadı';
    ELSEIF v_account_status <> 'AKTIF' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Hesap aktif değil';
    ELSEIF v_user_status IS NULL OR v_user_status <> 'AKTIF' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Kullanıcı aktif değil';
    ELSEIF v_card_status IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Kart hesapla eşleşmiyor';
    ELSEIF v_card_status <> 'AKTIF' THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Kart aktif değil';
    ELSEIF v_expiration_year < YEAR(CURDATE())
        OR (v_expiration_year = YEAR(CURDATE()) AND v_expiration_month < MONTH(CURDATE())) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Kartın süresi dolmuş';
    ELSEIF v_location_risk IS NULL OR v_trusted IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Mağaza veya konum bulunamadı';
    ELSEIF p_amount > v_balance THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Yetersiz bakiye';
    ELSEIF fn_hesap_gunluk_harcama(p_account_id) + p_amount > v_limit THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Günlük limit aşıldı';
    ELSE
        SET v_score=fn_risk_puani(p_amount,v_location_risk,v_trusted);
        IF v_score >= 80 THEN SET v_status='BEKLEMEDE';
        ELSE SET v_status='ONAYLANDI';
        END IF;
        INSERT INTO transactions(account_id,card_id,merchant_id,location_id,transaction_type,amount,status,description,risk_score)
        VALUES(p_account_id,p_card_id,p_merchant_id,p_location_id,'SATIS',p_amount,v_status,p_description,v_score);
        IF v_status='ONAYLANDI' THEN
            UPDATE accounts SET balance=balance-p_amount WHERE account_id=p_account_id;
        END IF;
        COMMIT;
    END IF;
END //

CREATE PROCEDURE sp_review_alert(
    IN p_alert_id BIGINT,
    IN p_new_status VARCHAR(20),
    IN p_resolver VARCHAR(100),
    IN p_note VARCHAR(255)
)
BEGIN
    DECLARE v_current_status VARCHAR(20);
    IF p_new_status IS NULL OR p_new_status NOT IN ('ACIK','INCELENIYOR','ONAYLANDI','KAPALI') THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Geçersiz alarm durumu';
    END IF;
    SELECT status INTO v_current_status
    FROM fraud_alerts WHERE alert_id=p_alert_id FOR UPDATE;
    IF v_current_status IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Alarm bulunamadı';
    END IF;
    UPDATE fraud_alerts
    SET status=p_new_status,resolved_by=p_resolver,resolution_note=p_note
    WHERE alert_id=p_alert_id;
END //

CREATE PROCEDURE sp_daily_fraud_report(IN p_date DATE)
BEGIN
    SELECT
        p_date AS rapor_tarihi,
        (SELECT COUNT(*) FROM transactions
         WHERE transaction_time >= p_date AND transaction_time < p_date + INTERVAL 1 DAY) AS toplam_islem,
        (SELECT COUNT(*) FROM fraud_alerts f
         JOIN transactions t ON t.transaction_id=f.transaction_id
         WHERE t.transaction_time >= p_date AND t.transaction_time < p_date + INTERVAL 1 DAY) AS alarm_sayisi,
        (SELECT COALESCE(SUM(amount),0) FROM transactions
         WHERE transaction_time >= p_date AND transaction_time < p_date + INTERVAL 1 DAY) AS toplam_tutar,
        (SELECT COUNT(*) FROM fraud_alerts f
         JOIN transactions t ON t.transaction_id=f.transaction_id
         WHERE f.status='ACIK'
           AND t.transaction_time >= p_date AND t.transaction_time < p_date + INTERVAL 1 DAY) AS acik_alarm;
END //

CREATE TRIGGER trg_transaction_risk_after_insert
AFTER INSERT ON transactions
FOR EACH ROW
BEGIN
    DECLARE v_rule_id SMALLINT;
    DECLARE v_severity VARCHAR(20);
    DECLARE v_location_risk TINYINT;
    DECLARE v_count INT;
    DECLARE v_other_location_count INT;
    DECLARE v_threshold_amount DECIMAL(15,2);
    DECLARE v_threshold_count SMALLINT;
    DECLARE v_minutes_window SMALLINT;
    DECLARE v_rule_active BOOLEAN;
    DECLARE v_merchant_trusted BOOLEAN;
    DECLARE v_alert_created BOOLEAN DEFAULT FALSE;
    DECLARE v_location_risk_threshold TINYINT UNSIGNED;

    SELECT risk_score INTO v_location_risk FROM locations WHERE location_id=NEW.location_id;
    SELECT rule_id,threshold_amount,is_active
    INTO v_rule_id,v_threshold_amount,v_rule_active
    FROM risk_rules WHERE rule_code='HIGH_AMOUNT';

    IF v_rule_active AND NEW.amount >= v_threshold_amount THEN
        SET v_severity='KRITIK';
        INSERT INTO fraud_alerts(transaction_id,rule_id,alert_type,severity,risk_score,status)
        VALUES(NEW.transaction_id,v_rule_id,'YUKSEK_TUTAR',v_severity,NEW.risk_score,'ACIK');
        SET v_alert_created=TRUE;
    END IF;

    IF NOT v_alert_created THEN
        SELECT rule_id,threshold_count,minutes_window,is_active
        INTO v_rule_id,v_threshold_count,v_minutes_window,v_rule_active
        FROM risk_rules WHERE rule_code='QUICK_HIGH_COUNT';
        SELECT COUNT(*) INTO v_count
        FROM transactions
        WHERE account_id=NEW.account_id
          AND transaction_time >= DATE_SUB(NEW.transaction_time,INTERVAL v_minutes_window MINUTE)
          AND transaction_time <= NEW.transaction_time
          AND status IN ('ONAYLANDI','BEKLEMEDE');
        IF v_rule_active AND v_count >= v_threshold_count THEN
            SET v_severity='YUKSEK';
            INSERT INTO fraud_alerts(transaction_id,rule_id,alert_type,severity,risk_score,status)
            VALUES(NEW.transaction_id,v_rule_id,'KISA_SUREDE_COK_ISLEM',v_severity,NEW.risk_score,'ACIK');
            SET v_alert_created=TRUE;
        END IF;
    END IF;

    IF NOT v_alert_created THEN
        SELECT rule_id,threshold_risk_score,is_active
        INTO v_rule_id,v_location_risk_threshold,v_rule_active
        FROM risk_rules WHERE rule_code='HIGH_RISK_LOCATION';
        IF v_rule_active AND v_location_risk >= v_location_risk_threshold THEN
            SET v_severity='KRITIK';
            INSERT INTO fraud_alerts(transaction_id,rule_id,alert_type,severity,risk_score,status)
            VALUES(NEW.transaction_id,v_rule_id,'YUKSEK_RISKLI_LOKASYON',v_severity,NEW.risk_score,'ACIK');
            SET v_alert_created=TRUE;
        END IF;
    END IF;

    IF NOT v_alert_created THEN
        SELECT rule_id,threshold_amount,threshold_count,minutes_window,is_active
        INTO v_rule_id,v_threshold_amount,v_threshold_count,v_minutes_window,v_rule_active
        FROM risk_rules WHERE rule_code='LOCATION_CHANGE';
        SELECT COUNT(*) INTO v_other_location_count
        FROM transactions
        WHERE account_id=NEW.account_id
          AND location_id<>NEW.location_id
          AND transaction_time >= DATE_SUB(NEW.transaction_time,INTERVAL v_minutes_window MINUTE)
          AND (
              transaction_time < NEW.transaction_time
              OR (transaction_time = NEW.transaction_time AND transaction_id < NEW.transaction_id)
          )
          AND status IN ('ONAYLANDI','BEKLEMEDE');
        IF v_rule_active
            AND v_other_location_count >= GREATEST(v_threshold_count - 1,1)
            AND NEW.amount >= v_threshold_amount THEN
            SET v_severity='YUKSEK';
            INSERT INTO fraud_alerts(transaction_id,rule_id,alert_type,severity,risk_score,status)
            VALUES(NEW.transaction_id,v_rule_id,'FARKLI_LOKASYON',v_severity,NEW.risk_score,'ACIK');
            SET v_alert_created=TRUE;
        END IF;
    END IF;

    IF NOT v_alert_created THEN
        SELECT rule_id,threshold_amount,is_active INTO v_rule_id,v_threshold_amount,v_rule_active
        FROM risk_rules WHERE rule_code='NEW_MERCHANT';
        SELECT is_trusted INTO v_merchant_trusted FROM merchants WHERE merchant_id=NEW.merchant_id;
        IF v_rule_active AND NEW.amount >= v_threshold_amount AND NOT v_merchant_trusted THEN
            SET v_severity='ORTA';
            INSERT INTO fraud_alerts(transaction_id,rule_id,alert_type,severity,risk_score,status)
            VALUES(NEW.transaction_id,v_rule_id,'GUVENILMEYEN_SATICI',v_severity,NEW.risk_score,'ACIK');
        END IF;
    END IF;
END //

CREATE TRIGGER trg_alert_status_history
AFTER UPDATE ON fraud_alerts
FOR EACH ROW
BEGIN
    IF OLD.status <> NEW.status THEN
        INSERT INTO alert_status_history(alert_id,old_status,new_status,changed_by,note)
        VALUES(NEW.alert_id,OLD.status,NEW.status,COALESCE(NEW.resolved_by,'Sistem'),COALESCE(NEW.resolution_note,'Durum guncellendi'));
    END IF;
END //

CREATE TRIGGER trg_transaction_audit
AFTER UPDATE ON transactions
FOR EACH ROW
BEGIN
    IF OLD.status <> NEW.status OR OLD.risk_score <> NEW.risk_score THEN
        INSERT INTO transaction_audit(transaction_id,operation_type,old_status,new_status,old_risk_score,new_risk_score)
        VALUES(NEW.transaction_id,'GUNCELLEME',OLD.status,NEW.status,OLD.risk_score,NEW.risk_score);
    END IF;
END //

DELIMITER ;

INSERT INTO fraud_alerts(transaction_id,rule_id,alert_type,severity,risk_score,status)
SELECT t.transaction_id,r.rule_id,'YUKSEK_TUTAR','KRITIK',t.risk_score,'ACIK'
FROM transactions t
JOIN risk_rules r ON r.rule_code='HIGH_AMOUNT' AND r.is_active=TRUE
WHERE t.amount >= r.threshold_amount;

CREATE VIEW vw_suspect_transactions AS
SELECT t.transaction_id,t.transaction_time,u.full_name,a.iban,m.merchant_name,
       l.city,l.country,t.amount,t.status,t.risk_score,
       COALESCE((SELECT GROUP_CONCAT(DISTINCT f.alert_type ORDER BY f.alert_type SEPARATOR ', ')
                 FROM fraud_alerts f WHERE f.transaction_id=t.transaction_id),'-') AS alert_type
FROM transactions t
JOIN accounts a ON a.account_id=t.account_id
JOIN users u ON u.user_id=a.user_id
JOIN merchants m ON m.merchant_id=t.merchant_id
JOIN locations l ON l.location_id=t.location_id
WHERE t.risk_score >= 40 OR EXISTS (
    SELECT 1 FROM fraud_alerts f WHERE f.transaction_id=t.transaction_id
);

CREATE VIEW vw_open_alerts AS
SELECT f.alert_id,f.alert_type,f.severity,f.risk_score,f.status,f.created_at,
       t.transaction_id,t.amount,u.full_name,m.merchant_name,l.city,l.country
FROM fraud_alerts f
JOIN transactions t ON t.transaction_id=f.transaction_id
JOIN accounts a ON a.account_id=t.account_id
JOIN users u ON u.user_id=a.user_id
JOIN merchants m ON m.merchant_id=t.merchant_id
JOIN locations l ON l.location_id=t.location_id
WHERE f.status IN ('ACIK','INCELENIYOR');

CREATE VIEW vw_user_risk_summary AS
SELECT u.user_id,u.full_name,u.risk_level,
       COALESCE(t.toplam_islem,0) AS toplam_islem,
       COALESCE(f.toplam_alarm,0) AS toplam_alarm,
       COALESCE(t.toplam_tutar,0) AS toplam_tutar,
       COALESCE(t.en_yuksek_risk,0) AS en_yuksek_risk
FROM users u
LEFT JOIN (
    SELECT a.user_id,COUNT(t.transaction_id) AS toplam_islem,
           SUM(t.amount) AS toplam_tutar,MAX(t.risk_score) AS en_yuksek_risk
    FROM accounts a
    JOIN transactions t ON t.account_id=a.account_id
    GROUP BY a.user_id
) t ON t.user_id=u.user_id
LEFT JOIN (
    SELECT a.user_id,COUNT(f.alert_id) AS toplam_alarm
    FROM accounts a
    JOIN transactions t ON t.account_id=a.account_id
    JOIN fraud_alerts f ON f.transaction_id=t.transaction_id
    GROUP BY a.user_id
) f ON f.user_id=u.user_id;
