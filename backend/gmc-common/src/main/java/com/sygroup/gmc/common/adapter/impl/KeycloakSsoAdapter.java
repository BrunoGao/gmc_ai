package com.sygroup.gmc.common.adapter.impl;

import com.sygroup.gmc.common.adapter.SsoAdapter;
import com.sygroup.gmc.common.result.Result;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.stereotype.Component;

import java.util.Arrays;
import java.util.UUID;

@Component
@ConditionalOnProperty(name = "sso.adapter.type", havingValue = "keycloak", matchIfMissing = true)
public class KeycloakSsoAdapter implements SsoAdapter {

    @Override
    public Result<UserInfo> exchangeTicket(String ticket) {
        try {
            // Mock实现，实际应调用Keycloak接口
            UserInfo userInfo = new UserInfo();
            userInfo.setUserId("user_" + UUID.randomUUID().toString().substring(0, 8));
            userInfo.setUsername("testuser");
            userInfo.setRealName("测试用户");
            userInfo.setEmail("test@example.com");
            userInfo.setOrgId("org_001");
            userInfo.setOrgName("测试机构");
            userInfo.setRoles(Arrays.asList("USER", "RESEARCHER"));
            
            return Result.success(userInfo);
        } catch (Exception e) {
            return Result.error("Keycloak ticket验证失败: " + e.getMessage());
        }
    }

    @Override
    public Result<Boolean> validateToken(String token) {
        try {
            // Mock实现，实际应调用Keycloak验证接口
            return Result.success(token != null && !token.isEmpty());
        } catch (Exception e) {
            return Result.error("Token验证失败: " + e.getMessage());
        }
    }

    @Override
    public Result<Void> logout(String token) {
        try {
            // Mock实现，实际应调用Keycloak注销接口
            return Result.success();
        } catch (Exception e) {
            return Result.error("注销失败: " + e.getMessage());
        }
    }

    @Override
    public Result<UserInfo> getUserInfo(String token) {
        try {
            // Mock实现，实际应调用Keycloak用户信息接口
            UserInfo userInfo = new UserInfo();
            userInfo.setUserId("user_12345");
            userInfo.setUsername("testuser");
            userInfo.setRealName("测试用户");
            userInfo.setEmail("test@example.com");
            userInfo.setOrgId("org_001");
            userInfo.setOrgName("测试机构");
            userInfo.setRoles(Arrays.asList("USER", "RESEARCHER"));
            
            return Result.success(userInfo);
        } catch (Exception e) {
            return Result.error("获取用户信息失败: " + e.getMessage());
        }
    }
}