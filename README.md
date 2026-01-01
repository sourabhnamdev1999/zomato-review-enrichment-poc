# Zomato Review ETL and Enrichment POC

A comprehensive Proof of Concept (POC) that demonstrates end-to-end processing of mobile app reviews, including data extraction, transformation, enrichment with sentiment analysis, and REST API exposure.

## 🎯 Project Overview

This POC implements a complete data pipeline for processing Zomato Play Store reviews:

1. **Extract** real reviews from Google Play Store using web scraping
2. **Transform** data by redacting Personally Identifiable Information (PII)
3. **Load** processed reviews into structured JSON format
4. **Enrich** reviews with sentiment analysis and summaries via REST APIs

## 🏗️ Architecture

```
┌─────────────────┐    ┌──────────────────┐    ┌─────────────────┐
│   Google Play   │    │   Python ETL     │    │   JSON Storage  │
│     Store       │───▶│   Service        │───▶│                 │
│   (Reviews)     │    │                  │    │                 │
└─────────────────┘    └──────────────────┘    └─────────────────┘
                                                        │
                                                        ▼
┌─────────────────┐    ┌──────────────────┐    ┌─────────────────┐
│   REST APIs     │    │ Java Spring Boot │    │   Enriched      │
│   (Endpoints)   │◀───│ Enrichment       │◀───│   Reviews       │
│                 │    │ Service          │    │                 │
└─────────────────┘    └──────────────────┘    └─────────────────┘
```

## 📁 Project Structure

```
zomato-review-etl-poc/
├── src/                          # Python ETL source code
│   ├── extract/
│   │   └── playstore_extractor.py
│   ├── transform/
│   │   └── review_cleaner.py
│   ├── load/
│   │   └── json_loader.py
│   └── main.py
├── data/                         # Data directories
│   ├── raw/                      # Raw extracted data
│   └── processed/                # Processed JSON output
├── zomato-review-enrichment/     # Java Spring Boot service
│   ├── src/main/java/com/example/zomatoenrichment/
│   │   ├── controller/
│   │   │   └── ReviewController.java
│   │   ├── model/
│   │   │   ├── Review.java
│   │   │   └── EnrichedReview.java
│   │   ├── service/
│   │   │   └── EnrichmentService.java
│   │   └── ZomatoReviewEnrichmentApplication.java
│   ├── pom.xml
│   └── target/                   # Build artifacts
├── requirements.txt              # Python dependencies
└── README.md                     # This file
```

## � Documentation

- **[API Documentation](API_DOCUMENTATION.md)**: Detailed API endpoint specifications
- **[Quick Start (Linux/Mac)](quick-start.sh)**: Automated setup and execution script
- **[Quick Start (Windows)](quick-start.ps1)**: PowerShell version of quick start script
- **[Configuration Template](config.template)**: Configuration options for customization

## �🛠️ Technologies Used

### Python ETL Service
- **google-play-scraper**: For extracting reviews from Google Play Store
- **re (regex)**: For PII redaction (phone numbers, emails)
- **json**: For data serialization
- **datetime**: For timestamp handling

### Java Enrichment Service
- **Spring Boot 3.2.0**: Web framework for REST APIs
- **Jackson**: JSON processing and object mapping
- **Lombok**: Reduces boilerplate code
- **Maven**: Build and dependency management
- **Java 21**: Runtime environment

## 📋 Prerequisites

- **Python 3.7+** with pip
- **Java 21** (JDK)
- **Maven 3.6+**

## 🚀 Installation & Setup

### 1. Clone/Download the Project
```bash
cd /path/to/your/workspace
# Project should be in: zomato-review-etl-poc/
```

### 2. Python ETL Setup
```bash
# Install Python dependencies
pip install -r requirements.txt

# Verify installation
python -c "import google_play_scraper; print('Python ETL ready')"
```

### 3. Java Enrichment Service Setup
```bash
cd zomato-review-enrichment

# Build the application
mvn clean package -DskipTests

# Verify build
ls -la target/*.jar
```

## 🎯 Usage

### Running the Complete Pipeline

1. **Execute Python ETL** (Extract & Transform & Load):
```bash
python src/main.py
```
This will:
- Extract 200 reviews from Zomato Play Store
- Redact PII (phone numbers, emails)
- Save to `data/processed/zomato_playstore_reviews.json`

