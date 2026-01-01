package com.example.zomatoenrichment.model.entity;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

@Data
@JsonIgnoreProperties(ignoreUnknown = true)
public class Review {
    @JsonProperty("review_id")
    private String reviewId;

    @JsonProperty("review_text")
    private String review;

    private int rating;
    private String source;
}