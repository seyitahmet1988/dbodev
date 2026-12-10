# Varlık-İlişki Diyagramı

```mermaid
erDiagram
    USERS ||--o{ ACCOUNTS : owns
    ACCOUNTS ||--o{ CARDS : has
    ACCOUNTS ||--o{ TRANSACTIONS : contains
    CARDS ||--o{ TRANSACTIONS : performs
    MERCHANT_CATEGORIES ||--o{ MERCHANTS : classifies
    MERCHANTS ||--o{ TRANSACTIONS : receives
    LOCATIONS ||--o{ TRANSACTIONS : originates
    TRANSACTIONS ||--o{ FRAUD_ALERTS : generates
    RISK_RULES ||--o{ FRAUD_ALERTS : matches
    FRAUD_ALERTS ||--o{ ALERT_STATUS_HISTORY : tracks
    TRANSACTIONS ||--o{ TRANSACTION_AUDIT : audited_by
    USERS ||--o{ USER_DEVICES : uses
    TRANSACTIONS }o--o{ USER_DEVICES : device_pair

    USERS { bigint user_id PK string full_name string email enum risk_level enum status }
    ACCOUNTS { bigint account_id PK bigint user_id FK string iban decimal balance decimal daily_limit }
    CARDS { bigint card_id PK bigint account_id FK string card_number_masked enum status }
    MERCHANT_CATEGORIES { smallint category_id PK string category_name }
    MERCHANTS { bigint merchant_id PK smallint category_id FK string merchant_name boolean is_trusted }
    LOCATIONS { bigint location_id PK string city string country tinyint risk_score }
    RISK_RULES { smallint rule_id PK string rule_code decimal threshold_amount tinyint score_weight }
    TRANSACTIONS { bigint transaction_id PK bigint account_id FK bigint card_id FK bigint merchant_id FK bigint location_id FK decimal amount enum status tinyint risk_score }
    FRAUD_ALERTS { bigint alert_id PK bigint transaction_id FK smallint rule_id FK enum severity enum status }
    ALERT_STATUS_HISTORY { bigint history_id PK bigint alert_id FK string old_status string new_status }
    TRANSACTION_AUDIT { bigint audit_id PK bigint transaction_id FK string operation_type }
    USER_DEVICES { bigint device_id PK bigint user_id FK enum device_type boolean is_trusted }
```

## Normalizasyon

- **1NF:** Her alan atomik ve tekrar eden grup yoktur.
- **2NF:** Birincil anahtara tamamen bağlı alanlar tabloda ayrılmıştır.
- **3NF:** Kullanıcı bilgisi `users`, hesap bilgisi `accounts`, kart bilgisi `cards` ve satıcı bilgisi `merchants` içinde tutulur; türetilmiş alanlar dışında geçişli bağımlılık bulunmaz.

## Temel iş kurallar

1. Her hesap bir kullanıcıya ait olmak zorundadır.
2. Her kart bir hesaba ait olmak zorundadır.
3. İşlem tutarı 0'dan büyük olmalıdır.
4. 50.000 TRY ve üzerindeki işlemler kritik alarm oluşturur.
5. Yüksek riskli lokasyonlarda özel alarm üretilir.
6. 10 dakikada en az 5 işlem olması hızlı işlem alarmı üretir.
7. Günlük limit aşılırsa `sp_create_transaction` işlemden hata döndürür.
8. Yüksek riskli işlem onay beklemede tutulabilir.
