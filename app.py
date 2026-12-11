import os
import secrets
from decimal import Decimal, InvalidOperation

import mysql.connector
from dotenv import load_dotenv
from flask import Flask, flash, redirect, render_template, request, url_for

load_dotenv()

app = Flask(__name__)
app.secret_key = os.getenv("SECRET_KEY") or secrets.token_hex(32)

DISPLAY_LABELS = {
    "DUSUK": "Düşük",
    "ORTA": "Orta",
    "YUKSEK": "Yüksek",
    "KRITIK": "Kritik",
    "AKTIF": "Aktif",
    "PASIF": "Pasif",
    "BLOKE": "Bloke",
    "BEKLEMEDE": "Beklemede",
    "ONAYLANDI": "Onaylandı",
    "REDDEDILDI": "Reddedildi",
    "IPTAL": "İptal",
    "ACIK": "Açık",
    "INCELENIYOR": "İnceleniyor",
    "KAPALI": "Kapalı",
    "YUKSEK_TUTAR": "Yüksek tutar",
    "KISA_SUREDE_COK_ISLEM": "Kısa sürede çok işlem",
    "YUKSEK_RISKLI_LOKASYON": "Yüksek riskli konum",
    "FARKLI_LOKASYON": "Farklı konum",
    "GUVENILMEYEN_SATICI": "Güvenilmeyen satıcı",
}


@app.template_filter("turkce_etiket")
def turkce_etiket(value):
    if not isinstance(value, str):
        return value
    labels = (label.strip() for label in value.split(","))
    return ", ".join(DISPLAY_LABELS.get(label, label) for label in labels)


def get_connection():
    return mysql.connector.connect(
        host=os.getenv("DB_HOST", "127.0.0.1"),
        port=int(os.getenv("DB_PORT", "3306")),
        database=os.getenv("DB_NAME", "fraud_db"),
        user=os.getenv("DB_USER", "fraud_app"),
        password=os.getenv("DB_PASSWORD", "fraud_pass"),
        charset="utf8mb4",
        connection_timeout=5,
    )


def fetch_all(query, params=None):
    connection = get_connection()
    try:
        cursor = connection.cursor(dictionary=True)
        cursor.execute(query, params or ())
        return cursor.fetchall()
    finally:
        connection.close()


def database_error_message(error):
    if error.sqlstate == "45000":
        return error.msg
    return "Veritabanı işlemi tamamlanamadı. Ayrıntı için uygulama terminalini kontrol edin."


@app.errorhandler(mysql.connector.Error)
def handle_database_error(error):
    app.logger.exception("Database request failed")
    return render_template("error.html"), 503


@app.route("/")
def dashboard():
    summary = fetch_all(
        """
        SELECT
            (SELECT COUNT(*) FROM users) AS user_count,
            (SELECT COUNT(*) FROM transactions) AS transaction_count,
            (SELECT COUNT(*) FROM fraud_alerts WHERE status IN ('ACIK','INCELENIYOR')) AS open_alert_count,
            (SELECT COALESCE(SUM(amount),0) FROM transactions) AS total_amount
        """
    )[0]
    alerts = fetch_all(
        """
        SELECT alert_id, alert_type, severity, risk_score, status, created_at,
               full_name, amount, merchant_name, city
        FROM vw_open_alerts
        ORDER BY created_at DESC
        LIMIT 10
        """
    )
    return render_template("dashboard.html", summary=summary, alerts=alerts)


