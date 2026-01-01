package com.example.zomatoenrichment.model.dto;

import lombok.Data;

@Data
public class EnrichedReviewDto {
    private String reviewId;
    private String originalReview;
    private String summary;
    private String sentiment;
}