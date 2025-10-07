package com.sygroup.gmc.common.adapter.impl;

import com.sygroup.gmc.common.adapter.SsoAdapter;
import com.sygroup.gmc.common.result.Result;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.stereotype.Component;
import org.springframework.web.client.RestTemplate;
import org.springframework.beans.factory.annotation.Value;

@Component
@ConditionalOnProperty(name = "sso.adapter.type", havingValue = "shenye", matchIfMissing = false)
public class ShenyeSsoAdapter implements SsoAdapter {

    @Value("${sso.shenye.base-url}")
    private String baseUrl;

    @Value("${sso.shenye.app-id}")
    private String appId;

    @Value("${sso.shenye.app-secret}")
    private String appSecret;

    private final RestTemplate restTemplate;

    public ShenyeSsoAdapter(RestTemplate restTemplate) {
        this.restTemplate = restTemplate;
    }

    @Override
    public Result<UserInfo> exchangeTicket(String ticket) {
        try {
            // 调用深业SSO接口验证ticket
            String url = baseUrl + "/api/sso/validate";
            // TODO: 实现具体的接口调用逻辑
            
            UserInfo userInfo = new UserInfo();
            // TODO: 解析响应并填充用户信息
            
            return Result.success(userInfo);
        } catch (Exception e) {
            return Result.error("SSO ticket验证失败: " + e.getMessage());
        }
    }

    @Override
    public Result<Boolean> validateToken(String token) {
        try {
            // 调用深业SSO接口验证token
            String url = baseUrl + "/api/sso/check";
            // TODO: 实现具体的接口调用逻辑
            
            return Result.success(true);
        } catch (Exception e) {
            return Result.error("Token验证失败: " + e.getMessage());
        }
    }

    @Override
    public Result<Void> logout(String token) {
        try {
            // 调用深业SSO注销接口
            String url = baseUrl + "/api/sso/logout";
            // TODO: 实现具体的接口调用逻辑
            
            return Result.success();
        } catch (Exception e) {
            return Result.error("注销失败: " + e.getMessage());
        }
    }

    @Override
    public Result<UserInfo> getUserInfo(String token) {
        try {
            // 调用深业SSO获取用户信息接口
            String url = baseUrl + "/api/sso/userinfo";
            // TODO: 实现具体的接口调用逻辑
            
            UserInfo userInfo = new UserInfo();
            // TODO: 解析响应并填充用户信息
            
            return Result.success(userInfo);
        } catch (Exception e) {
            return Result.error("获取用户信息失败: " + e.getMessage());
        }
    }
}