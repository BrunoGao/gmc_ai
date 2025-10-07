package com.sygroup.gmc.user.service;

import com.sygroup.gmc.user.dto.LoginRequest;
import com.sygroup.gmc.user.entity.SysUser;

public interface AuthService {
    
    String login(LoginRequest request);
    
    void logout();
    
    SysUser getCurrentUser();
    
    String refreshToken();
}