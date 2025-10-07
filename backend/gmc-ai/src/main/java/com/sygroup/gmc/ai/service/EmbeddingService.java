package com.sygroup.gmc.ai.service;

import java.util.List;

public interface EmbeddingService {
    
    List<Float> generateEmbedding(String text);
    
    List<List<Float>> generateEmbeddings(List<String> texts);
    
    double calculateSimilarity(List<Float> embedding1, List<Float> embedding2);
}