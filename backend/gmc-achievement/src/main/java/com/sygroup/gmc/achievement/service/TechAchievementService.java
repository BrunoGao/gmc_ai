package com.sygroup.gmc.achievement.service;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.IService;
import com.sygroup.gmc.achievement.entity.TechAchievement;

public interface TechAchievementService extends IService<TechAchievement> {
    
    Page<TechAchievement> getPage(Long current, Long size, String keyword, Long categoryId);
    
    TechAchievement save(TechAchievement achievement);
    
    TechAchievement updateById(TechAchievement achievement);
    
    void audit(Long id, Integer auditStatus, String auditComment);
}