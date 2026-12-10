import os

import mysql.connector
from dotenv import load_dotenv
from flask import Flask, flash, redirect, render_template, request, url_for

load_dotenv()

app = Flask(__name__)
app.secret_key = os.getenv("SECRET_KEY", "geliştirme-anahtarı")


def get_connection():
    return mysql.connector.connect(
        host=os.getenv("DB_HOST", "127.0.0.1"),
        port=int(os.getenv("DB_PORT", "3306")),
        database=os.getenv("DB_NAME", "fraud_db"),
        user=os.getenv("DB_USER", "fraud_app"),
        password=os.getenv("DB_PASSWORD", "fraud_pass"),
        charset="utf8mb4",
    )


def fetch_all(query, params=None):
    connection = get_connection()
    try:
        cursor = connection.cursor(dictionary=True)
        cursor.execute(query, params or ())
        return cursor.fetchall()
    finally:
        connection.close()


def execute(query, params=None):
    connection = get_connection()
    try:
        cursor = connection.cursor()
        cursor.execute(query, params or ())
        connection.commit()
    finally:
        connection.close()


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
    accounts = fetch_all("SELECT account_id,iban FROM accounts WHERE status='AKTIF'")
    cards = fetch_all("SELECT card_id,card_number_masked,account_id FROM cards WHERE status='AKTIF'")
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
    connection = get_connection()
    try:
        cursor = connection.cursor()
        cursor.callproc(
            "sp_create_transaction",
            (
                int(request.form["account_id"]),
                int(request.form["card_id"]),
                int(request.form["merchant_id"]),
                int(request.form["location_id"]),
                request.form["amount"],
                request.form.get("description", ""),
            ),
        )
        connection.commit()
        flash("İşlem başarıyla kaydedildi.", "success")
    except mysql.connector.Error as error:
        connection.rollback()
        flash(str(error), "danger")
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
    connection = get_connection()
    try:
        cursor = connection.cursor()
        cursor.callproc(
            "sp_review_alert",
            (
                alert_id,
                request.form["status"],
                request.form.get("resolver", "Yetkili"),
                request.form.get("note", ""),
            ),
        )
        connection.commit()
        flash("Alarm durumu güncellendi.", "success")
    except mysql.connector.Error as error:
        connection.rollback()
        flash(str(error), "danger")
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
    app.run(host="0.0.0.0", port=5000, debug=True)
