# src/main.py

from config.settings import (
    PLAYSTORE_APP_ID,
    REVIEW_COUNT,
    RAW_DATA_PATH,
    PROCESSED_DATA_PATH
)

from extract.playstore_extractor import extract_playstore_reviews
from transform.review_cleaner import clean_reviews
from load.json_loader import save_json
from utils.logger import get_logger

logger = get_logger(__name__)

def run_etl():
    logger.info("ETL started")

    raw_reviews = extract_playstore_reviews(
        PLAYSTORE_APP_ID,
        REVIEW_COUNT
    )

    save_json(raw_reviews, RAW_DATA_PATH)

    cleaned_reviews = clean_reviews(raw_reviews)

    save_json(cleaned_reviews, PROCESSED_DATA_PATH)

    logger.info("ETL completed successfully")

if __name__ == "__main__":
    run_etl()
