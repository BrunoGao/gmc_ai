package com.sygroup.gmc.common.log.aspect;

import cn.hutool.core.util.IdUtil;
import cn.hutool.core.util.StrUtil;
import cn.hutool.extra.servlet.ServletUtil;
import cn.hutool.http.useragent.UserAgent;
import cn.hutool.http.useragent.UserAgentUtil;
import cn.hutool.json.JSONUtil;
import com.alibaba.fastjson2.JSON;
import com.sygroup.gmc.common.log.OperationLog;
import com.sygroup.gmc.common.log.annotation.OperationAudit;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.aspectj.lang.JoinPoint;
import org.aspectj.lang.ProceedingJoinPoint;
import org.aspectj.lang.annotation.*;
import org.springframework.core.annotation.Order;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.stereotype.Component;
import org.springframework.web.context.request.RequestContextHolder;
import org.springframework.web.context.request.ServletRequestAttributes;

import jakarta.servlet.http.HttpServletRequest;
import java.time.LocalDateTime;
import java.util.concurrent.CompletableFuture;

@Slf4j
@Aspect
@Component
@Order(1)
@RequiredArgsConstructor
public class OperationAuditAspect {
    
    private final RedisTemplate<String, Object> redisTemplate;
    
    private static final ThreadLocal<Long> START_TIME = new ThreadLocal<>();
    private static final String LOG_QUEUE_KEY = "gmc:operation:log:queue";
    
    @Pointcut("@annotation(com.sygroup.gmc.common.log.annotation.OperationAudit)")
    public void operationAuditPointcut() {}
    
    @Around("operationAuditPointcut() && @annotation(operationAudit)")
    public Object around(ProceedingJoinPoint joinPoint, OperationAudit operationAudit) throws Throwable {
        START_TIME.set(System.currentTimeMillis());
        
        OperationLog operationLog = createOperationLog(joinPoint, operationAudit);
        
        Object result = null;
        Exception exception = null;
        
        try {
            result = joinPoint.proceed();
            operationLog.setStatus(1);
            
            if (operationAudit.recordResponse() && result != null) {
                String responseStr = JSON.toJSONString(result);
                if (responseStr.length() > 5000) {
                    responseStr = responseStr.substring(0, 5000) + "...";
                }
                operationLog.setResponseResult(responseStr);
            }
            
        } catch (Exception e) {
            exception = e;
            operationLog.setStatus(0);
            operationLog.setErrorMessage(e.getMessage());
        } finally {
            operationLog.setExecutionTime(System.currentTimeMillis() - START_TIME.get());
            START_TIME.remove();
            
            saveOperationLogAsync(operationLog);
        }
        
        if (exception != null) {
            throw exception;
        }
        
        return result;
    }
    
    private OperationLog createOperationLog(JoinPoint joinPoint, OperationAudit operationAudit) {
        ServletRequestAttributes attributes = (ServletRequestAttributes) RequestContextHolder.getRequestAttributes();
        HttpServletRequest request = attributes != null ? attributes.getRequest() : null;
        
        OperationLog operationLog = new OperationLog();
        operationLog.setId(IdUtil.fastUUID());
        operationLog.setCreatedAt(LocalDateTime.now());
        
        // 设置追踪ID
        if (request != null) {
            operationLog.setTraceId(request.getHeader("X-Trace-Id"));
            operationLog.setSpanId(request.getHeader("X-Span-Id"));
        }
        
        // 设置操作信息
        operationLog.setOperation(StrUtil.isNotBlank(operationAudit.value()) ? 
            operationAudit.value() : operationAudit.operation());
        operationLog.setOperationType(operationAudit.operationType());
        operationLog.setOperationName(operationAudit.operation());
        operationLog.setModule(operationAudit.module());
        
        // 设置方法信息
        operationLog.setMethod(joinPoint.getSignature().getDeclaringTypeName() + "." + 
            joinPoint.getSignature().getName());
        
        if (request != null) {
            // 设置请求信息
            operationLog.setRequestUri(request.getRequestURI());
            operationLog.setRequestMethod(request.getMethod());
            operationLog.setIpAddress(ServletUtil.getClientIP(request));
            operationLog.setUserAgent(request.getHeader("User-Agent"));
            
            // 解析User-Agent
            if (StrUtil.isNotBlank(operationLog.getUserAgent())) {
                UserAgent ua = UserAgentUtil.parse(operationLog.getUserAgent());
                operationLog.setBrowser(ua.getBrowser().getName());
                operationLog.setOs(ua.getOs().getName());
            }
            
            // 记录请求参数
            if (operationAudit.recordRequest()) {
                String params = ServletUtil.getParams(request);
                if (StrUtil.isNotBlank(params)) {
                    operationLog.setRequestParams(params);
                }
                
                // 记录请求体
                Object[] args = joinPoint.getArgs();
                if (args != null && args.length > 0) {
                    String requestBody = JSONUtil.toJsonStr(args);
                    if (requestBody.length() > 5000) {
                        requestBody = requestBody.substring(0, 5000) + "...";
                    }
                    operationLog.setRequestBody(requestBody);
                }
            }
        }
        
        // TODO: 设置用户信息（从当前上下文获取）
        // operationLog.setUserId(getCurrentUserId());
        // operationLog.setUsername(getCurrentUsername());
        
        return operationLog;
    }
    
    private void saveOperationLogAsync(OperationLog operationLog) {
        CompletableFuture.runAsync(() -> {
            try {
                // 异步保存到Redis队列，由后台任务处理
                redisTemplate.opsForList().leftPush(LOG_QUEUE_KEY, operationLog);
                
                // 同时记录到应用日志
                log.info("操作审计 - 用户[{}] 在模块[{}] 执行操作[{}] 耗时[{}ms] 状态[{}]",
                    operationLog.getUsername(),
                    operationLog.getModule(),
                    operationLog.getOperation(),
                    operationLog.getExecutionTime(),
                    operationLog.getStatus() == 1 ? "成功" : "失败"
                );
                
            } catch (Exception e) {
                log.error("保存操作日志失败", e);
            }
        });
    }
}