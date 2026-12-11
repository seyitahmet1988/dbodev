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
    TRANSACTIONS ||--o{ TRANSACTION_DEVICES : uses
    USER_DEVICES ||--o{ TRANSACTION_DEVICES : recorded_for

    USERS { bigint user_id PK string full_name string email enum risk_level enum status }
    ACCOUNTS { bigint account_id PK bigint user_id FK string iban decimal balance decimal daily_limit }
    CARDS { bigint card_id PK bigint account_id FK string card_number_masked enum status }
    MERCHANT_CATEGORIES { smallint category_id PK string category_name }
    MERCHANTS { bigint merchant_id PK smallint category_id FK string merchant_name boolean is_trusted }
    LOCATIONS { bigint location_id PK string city string country tinyint risk_score }
    RISK_RULES { smallint rule_id PK string rule_code decimal threshold_amount tinyint threshold_risk_score tinyint score_weight }
    TRANSACTIONS { bigint transaction_id PK bigint account_id FK bigint card_id FK bigint merchant_id FK bigint location_id FK decimal amount enum status tinyint risk_score }
    FRAUD_ALERTS { bigint alert_id PK bigint transaction_id FK smallint rule_id FK enum severity enum status }
    ALERT_STATUS_HISTORY { bigint history_id PK bigint alert_id FK string old_status string new_status }
    TRANSACTION_AUDIT { bigint audit_id PK bigint transaction_id FK string operation_type }
    USER_DEVICES { bigint device_id PK bigint user_id FK enum device_type boolean is_trusted }
    TRANSACTION_DEVICES { bigint transaction_id PK FK bigint device_id PK FK }
```

## Normalizasyon

- **1NF:** Her alan atomik ve tekrar eden grup yoktur.
- **2NF:** Birincil anahtara tamamen bağlı alanlar tabloda ayrılmıştır.
- **3NF:** Kullanıcı bilgisi `users`, hesap bilgisi `accounts`, kart bilgisi `cards` ve satıcı bilgisi `merchants` içinde tutulur; türetilmiş alanlar dışında geçişli bağımlılık bulunmaz.

## Temel iş kurallar

1. Her hesap bir kullanıcıya, her kart bir hesaba bağlıdır.
2. İşlem tutarı sıfırdan büyük olmalıdır; kullanıcı ve hesap aktif, kart aktif ve süresi dolmamış olmalıdır.
3. Bakiye yetersizliği veya günlük limit aşımı halinde `sp_create_transaction` işlemi geri alır.
4. Aktif `HIGH_AMOUNT` kuralındaki eşiğe ulaşan işlemler alarm oluşturur.
5. Yüksek riskli lokasyon, kısa zaman aralığında farklı lokasyon veya hızlı işlem serisi alarm oluşturabilir.
6. Onaylanan işlem bakiyeyi azaltır; yüksek risk puanlı işlem inceleme için beklemede kalır.
