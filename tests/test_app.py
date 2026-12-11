import unittest
from decimal import Decimal
from unittest.mock import patch

import app as fraud_app


class FakeCursor:
    def __init__(self):
        self.procedure = None

    def callproc(self, procedure, parameters):
        self.procedure = (procedure, parameters)


class FakeConnection:
    def __init__(self):
        self.fake_cursor = FakeCursor()
        self.committed = False
        self.rolled_back = False
        self.closed = False

    def cursor(self):
        return self.fake_cursor

    def commit(self):
        self.committed = True

    def rollback(self):
        self.rolled_back = True

    def close(self):
        self.closed = True


class FlaskRouteTests(unittest.TestCase):
    def setUp(self):
        fraud_app.app.config.update(TESTING=True)
        self.client = fraud_app.app.test_client()

    def test_pages_render_without_database_using_mocked_queries(self):
        def fake_fetch(query, params=None):
            if "AS user_count" in query:
                return [{
                    "user_count": 0,
                    "transaction_count": 0,
                    "open_alert_count": 0,
                    "total_amount": 0,
                }]
            return []

        with patch.object(fraud_app, "fetch_all", side_effect=fake_fetch):
            for path in ("/", "/transactions", "/alerts", "/reports"):
                with self.subTest(path=path):
                    self.assertEqual(self.client.get(path).status_code, 200)

    def test_transaction_form_shows_account_holder_and_iban(self):
        def fake_fetch(query, params=None):
            if "u.user_id,u.full_name" in query and "FROM accounts a" in query:
                return [
                    {
                        "account_id": 1,
                        "iban": "TR000000000000000000000001",
                        "user_id": 1,
                        "full_name": "Elif Kaya",
                    },
                    {
                        "account_id": 2,
                        "iban": "TR000000000000000000000002",
                        "user_id": 1,
                        "full_name": "Elif Kaya",
                    },
                ]
            return []

        with patch.object(fraud_app, "fetch_all", side_effect=fake_fetch):
            response = self.client.get("/transactions")

        self.assertEqual(response.status_code, 200)
        self.assertEqual(response.data.count(b'<optgroup label="Elif Kaya">'), 1)
        self.assertIn("TR000000000000000000000001".encode(), response.data)
        self.assertIn("TR000000000000000000000002".encode(), response.data)

    def test_invalid_transaction_amount_does_not_connect_to_database(self):
        form_data = {
            "account_id": "1",
            "card_id": "1",
            "merchant_id": "1",
            "location_id": "1",
            "amount": "0",
        }

        with patch.object(fraud_app, "get_connection") as get_connection:
            response = self.client.post("/transactions/add", data=form_data)

        self.assertEqual(response.status_code, 302)
        get_connection.assert_not_called()
        with self.client.session_transaction() as session:
            self.assertIn("geçerli", session["_flashes"][0][1].lower())

    def test_valid_transaction_calls_procedure_and_commits(self):
        connection = FakeConnection()
        form_data = {
            "account_id": "2",
            "card_id": "3",
            "merchant_id": "4",
            "location_id": "5",
            "amount": "12.50",
            "description": "Test transaction",
        }

        with patch.object(fraud_app, "get_connection", return_value=connection):
            response = self.client.post("/transactions/add", data=form_data)

        self.assertEqual(response.status_code, 302)
        self.assertEqual(connection.fake_cursor.procedure[0], "sp_create_transaction")
        self.assertEqual(connection.fake_cursor.procedure[1][4], Decimal("12.50"))
        self.assertTrue(connection.committed)
        self.assertFalse(connection.rolled_back)
        self.assertTrue(connection.closed)

    def test_invalid_alert_status_does_not_connect_to_database(self):
        with patch.object(fraud_app, "get_connection") as get_connection:
            response = self.client.post(
                "/alerts/1/review",
                data={"status": "NOT_A_STATUS"},
            )

        self.assertEqual(response.status_code, 302)
        get_connection.assert_not_called()

    def test_internal_status_codes_have_turkish_display_labels(self):
        self.assertEqual(fraud_app.turkce_etiket("REDDEDILDI"), "Reddedildi")
        self.assertEqual(fraud_app.turkce_etiket("YUKSEK_TUTAR"), "Yüksek tutar")
        self.assertEqual(
            fraud_app.turkce_etiket("YUKSEK_TUTAR, GUVENILMEYEN_SATICI"),
            "Yüksek tutar, Güvenilmeyen satıcı",
        )


if __name__ == "__main__":
    unittest.main()