2. **Start Java Enrichment Service**:
```bash
cd zomato-review-enrichment
java -jar target/zomato-review-enrichment-0.0.1-SNAPSHOT.jar
```
Service starts on `http://localhost:8080`

### API Endpoints

#### Get Enriched Reviews
```bash
GET /api/reviews/enriched
```
Returns all 200 reviews with sentiment analysis and summaries.

**Response Example:**
```json
[
  {
    "reviewId": "uuid-1",
    "originalReview": "Great app for food ordering!",
    "summary": "Great app for food ordering!",
    "sentiment": "POSITIVE"
  }
]
```

#### Get Sentiment Statistics
```bash
GET /api/reviews/sentiment-stats
```
Returns sentiment distribution across all reviews.

**Response Example:**
```json
{
  "POSITIVE": 169,
  "NEGATIVE": 20,
  "NEUTRAL": 11
}
```

### Testing APIs

Using curl:
```bash
# Get sentiment stats
curl http://localhost:8080/api/reviews/sentiment-stats

# Get enriched reviews (first few)
curl http://localhost:8080/api/reviews/enriched | head -20
```


## 🔄 Data Flow

1. **Extraction**: `google-play-scraper` fetches reviews from Play Store API
2. **Transformation**: Regex patterns remove phone numbers and emails
3. **Loading**: Data saved as structured JSON with metadata
4. **Enrichment**: Java service reads JSON and applies:
   - **Sentiment Analysis**: Rule-based classification
     - Rating ≥ 4 → POSITIVE
     - Rating ≤ 2 → NEGATIVE
     - Rating = 3 → NEUTRAL
   - **Summary Generation**: Extracts first sentence
5. **API Exposure**: REST endpoints serve enriched data

## 📊 Data Format

### Input (Python ETL Output)
```json
{
  "source": "PlayStore",
  "extracted_at": "2025-12-24T13:00:58.616001",
  "count": 200,
  "reviews": [
    {
      "review_id": "uuid-string",
      "user": "User Name",
      "review": "Review text here...",
      "rating": 5,
      "review_date": "2025-12-23 18:27:36",
      "source": "PlayStore"
    }
  ]
}
```

### Output (Enriched Reviews)
```json
{
  "reviewId": "uuid-string",
  "originalReview": "Review text here...",
  "summary": "First sentence of review...",
  "sentiment": "POSITIVE"
}
```

## 🔒 Privacy & Security

- **PII Redaction**: Automatically removes phone numbers and email addresses
- **Data Minimization**: Only stores necessary review data
- **No User Tracking**: User names are preserved but not used for identification

## 📈 Performance Metrics

Based on 200 real reviews:
- **Positive Reviews**: 169 (84.5%)
- **Negative Reviews**: 20 (10%)
- **Neutral Reviews**: 11 (5.5%)
- **Processing Time**: ~3 seconds for enrichment
- **API Response Time**: <100ms for statistics, <500ms for full list

## 🧪 Testing

### Python ETL Testing
```bash
# Run ETL and verify output
python src/main.py
ls -la data/processed/zomato_playstore_reviews.json
```

### Java Service Testing
```bash
# Build and run
cd zomato-review-enrichment
mvn clean package -DskipTests
java -jar target/zomato-review-enrichment-0.0.1-SNAPSHOT.jar

# Test endpoints (in another terminal)
curl http://localhost:8080/api/reviews/sentiment-stats
```

## 🚀 Production Considerations

### Scalability
- **Database Integration**: Replace JSON file with database (PostgreSQL/MySQL)
- **Caching**: Add Redis for API response caching
- **Async Processing**: Use message queues for large-scale processing

### Monitoring
- **Logging**: Add structured logging with correlation IDs
- **Metrics**: Implement health checks and performance monitoring
- **Alerts**: Set up monitoring for ETL failures and API errors

### Security
- **API Authentication**: Add JWT/OAuth for API access
- **Rate Limiting**: Implement request throttling
- **Data Encryption**: Encrypt sensitive data at rest

---

**Note**: This is a Proof of Concept demonstrating ETL and enrichment capabilities. For production deployment, additional security, monitoring, and scalability considerations are required.