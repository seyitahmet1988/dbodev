USE fraud_db;

INSERT INTO users (full_name,email,phone,risk_level,status) VALUES
('Elif Kaya','elif.kaya@example.com','0530 111 2233','DUSUK','AKTIF'),
('Mehmet Demir','mehmet.demir@example.com','0532 222 3344','ORTA','AKTIF'),
('Zeynep Aydin','zeynep.aydin@example.com','0533 333 4455','DUSUK','AKTIF'),
('Ali Yildirim','ali.yildirim@example.com','0534 444 5566','YUKSEK','AKTIF'),
('Defne Celik','defne.celik@example.com','0535 555 6677','ORTA','AKTIF'),
('Burak Ozkan','burak.ozkan@example.com','0536 666 7788','DUSUK','PASIF');

INSERT INTO accounts (user_id,iban,account_type,currency,balance,daily_limit,status) VALUES
(1,'TR000000000000000000000001','VADESIZ','TRY',18500,10000,'AKTIF'),
(1,'TR000000000000000000000002','VADELI','TRY',42000,20000,'AKTIF'),
(2,'TR000000000000000000000003','VADESIZ','TRY',9600,15000,'AKTIF'),
(3,'TR000000000000000000000004','VADESIZ','TRY',27300,12000,'AKTIF'),
(4,'TR000000000000000000000005','VADESIZ','TRY',3500,5000,'BLOKE'),
(5,'TR000000000000000000000006','ISLETME','TRY',65000,50000,'AKTIF');

INSERT INTO cards (account_id,card_number_masked,card_type,expiration_month,expiration_year,status) VALUES
(1,'**** **** **** 1001','DEBIT',10,2028,'AKTIF'),
(2,'**** **** **** 1002','CREDIT',12,2029,'AKTIF'),
(3,'**** **** **** 2001','DEBIT',6,2028,'AKTIF'),
(4,'**** **** **** 3001','DEBIT',9,2027,'AKTIF'),
(5,'**** **** **** 4001','CREDIT',3,2028,'BLOKE'),
(6,'**** **** **** 5001','CREDIT',11,2029,'AKTIF');

INSERT INTO merchant_categories (category_name) VALUES
('Market'),('Elektronik'),('Seyahat'),('Yemek'),('Spor'),('Luks Tuketim'),('Egitim');

INSERT INTO merchants (category_id,merchant_name,mcc_code,is_trusted) VALUES
(1,'Karadeniz Market','5411',TRUE),
(2,'Teknoloji Magazasi','5732',TRUE),
(3,'Hava Yollari','4511',TRUE),
(4,'Trabzon Lezzet','5812',TRUE),
(5,'Spor Merkezi','7997',TRUE),
(6,'Luxury World','5944',FALSE),
(7,'Universite Kurslari','8299',TRUE);

INSERT INTO locations (city,district,country,risk_score) VALUES
('Trabzon','Ortahisar','Turkiye',5),
('Istanbul','Kadikoy','Turkiye',15),
('Ankara','Cankaya','Turkiye',10),
('Dubai','Downtown','Birlesik Arap Emirlikleri',75),
('Londra','Westminster','Ingiltere',45),
('Berlin','Mitte','Almanya',35);

INSERT INTO risk_rules (rule_code,rule_name,description,threshold_amount,threshold_count,minutes_window,score_weight,is_active) VALUES
('HIGH_AMOUNT','Yuksek Tutar','Tek islemin belirlenen tutarin ustunde olmasi',50000,1,30,70,TRUE),
('QUICK_HIGH_COUNT','Kisa Surede Cok Islem','Belirli surede anormal islem sayisi',1000,5,10,60,TRUE),
('LOCATION_CHANGE','Farkli Lokasyon','Kisa surede farkli lokasyondan islem',5000,2,60,55,TRUE),
('DAILY_LIMIT','Gunluk Limit','Gunluk islem tutarinin hesap limitini gecmesi',10000,1,1440,65,TRUE),
('NEW_MERCHANT','Yeni Satici','Guvenilmeyen satici kullaniminda alarm',500,1,30,35,TRUE);

INSERT INTO user_devices (user_id,device_type,device_name,ip_address,is_trusted,last_seen_at) VALUES
(1,'MOBIL','Elif-Iphone','10.0.0.11',TRUE,'2026-12-10 14:00:00'),
(1,'WEB','Elif-Laptop','10.0.0.12',TRUE,'2026-12-10 13:30:00'),
(2,'MOBIL','Mehmet-Samsung','10.0.0.21',TRUE,'2026-12-10 12:00:00'),
(3,'WEB','Zeynep-PC','10.0.0.31',TRUE,'2026-12-10 11:00:00'),
(4,'ATM','Ali-ATM-Kart','10.0.0.41',FALSE,'2026-12-10 10:00:00'),
(5,'MOBIL','Defne-Android','10.0.0.51',TRUE,'2026-12-10 09:00:00');

