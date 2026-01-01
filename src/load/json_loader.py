import json
from datetime import datetime
from utils.logger import get_logger

logger = get_logger(__name__)

def save_json(data: list, file_path: str):
    payload = {
        "source": "PlayStore",
        "extracted_at": datetime.utcnow().isoformat(),
        "count": len(data),
        "reviews": data
    }

    with open(file_path, "w", encoding="utf-8") as f:
        json.dump(payload, f, indent=4, ensure_ascii=False)

    logger.info(f"Data written to {file_path}")
