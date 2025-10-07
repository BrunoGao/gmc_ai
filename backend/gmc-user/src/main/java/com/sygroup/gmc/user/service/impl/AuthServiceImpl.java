package com.sygroup.gmc.user.service.impl;

import cn.dev33.satoken.stp.StpUtil;
import cn.hutool.core.util.StrUtil;
import cn.hutool.crypto.digest.BCrypt;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.sygroup.gmc.common.exception.BusinessException;
import com.sygroup.gmc.common.result.ResultCode;
import com.sygroup.gmc.user.dto.LoginRequest;
import com.sygroup.gmc.user.entity.SysUser;
import com.sygroup.gmc.user.mapper.SysUserMapper;
import com.sygroup.gmc.user.service.AuthService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;

@Slf4j
@Service
@RequiredArgsConstructor
public class AuthServiceImpl implements AuthService {
    
    private final SysUserMapper userMapper;
    
    @Override
    public String login(LoginRequest request) {
        String username = request.getUsername();
        String password = request.getPassword();
        
        SysUser user = userMapper.selectOne(
            new LambdaQueryWrapper<SysUser>()
                .eq(SysUser::getUsername, username)
                .eq(SysUser::getDeleted, 0)
        );
        
        if (user == null) {
            throw new BusinessException(ResultCode.USER_NOT_EXIST.getCode(), "用户不存在");
        }
        
        if (user.getStatus() != 1) {
            throw new BusinessException(ResultCode.USER_DISABLED.getCode(), "用户已被禁用");
        }
        
        if (!BCrypt.checkpw(password, user.getPassword())) {
            throw new BusinessException(ResultCode.PASSWORD_ERROR.getCode(), "密码错误");
        }
        
        user.setLastLoginTime(LocalDateTime.now());
        user.setLoginCount(user.getLoginCount() + 1);
        userMapper.updateById(user);
        
        StpUtil.login(user.getId());
        
        return StpUtil.getTokenValue();
    }
    
    @Override
    public void logout() {
        StpUtil.logout();
    }
    
    @Override
    public SysUser getCurrentUser() {
        if (!StpUtil.isLogin()) {
            return null;
        }
        
        Long userId = StpUtil.getLoginIdAsLong();
        return userMapper.selectById(userId);
    }
    
    @Override
    public String refreshToken() {
        if (!StpUtil.isLogin()) {
            throw new BusinessException(ResultCode.UNAUTHORIZED.getCode(), "未登录");
        }
        
        StpUtil.renewTimeout(StpUtil.getTokenTimeout());
        return StpUtil.getTokenValue();
    }
}