INSERT INTO transactions (account_id,card_id,merchant_id,location_id,transaction_type,amount,currency,transaction_time,status,description,risk_score) VALUES
(1,1,1,1,'SATIS',1250.00,'TRY','2026-12-10 09:10:00','ONAYLANDI','Gida alisverisi',10),
(1,1,4,1,'SATIS',480.50,'TRY','2026-12-10 09:40:00','ONAYLANDI','Restoran',8),
(3,3,2,2,'SATIS',18500.00,'TRY','2026-12-10 10:15:00','ONAYLANDI','Elektronik urun',40),
(4,4,3,3,'SATIS',32500.00,'TRY','2026-12-10 10:20:00','ONAYLANDI','Ucak bileti',45),
(5,5,6,4,'SATIS',72500.00,'TRY','2026-12-10 10:25:00','BEKLEMEDE','Olağandışı luks satin alma',82),
(6,6,7,1,'SATIS',950.00,'TRY','2026-12-10 11:00:00','ONAYLANDI','Egitim odevi',5),
(2,2,3,2,'SATIS',62000.00,'TRY','2026-12-10 11:10:00','REDDEDILDI','Yabanci online rezervasyon',75),
(3,3,1,2,'SATIS',2100.00,'TRY','2026-12-10 11:20:00','ONAYLANDI','Market',20),
(4,4,6,5,'ONLINE',95000.00,'TRY','2026-12-10 11:30:00','BEKLEMEDE','Yurt disi online islem',88),
(1,1,5,1,'SATIS',350.00,'TRY','2026-12-10 12:00:00','ONAYLANDI','Spor uyelik',6);

INSERT INTO transaction_devices (transaction_id,device_id) VALUES
(1,1),(2,1),(3,3),(4,4),(5,5),(6,6),(7,2),(8,3),(9,4),(10,1);

DELIMITER //

CREATE FUNCTION fn_hesap_gunluk_harcama(p_account_id BIGINT)
RETURNS DECIMAL(15,2)
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_total DECIMAL(15,2);
    SELECT COALESCE(SUM(amount),0)
    INTO v_total
    FROM transactions
    WHERE account_id = p_account_id
      AND DATE(transaction_time) = CURDATE()
      AND status <> 'IPTAL';
    RETURN v_total;
END //

CREATE FUNCTION fn_risk_puani(p_amount DECIMAL(15,2), p_location_risk TINYINT, p_merchant_trusted BOOLEAN)
RETURNS TINYINT
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_score TINYINT DEFAULT 0;
    IF p_amount >= 50000 THEN SET v_score = v_score + 70;
    ELSEIF p_amount >= 10000 THEN SET v_score = v_score + 40;
    ELSEIF p_amount >= 5000 THEN SET v_score = v_score + 20;
    END IF;
    SET v_score = v_score + p_location_risk;
    IF p_merchant_trusted = FALSE THEN SET v_score = v_score + 15; END IF;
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
    DECLARE v_card_status VARCHAR(20);
    DECLARE v_location_risk TINYINT;
    DECLARE v_trusted BOOLEAN;
    DECLARE v_score TINYINT;
    DECLARE v_status VARCHAR(20);

    SELECT daily_limit,balance INTO v_limit,v_balance FROM accounts WHERE account_id=p_account_id;
    SELECT status INTO v_card_status FROM cards WHERE card_id=p_card_id AND account_id=p_account_id;
    SELECT risk_score INTO v_location_risk FROM locations WHERE location_id=p_location_id;
    SELECT is_trusted INTO v_trusted FROM merchants WHERE merchant_id=p_merchant_id;

    IF v_card_status IS NULL THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Kart hesapla eslesmiyor';
    ELSEIF v_card_status <> 'AKTIF' THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Kart aktif degil';
    ELSEIF p_amount > v_balance THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Yetersiz bakiye';
    ELSEIF fn_hesap_gunluk_harcama(p_account_id) + p_amount > v_limit THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Gunluk limit asildi';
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
    END IF;
END //

