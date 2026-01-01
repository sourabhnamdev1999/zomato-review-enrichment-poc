# src/extract/playstore_extractor.py

from google_play_scraper import reviews, Sort
from utils.logger import get_logger

logger = get_logger(__name__)

def extract_playstore_reviews(app_id: str, count: int):
    logger.info("Starting Play Store extraction")

    result, _ = reviews(
        app_id=app_id,
        lang="en",
        country="in",
        sort=Sort.NEWEST,
        count=count
    )

    extracted = []

    for r in result:
        extracted.append({
            "review_id": r.get("reviewId"),
            "user_name": r.get("userName"),
            "review_text": r.get("content"),
            "rating": r.get("score"),
            "review_date": str(r.get("at")),
            "source": "PlayStore"
        })

    logger.info(f"Extracted {len(extracted)} reviews")
    return extracted
