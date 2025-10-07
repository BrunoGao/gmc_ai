package com.sygroup.gmc.achievement.entity;

import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableName;
import com.sygroup.gmc.common.base.BaseEntity;
import lombok.Data;
import lombok.EqualsAndHashCode;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Data
@EqualsAndHashCode(callSuper = true)
@TableName("tech_achievement")
public class TechAchievement extends BaseEntity {
    
    private String title;
    
    private String subtitle;
    
    @TableField(value = "`abstract`")
    private String abstractText;
    
    private String description;
    
    private Long categoryId;
    
    private Long subCategoryId;
    
    private String techFields;
    
    private String industryFields;
    
    private String keywords;
    
    private Integer maturityLevel;
    
    private Integer innovationLevel;
    
    private String applicationScope;
    
    private Integer patentCount;
    
    private Integer paperCount;
    
    private Long institutionId;
    
    private String principalName;
    
    private String principalTitle;
    
    private String contactPerson;
    
    private String contactPhone;
    
    private String contactEmail;
    
    private BigDecimal investmentNeed;
    
    private String cooperationMode;
    
    private String marketProspect;
    
    private BigDecimal expectedRevenue;
    
    private String coverImage;
    
    private String images;
    
    private String videos;
    
    private String attachments;
    
    private Integer status;
    
    private Integer auditStatus;
    
    private String auditComment;
    
    private Long auditorId;
    
    private LocalDateTime auditTime;
    
    private Integer viewCount;
    
    private Integer favoriteCount;
    
    private Integer matchCount;
    
    private Integer cooperationCount;
    
    private String embeddingVector;
    
    private BigDecimal aiScore;
    
    private String aiAnalysis;
    
    private Long creatorId;
    
    private LocalDateTime publishedAt;
}