CREATE PROCEDURE sp_review_alert(
    IN p_alert_id BIGINT,
    IN p_new_status VARCHAR(20),
    IN p_resolver VARCHAR(100),
    IN p_note VARCHAR(255)
)
BEGIN
    IF p_new_status NOT IN ('ACIK','INCELENIYOR','ONAYLANDI','KAPALI') THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Gecersiz alarm durumu';
    END IF;
    UPDATE fraud_alerts
    SET status=p_new_status,resolved_by=p_resolver,resolution_note=p_note
    WHERE alert_id=p_alert_id;
END //

CREATE PROCEDURE sp_daily_fraud_report(IN p_date DATE)
BEGIN
    SELECT
        DATE(t.transaction_time) AS rapor_tarihi,
        COUNT(*) AS toplam_islem,
        COUNT(f.alert_id) AS alarm_sayisi,
        COALESCE(SUM(t.amount),0) AS toplam_tutar,
        COALESCE(SUM(CASE WHEN f.status='ACIK' THEN 1 ELSE 0 END),0) AS acik_alarm
    FROM transactions t
    LEFT JOIN fraud_alerts f ON f.transaction_id=t.transaction_id
    WHERE DATE(t.transaction_time)=p_date
    GROUP BY DATE(t.transaction_time);
END //

CREATE TRIGGER trg_transaction_risk_after_insert
AFTER INSERT ON transactions
FOR EACH ROW
BEGIN
    DECLARE v_rule_id SMALLINT;
    DECLARE v_severity VARCHAR(20);
    DECLARE v_location_risk TINYINT;
    DECLARE v_count SMALLINT;

    SELECT risk_score INTO v_location_risk FROM locations WHERE location_id=NEW.location_id;
    SELECT COUNT(*) INTO v_count
    FROM transactions
    WHERE account_id=NEW.account_id
      AND transaction_time >= DATE_SUB(NEW.transaction_time,INTERVAL 10 MINUTE)
      AND transaction_time <= NEW.transaction_time;

    IF NEW.amount >= 50000 THEN
        SELECT rule_id INTO v_rule_id FROM risk_rules WHERE rule_code='HIGH_AMOUNT';
        SET v_severity='KRITIK';
        INSERT INTO fraud_alerts(transaction_id,rule_id,alert_type,severity,risk_score,status)
        VALUES(NEW.transaction_id,v_rule_id,'YUKSEK_TUTAR',v_severity,NEW.risk_score,'ACIK');
    ELSEIF v_count >= 5 THEN
        SELECT rule_id INTO v_rule_id FROM risk_rules WHERE rule_code='QUICK_HIGH_COUNT';
        SET v_severity='YUKSEK';
        INSERT INTO fraud_alerts(transaction_id,rule_id,alert_type,severity,risk_score,status)
        VALUES(NEW.transaction_id,v_rule_id,'KISA_SUREDE_COK_ISLEM',v_severity,NEW.risk_score,'ACIK');
    ELSEIF v_location_risk >= 70 THEN
        SELECT rule_id INTO v_rule_id FROM risk_rules WHERE rule_code='LOCATION_CHANGE';
        SET v_severity='KRITIK';
        INSERT INTO fraud_alerts(transaction_id,rule_id,alert_type,severity,risk_score,status)
        VALUES(NEW.transaction_id,v_rule_id,'YUKSEK_RISKLI_LOKASYON',v_severity,NEW.risk_score,'ACIK');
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

CREATE VIEW vw_suspect_transactions AS
SELECT t.transaction_id,t.transaction_time,u.full_name,a.iban,m.merchant_name,
       l.city,l.country,t.amount,t.status,t.risk_score,COALESCE(f.alert_type,'-') AS alert_type
FROM transactions t
JOIN accounts a ON a.account_id=t.account_id
JOIN users u ON u.user_id=a.user_id
JOIN merchants m ON m.merchant_id=t.merchant_id
JOIN locations l ON l.location_id=t.location_id
LEFT JOIN fraud_alerts f ON f.transaction_id=t.transaction_id
WHERE t.risk_score >= 40 OR f.alert_id IS NOT NULL;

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
       COUNT(DISTINCT t.transaction_id) AS toplam_islem,
       COUNT(DISTINCT f.alert_id) AS toplam_alarm,
       COALESCE(SUM(t.amount),0) AS toplam_tutar,
       COALESCE(MAX(t.risk_score),0) AS en_yuksek_risk
FROM users u
JOIN accounts a ON a.user_id=u.user_id
LEFT JOIN transactions t ON t.account_id=a.account_id
LEFT JOIN fraud_alerts f ON f.transaction_id=t.transaction_id
GROUP BY u.user_id,u.full_name,u.risk_level;
