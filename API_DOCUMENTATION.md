# Zomato Review Enrichment API Documentation

## Base URL
```
http://localhost:8080
```

## Endpoints

### GET /api/reviews/enriched
Retrieves all enriched reviews with sentiment analysis and summaries.

**Response Format:**
```json
[
  {
    "reviewId": "string",
    "originalReview": "string",
    "summary": "string",
    "sentiment": "POSITIVE | NEGATIVE | NEUTRAL"
  }
]
```

**Example Response:**
```json
[
  {
    "reviewId": "359f31fa-ebac-405e-872b-06788183d3d4",
    "originalReview": "Great app for ordering food!",
    "summary": "Great app for ordering food!",
    "sentiment": "POSITIVE"
  }
]
```

**Status Codes:**
- `200` - Success
- `500` - Internal server error

---

### GET /api/reviews/sentiment-stats
Returns sentiment distribution statistics across all reviews.

**Response Format:**
```json
{
  "POSITIVE": number,
  "NEGATIVE": number,
  "NEUTRAL": number
}
```

**Example Response:**
```json
{
  "POSITIVE": 169,
  "NEGATIVE": 20,
  "NEUTRAL": 11
}
```

**Status Codes:**
- `200` - Success
- `500` - Internal server error

## Data Models

### Review (Input)
```json
{
  "review_id": "string",
  "user": "string",
  "review": "string",
  "rating": number,
  "review_date": "string",
  "source": "string"
}
```

### EnrichedReview (Output)
```json
{
  "reviewId": "string",
  "originalReview": "string",
  "summary": "string",
  "sentiment": "string"
}
```

## Sentiment Analysis Rules

- **POSITIVE**: Rating ≥ 4
- **NEGATIVE**: Rating ≤ 2
- **NEUTRAL**: Rating = 3

## Summary Generation

- Extracts the first sentence from the review text
- Removes trailing punctuation for cleaner output