package com.example.zomatoenrichment.controller;

import com.example.zomatoenrichment.model.dto.EnrichedReviewDto;
import com.example.zomatoenrichment.service.EnrichmentService;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/reviews")
public class ReviewController {

    private final EnrichmentService enrichmentService;

    public ReviewController(EnrichmentService enrichmentService) {
        this.enrichmentService = enrichmentService;
    }

    @GetMapping("/enriched")
    public List<EnrichedReviewDto> getEnrichedReviews() {
        return enrichmentService.getEnrichedReviews();
    }

    @GetMapping("/sentiment-stats")
    public Map<String, Long> getSentimentStats() {
        return enrichmentService.getSentimentStats();
    }
}
