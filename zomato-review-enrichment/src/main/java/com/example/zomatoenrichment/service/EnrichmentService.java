package com.example.zomatoenrichment.service;

import com.example.zomatoenrichment.model.dto.EnrichedReviewDto;

import java.util.List;
import java.util.Map;

import org.springframework.stereotype.Service;

@Service
public interface EnrichmentService {

    List<EnrichedReviewDto> getEnrichedReviews();

    Map<String, Long> getSentimentStats();
}
