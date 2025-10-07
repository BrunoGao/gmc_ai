package com.sygroup.gmc.user.entity;

import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableName;
import com.sygroup.gmc.common.base.BaseEntity;
import lombok.Data;
import lombok.EqualsAndHashCode;

import java.time.LocalDate;
import java.time.LocalDateTime;

@Data
@EqualsAndHashCode(callSuper = true)
@TableName("sys_user")
public class SysUser extends BaseEntity {
    
    private String username;
    
    private String password;
    
    private String realName;
    
    private String email;
    
    private String phone;
    
    private String avatar;
    
    private Integer gender;
    
    private LocalDate birthday;
    
    private Integer status;
    
    private Integer userType;
    
    private String ssoUserId;
    
    private LocalDateTime lastLoginTime;
    
    private String lastLoginIp;
    
    private Integer loginCount;
    
    private String remark;
    
    @TableField(exist = false)
    private String roleName;
}