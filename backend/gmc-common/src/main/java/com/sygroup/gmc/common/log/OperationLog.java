package com.sygroup.gmc.common.log;

import lombok.Data;
import java.time.LocalDateTime;

@Data
public class OperationLog {
    
    private String id;
    
    private String traceId;
    
    private String spanId;
    
    private Long userId;
    
    private String username;
    
    private String realName;
    
    private String userType;
    
    private String operation;
    
    private String operationType;
    
    private String operationName;
    
    private String module;
    
    private String method;
    
    private String requestUri;
    
    private String requestMethod;
    
    private String requestParams;
    
    private String requestBody;
    
    private String responseResult;
    
    private String errorMessage;
    
    private Long executionTime;
    
    private String ipAddress;
    
    private String userAgent;
    
    private String location;
    
    private String browser;
    
    private String os;
    
    private Integer status;
    
    private LocalDateTime createdAt;
    
    private String businessId;
    
    private String businessType;
    
    private String oldValue;
    
    private String newValue;
}