package com.example.zomatoenrichment.Repository;

import com.example.zomatoenrichment.model.entity.Review;
import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Repository;

import java.io.File;
import java.io.IOException;
import java.util.List;

@Repository
public class ReviewRepository {

    @Value("${app.reviews.file-path}")
    private String reviewsFilePath;
    
    private final ObjectMapper objectMapper = new ObjectMapper();

    public List<Review> findAllReviews() {
        try {
            File jsonFile = new File(reviewsFilePath);
            JsonNode rootNode = objectMapper.readTree(jsonFile);
            JsonNode reviewsNode = rootNode.get("reviews");

            return objectMapper.convertValue(
                    reviewsNode,
                    new TypeReference<List<Review>>() {}
            );
        } catch (IOException ex) {
            throw new RuntimeException("Failed to load reviews from JSON", ex);
        }
    }
}
