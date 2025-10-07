package com.sygroup.gmc.achievement.controller;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.sygroup.gmc.achievement.entity.TechAchievement;
import com.sygroup.gmc.achievement.service.TechAchievementService;
import com.sygroup.gmc.common.result.Result;
import com.sygroup.gmc.common.log.annotation.OperationAudit;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

@Tag(name = "科技成果管理", description = "科技成果相关接口")
@RestController
@RequestMapping("/achievement")
@RequiredArgsConstructor
public class TechAchievementController {
    
    private final TechAchievementService achievementService;
    
    @Operation(summary = "分页查询科技成果")
    @GetMapping("/page")
    @OperationAudit(
        operation = "查询科技成果", 
        operationType = "QUERY", 
        module = "成果管理",
        businessType = "ACHIEVEMENT",
        recordRequest = false,
        recordResponse = false
    )
    public Result<Page<TechAchievement>> page(
            @Parameter(description = "页码") @RequestParam(defaultValue = "1") Long current,
            @Parameter(description = "每页大小") @RequestParam(defaultValue = "10") Long size,
            @Parameter(description = "搜索关键词") @RequestParam(required = false) String keyword,
            @Parameter(description = "分类ID") @RequestParam(required = false) Long categoryId
    ) {
        Page<TechAchievement> page = achievementService.getPage(current, size, keyword, categoryId);
        return Result.success(page);
    }
    
    @Operation(summary = "获取科技成果详情")
    @GetMapping("/{id}")
    @OperationAudit(
        operation = "查看成果详情", 
        operationType = "VIEW", 
        module = "成果管理",
        businessType = "ACHIEVEMENT",
        businessIdExpression = "#id",
        recordRequest = false,
        recordResponse = false
    )
    public Result<TechAchievement> getById(
            @Parameter(description = "成果ID") @PathVariable Long id
    ) {
        TechAchievement achievement = achievementService.getById(id);
        return Result.success(achievement);
    }
    
    @Operation(summary = "发布科技成果")
    @PostMapping
    @OperationAudit(
        operation = "发布科技成果", 
        operationType = "CREATE", 
        module = "成果管理",
        businessType = "ACHIEVEMENT",
        recordRequest = true,
        recordResponse = true
    )
    public Result<TechAchievement> create(@RequestBody TechAchievement achievement) {
        TechAchievement saved = achievementService.save(achievement);
        return Result.success("发布成功", saved);
    }
    
    @Operation(summary = "更新科技成果")
    @PutMapping("/{id}")
    @OperationAudit(
        operation = "更新科技成果", 
        operationType = "UPDATE", 
        module = "成果管理",
        businessType = "ACHIEVEMENT",
        businessIdExpression = "#id",
        recordRequest = true,
        recordResponse = true
    )
    public Result<TechAchievement> update(
            @Parameter(description = "成果ID") @PathVariable Long id,
            @RequestBody TechAchievement achievement
    ) {
        achievement.setId(id);
        TechAchievement updated = achievementService.updateById(achievement);
        return Result.success("更新成功", updated);
    }
    
    @Operation(summary = "删除科技成果")
    @DeleteMapping("/{id}")
    @OperationAudit(
        operation = "删除科技成果", 
        operationType = "DELETE", 
        module = "成果管理",
        businessType = "ACHIEVEMENT",
        businessIdExpression = "#id",
        recordRequest = false,
        recordResponse = false
    )
    public Result<Void> delete(@Parameter(description = "成果ID") @PathVariable Long id) {
        achievementService.removeById(id);
        return Result.success("删除成功");
    }
    
    @Operation(summary = "审核科技成果")
    @PostMapping("/{id}/audit")
    @OperationAudit(
        operation = "审核科技成果", 
        operationType = "AUDIT", 
        module = "成果管理",
        businessType = "ACHIEVEMENT",
        businessIdExpression = "#id",
        recordRequest = true,
        recordResponse = false
    )
    public Result<Void> audit(
            @Parameter(description = "成果ID") @PathVariable Long id,
            @Parameter(description = "审核状态") @RequestParam Integer auditStatus,
            @Parameter(description = "审核意见") @RequestParam(required = false) String auditComment
    ) {
        achievementService.audit(id, auditStatus, auditComment);
        return Result.success("审核完成");
    }
}