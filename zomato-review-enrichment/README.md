# Zomato Review Enrichment Service

A Spring Boot service to enrich reviews with sentiment analysis and summaries.

## Setup

1. Ensure Java 17 is installed.
2. Run `mvn clean install`
3. Run `mvn spring-boot:run`

## API Endpoints

- GET /api/reviews/enriched - Get enriched reviews
- GET /api/reviews/sentiment-stats - Get sentiment statistics