@app.route("/transactions")
def transactions():
    rows = fetch_all(
        """
        SELECT t.transaction_id,t.transaction_time,u.full_name,m.merchant_name,l.city,
               t.amount,t.status,t.risk_score
        FROM transactions t
        JOIN accounts a ON a.account_id=t.account_id
        JOIN users u ON u.user_id=a.user_id
        JOIN merchants m ON m.merchant_id=t.merchant_id
        JOIN locations l ON l.location_id=t.location_id
        ORDER BY t.transaction_time DESC
        """
    )
    accounts = fetch_all(
        """
        SELECT a.account_id,a.iban,u.user_id,u.full_name
        FROM accounts a JOIN users u ON u.user_id=a.user_id
        WHERE a.status='AKTIF' AND u.status='AKTIF'
        ORDER BY u.full_name,a.account_id
        """
    )
    cards = fetch_all(
        """
        SELECT c.card_id,c.card_number_masked,c.account_id
        FROM cards c
        JOIN accounts a ON a.account_id=c.account_id
        JOIN users u ON u.user_id=a.user_id
        WHERE c.status='AKTIF' AND a.status='AKTIF' AND u.status='AKTIF'
        """
    )
    merchants = fetch_all("SELECT merchant_id,merchant_name FROM merchants")
    locations = fetch_all("SELECT location_id,city,country FROM locations")
    return render_template(
        "transactions.html",
        rows=rows,
        accounts=accounts,
        cards=cards,
        merchants=merchants,
        locations=locations,
    )


@app.route("/transactions/add", methods=["POST"])
def add_transaction():
    try:
        amount = Decimal(request.form["amount"])
        if not amount.is_finite() or amount <= 0:
            raise ValueError("amount must be positive")
        parameters = (
            int(request.form["account_id"]),
            int(request.form["card_id"]),
            int(request.form["merchant_id"]),
            int(request.form["location_id"]),
            amount,
            request.form.get("description", "").strip(),
        )
    except (KeyError, ValueError, InvalidOperation):
        flash("Lütfen geçerli hesap, kart, mağaza, lokasyon ve tutar bilgileri girin.", "danger")
        return redirect(url_for("transactions"))

    connection = get_connection()
    try:
        cursor = connection.cursor()
        cursor.callproc("sp_create_transaction", parameters)
        connection.commit()
        flash("İşlem başarıyla kaydedildi.", "success")
    except mysql.connector.Error as error:
        connection.rollback()
        if error.sqlstate == "45000":
            app.logger.info("Transaction rejected by a business rule: %s", error.msg)
        else:
            app.logger.exception("Transaction could not be created")
        flash(database_error_message(error), "danger")
    finally:
        connection.close()
    return redirect(url_for("transactions"))


@app.route("/alerts")
def alerts():
    rows = fetch_all(
        """
        SELECT alert_id,alert_type,severity,risk_score,status,created_at,
               transaction_id,amount,full_name,merchant_name,city,country
        FROM vw_open_alerts
        ORDER BY created_at DESC
        """
    )
    return render_template("alerts.html", rows=rows)


@app.route("/alerts/<int:alert_id>/review", methods=["POST"])
def review_alert(alert_id):
    new_status = request.form.get("status", "")
    if new_status not in {"ACIK", "INCELENIYOR", "ONAYLANDI", "KAPALI"}:
        flash("Geçersiz alarm durumu seçildi.", "danger")
        return redirect(url_for("alerts"))

    connection = get_connection()
    try:
        cursor = connection.cursor()
        cursor.callproc(
            "sp_review_alert",
            (
                alert_id,
                new_status,
                request.form.get("resolver", "Yetkili").strip(),
                request.form.get("note", "").strip(),
            ),
        )
        connection.commit()
        flash("Alarm durumu güncellendi.", "success")
    except mysql.connector.Error as error:
        connection.rollback()
        if error.sqlstate == "45000":
            app.logger.info("Alert review rejected by a business rule: %s", error.msg)
        else:
            app.logger.exception("Alert could not be reviewed")
        flash(database_error_message(error), "danger")
    finally:
        connection.close()
    return redirect(url_for("alerts"))


@app.route("/reports")
def reports():
    risk_users = fetch_all(
        "SELECT * FROM vw_user_risk_summary ORDER BY en_yuksek_risk DESC, toplam_alarm DESC"
    )
    suspect = fetch_all(
        "SELECT * FROM vw_suspect_transactions ORDER BY transaction_time DESC"
    )
    return render_template("reports.html", risk_users=risk_users, suspect=suspect)


if __name__ == "__main__":
    debug = os.getenv("FLASK_DEBUG", "0").lower() in {"1", "true", "yes"}
    app.run(
        host=os.getenv("FLASK_HOST", "127.0.0.1"),
        port=int(os.getenv("PORT", "5000")),
        debug=debug,
    )
