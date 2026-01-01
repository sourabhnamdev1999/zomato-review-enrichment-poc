package com.example.zomatoenrichment.service.impl;

import com.example.zomatoenrichment.Repository.ReviewRepository;
import com.example.zomatoenrichment.model.dto.EnrichedReviewDto;
import com.example.zomatoenrichment.model.entity.Review;
import com.example.zomatoenrichment.service.EnrichmentService;

import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Service
public class EnrichmentServiceImpl implements EnrichmentService {

    private final ReviewRepository reviewRepository;

    public EnrichmentServiceImpl(ReviewRepository reviewRepository) {
        this.reviewRepository = reviewRepository;
    }

    @Override
    public List<EnrichedReviewDto> getEnrichedReviews() {
        return reviewRepository.findAllReviews()
                .stream()
                .map(this::enrichReview)
                .collect(Collectors.toList());
    }

    @Override
    public Map<String, Long> getSentimentStats() {
        return getEnrichedReviews()
                .stream()
                .collect(Collectors.groupingBy(
                        EnrichedReviewDto::getSentiment,
                        Collectors.counting()
                ));
    }

    private EnrichedReviewDto enrichReview(Review review) {
        EnrichedReviewDto dto = new EnrichedReviewDto();
        dto.setReviewId(review.getReviewId());
        dto.setOriginalReview(review.getReview());
        dto.setSummary(generateSummary(review.getReview()));
        dto.setSentiment(determineSentiment(review.getRating()));
        return dto;
    }

    private String determineSentiment(int rating) {
        if (rating >= 4) return "POSITIVE";
        if (rating <= 2) return "NEGATIVE";
        return "NEUTRAL";
    }

    private String generateSummary(String review) {
        if (review == null || review.isBlank()) return "";

        String firstSentence = review.split("\\.")[0];
        return firstSentence.length() > 100
                ? firstSentence.substring(0, 100) + "..."
                : firstSentence;
    }
}
