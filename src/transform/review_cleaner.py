# src/transform/review_cleaner.py

import re
from utils.logger import get_logger

logger = get_logger(__name__)

EMAIL_REGEX = r"\S+@\S+"
PHONE_REGEX = r"\b\d{10}\b"

def redact_pii(text: str) -> str:
    if not text:
        return ""

    text = re.sub(EMAIL_REGEX, "[REDACTED_EMAIL]", text)
    text = re.sub(PHONE_REGEX, "[REDACTED_PHONE]", text)

    return text.strip()

def clean_reviews(reviews: list) -> list:
    logger.info("Starting review cleaning")

    cleaned = []
    for review in reviews:
        review["review_text"] = redact_pii(review.get("review_text"))
        cleaned.append(review)

    logger.info("Cleaning completed")
    return cleaned
