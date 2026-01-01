# tests/test_review_cleaner.py

from src.transform.review_cleaner import redact_pii

def test_email_redaction():
    text = "Contact me at test@gmail.com"
    assert "[REDACTED_EMAIL]" in redact_pii(text)

def test_phone_redaction():
    text = "My number is 9876543210"
    assert "[REDACTED_PHONE]" in redact_pii(text)
