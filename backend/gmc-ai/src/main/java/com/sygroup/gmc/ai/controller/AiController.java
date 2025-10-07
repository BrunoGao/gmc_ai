package com.sygroup.gmc.ai.controller;

import com.sygroup.gmc.ai.service.EmbeddingService;
import com.sygroup.gmc.common.result.Result;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@Tag(name = "AI智能服务", description = "AI相关接口")
@RestController
@RequestMapping("/ai")
@RequiredArgsConstructor
public class AiController {
    
    private final EmbeddingService embeddingService;
    
    @Operation(summary = "生成文本向量")
    @PostMapping("/embedding")
    public Result<List<Float>> generateEmbedding(
            @Parameter(description = "输入文本") @RequestParam String text
    ) {
        List<Float> embedding = embeddingService.generateEmbedding(text);
        return Result.success(embedding);
    }
    
    @Operation(summary = "批量生成文本向量")
    @PostMapping("/embeddings/batch")
    public Result<List<List<Float>>> generateEmbeddings(
            @Parameter(description = "输入文本列表") @RequestBody List<String> texts
    ) {
        List<List<Float>> embeddings = embeddingService.generateEmbeddings(texts);
        return Result.success(embeddings);
    }
    
    @Operation(summary = "计算向量相似度")
    @PostMapping("/similarity")
    public Result<Double> calculateSimilarity(
            @RequestBody Map<String, List<Float>> request
    ) {
        List<Float> embedding1 = request.get("embedding1");
        List<Float> embedding2 = request.get("embedding2");
        double similarity = embeddingService.calculateSimilarity(embedding1, embedding2);
        return Result.success(similarity);
    }
}