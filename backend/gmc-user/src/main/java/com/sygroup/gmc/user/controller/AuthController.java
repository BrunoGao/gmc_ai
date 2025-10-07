package com.sygroup.gmc.user.controller;

import com.sygroup.gmc.common.result.Result;
import com.sygroup.gmc.common.log.annotation.OperationAudit;
import com.sygroup.gmc.user.dto.LoginRequest;
import com.sygroup.gmc.user.entity.SysUser;
import com.sygroup.gmc.user.service.AuthService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

@Tag(name = "认证管理", description = "用户认证相关接口")
@RestController
@RequestMapping("/auth")
@RequiredArgsConstructor
public class AuthController {
    
    private final AuthService authService;
    
    @Operation(summary = "用户登录")
    @PostMapping("/login")
    @OperationAudit(
        operation = "用户登录", 
        operationType = "LOGIN", 
        module = "用户管理",
        businessType = "USER_AUTH",
        recordRequest = true,
        recordResponse = false
    )
    public Result<String> login(@Validated @RequestBody LoginRequest request) {
        String token = authService.login(request);
        return Result.success("登录成功", token);
    }
    
    @Operation(summary = "用户退出")
    @PostMapping("/logout")
    @OperationAudit(
        operation = "用户退出", 
        operationType = "LOGOUT", 
        module = "用户管理",
        businessType = "USER_AUTH",
        recordRequest = false,
        recordResponse = false
    )
    public Result<Void> logout() {
        authService.logout();
        return Result.success("退出成功");
    }
    
    @Operation(summary = "获取当前用户信息")
    @GetMapping("/current")
    @OperationAudit(
        operation = "获取用户信息", 
        operationType = "QUERY", 
        module = "用户管理",
        businessType = "USER_INFO",
        recordRequest = false,
        recordResponse = false
    )
    public Result<SysUser> getCurrentUser() {
        SysUser user = authService.getCurrentUser();
        return Result.success(user);
    }
    
    @Operation(summary = "刷新令牌")
    @PostMapping("/refresh")
    @OperationAudit(
        operation = "刷新令牌", 
        operationType = "REFRESH", 
        module = "用户管理",
        businessType = "USER_AUTH",
        recordRequest = false,
        recordResponse = false
    )
    public Result<String> refreshToken() {
        String token = authService.refreshToken();
        return Result.success("刷新成功", token);
    }
}